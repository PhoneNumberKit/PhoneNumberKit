//
//  PartialFormatter.swift
//  PhoneNumberKit
//
//  Created by Roy Marmelstein on 29/11/2015.
//  Copyright © 2021 Roy Marmelstein. All rights reserved.
//

import Foundation

/// Partial formatter
public final class PartialFormatter {
    private let utility: PhoneNumberUtility

    weak var metadataManager: MetadataManager?
    weak var parser: PhoneNumberParser?
    weak var regexManager: RegexManager?

    public convenience init(utility: PhoneNumberUtility = PhoneNumberUtility(),
                            defaultRegion: String = PhoneNumberUtility.defaultRegionCode(),
                            withPrefix: Bool = true,
                            maxDigits: Int? = nil,
                            ignoreIntlNumbers: Bool = false) {
        self.init(utility: utility,
                  regexManager: utility.regexManager,
                  metadataManager: utility.metadataManager,
                  parser: utility.parseManager.parser,
                  defaultRegion: defaultRegion,
                  withPrefix: withPrefix,
                  maxDigits: maxDigits,
                  ignoreIntlNumbers: ignoreIntlNumbers)
    }

    init(utility: PhoneNumberUtility,
         regexManager: RegexManager,
         metadataManager: MetadataManager,
         parser: PhoneNumberParser, defaultRegion: String,
         withPrefix: Bool = true,
         maxDigits: Int? = nil,
         ignoreIntlNumbers: Bool = false) {
        self.utility = utility
        self.regexManager = regexManager
        self.metadataManager = metadataManager
        self.parser = parser
        self.defaultRegion = defaultRegion
        self.updateMetadataForDefaultRegion()
        self.withPrefix = withPrefix
        self.maxDigits = maxDigits
        self.ignoreIntlNumbers = ignoreIntlNumbers
    }

    public var defaultRegion: String {
        didSet {
            self.updateMetadataForDefaultRegion()
        }
    }

    public var maxDigits: Int?

    func updateMetadataForDefaultRegion() {
        guard let metadataManager else { return }
        if let regionMetadata = metadataManager.filterTerritories(byCountry: defaultRegion) {
            self.defaultMetadata = regionMetadata
        } else {
            self.defaultMetadata = nil
        }
        self.currentMetadata = self.defaultMetadata
    }

    var defaultMetadata: MetadataTerritory?
    var currentMetadata: MetadataTerritory?
    var prefixBeforeNationalNumber = String()
    var shouldAddSpaceAfterNationalPrefix = false
    /// Whether the last number was entered with a plus sign or an IDD
    var hasInternationalPrefix = false
    /// Whether the international prefix is included when formatting. Configurable like
    /// `defaultRegion` and `maxDigits`; consumed by PhoneNumberKitUI's text field.
    public var withPrefix = true
    /// Like libphonenumber's AsYouTypeFormatter, wait for this many digits before choosing a format
    static let minLeadingDigitsLength = 3
    var ignoreIntlNumbers = false

    // MARK: Status

    public var currentRegion: String {
        if ignoreIntlNumbers, currentMetadata?.codeID == "001" {
            return defaultRegion
        } else if self.utility.countryCode(for: self.defaultRegion) != 1 {
            return currentMetadata?.codeID ?? "US"
        } else {
            return self.currentMetadata?.countryCode == 1 ?
                self.defaultRegion :
                self.currentMetadata?.codeID ?? self.defaultRegion
        }
    }

    public func nationalNumber(from rawNumber: String) -> String {
        self.splitNationalNumber(from: rawNumber).nationalNumber
    }

    /// Returns the national number, and the digits to format: the national number, or after a plus sign or IDD
    /// the digits as typed after the country code, which can still include a national prefix.
    func splitNationalNumber(from rawNumber: String) -> (nationalNumber: String, digitsToFormat: String) {
        guard let parser, rawNumber.count <= PhoneNumberConstants.maxInputStringLength else { return (rawNumber, rawNumber) }

        // nationalNumber(from:) passes the number as typed
        let rawNumber = self.replaceNonASCIIDigitsAndPlusSign(in: rawNumber)
        let iddFreeNumber = self.extractIDD(rawNumber)
        self.hasInternationalPrefix = iddFreeNumber != rawNumber
        var nationalNumber = parser.normalizePhoneNumber(iddFreeNumber)
        if !self.prefixBeforeNationalNumber.isEmpty {
            nationalNumber = self.extractCountryCallingCode(nationalNumber)
        }

        var digitsToFormat: String
        if self.hasInternationalPrefix {
            // Like libphonenumber's AsYouTypeFormatter, keep the digits as typed after the country code
            digitsToFormat = nationalNumber
            nationalNumber = self.removeNationalPrefixAfterCountryCode(nationalNumber)
        } else {
            nationalNumber = self.extractNationalPrefix(nationalNumber)
            digitsToFormat = nationalNumber
        }

        if let maxDigits {
            // A national prefix typed after the country code doesn't count towards the limit
            let extra = nationalNumber.count - maxDigits

            if extra > 0 {
                nationalNumber = String(nationalNumber.dropLast(extra))
                digitsToFormat = String(digitsToFormat.dropLast(extra))
            }
        }

        return (nationalNumber, digitsToFormat)
    }

    // MARK: Lifecycle

    /// Formats a partial string (for use in TextField)
    ///
    /// - parameter rawNumber: Unformatted phone number string
    ///
    /// - returns: Formatted phone number string.
    public func formatPartial(_ rawNumber: String) -> String {
        // Always reset variables with each new raw number
        self.resetVariables()

        guard self.isValidRawNumber(rawNumber) else {
            return rawNumber
        }
        // Replace the digits before splitting, so that the ones after a pause or wait are replaced too
        let split = splitNumberAndPausesOrWaits(self.replaceNonASCIIDigitsAndPlusSign(in: rawNumber))

        var nationalNumber = self.splitNationalNumber(from: split.number).digitsToFormat
        if let formats = availableFormats(nationalNumber) {
            if let formattedNumber = applyFormat(nationalNumber, formats: formats) {
                nationalNumber = formattedNumber
            } else {
                for format in formats {
                    if let template = createFormattingTemplate(format, rawNumber: nationalNumber) {
                        nationalNumber = self.applyFormattingTemplate(template, rawNumber: nationalNumber)
                        break
                    }
                }
            }
        } else if self.usesInternationalFormats, nationalNumber.count >= Self.minLeadingDigitsLength {
            // Like libphonenumber's AsYouTypeFormatter, leave a number that no format matches unformatted
            if self.withPrefix {
                return self.prefixBeforeNationalNumber.filter { $0 != " " } + nationalNumber + split.pausesOrWaits
            }
            return nationalNumber + split.pausesOrWaits
        }

        var finalNumber = String()
        if self.withPrefix, !self.prefixBeforeNationalNumber.isEmpty {
            finalNumber.append(self.prefixBeforeNationalNumber)
        }
        if self.withPrefix, self.shouldAddSpaceAfterNationalPrefix, !self.prefixBeforeNationalNumber.isEmpty,
           self.prefixBeforeNationalNumber.last != PhoneNumberConstants.separatorBeforeNationalNumber.first {
            finalNumber.append(PhoneNumberConstants.separatorBeforeNationalNumber)
        }
        if !nationalNumber.isEmpty {
            finalNumber.append(nationalNumber)
        }
        if finalNumber.last == PhoneNumberConstants.separatorBeforeNationalNumber.first {
            finalNumber = String(finalNumber[..<finalNumber.index(before: finalNumber.endIndex)])
        }
        finalNumber.append(split.pausesOrWaits)
        return finalNumber
    }

    // MARK: Formatting Functions

    func resetVariables() {
        self.currentMetadata = self.defaultMetadata
        self.prefixBeforeNationalNumber = String()
        self.shouldAddSpaceAfterNationalPrefix = false
        self.hasInternationalPrefix = false
    }

    // MARK: Formatting Tests

    func isValidRawNumber(_ rawNumber: String) -> Bool {
        guard rawNumber.count <= PhoneNumberConstants.maxInputStringLength else { return false }
        do {
            // In addition to validPhoneNumberPattern,
            // accept any sequence of digits and whitespace, prefixed or not by a plus sign
            let validPartialPattern = "[+＋]?(\\s*\\d)+\\s*$|\(PhoneNumberPatterns.validPhoneNumberPattern)"
            let validNumberMatches = try regexManager?.regexMatches(validPartialPattern, string: rawNumber)
            let validStart = self.regexManager?.stringPositionByRegex(PhoneNumberPatterns.validStartPattern,
                                                                      string: rawNumber)
            if validNumberMatches?.isEmpty == true || validStart != 0 {
                return false
            }
        } catch {
            return false
        }
        return true
    }

    func isNanpaNumberWithNationalPrefix(_ rawNumber: String) -> Bool {
        // Wait for three digits after the 1, so short inputs such as "121" are left as typed
        guard self.currentMetadata?.countryCode == 1, rawNumber.count > 3 else { return false }

        let firstCharacter = rawNumber[rawNumber.startIndex]
        let secondCharacter = rawNumber[rawNumber.index(after: rawNumber.startIndex)]
        return firstCharacter == "1" && secondCharacter != "0" && secondCharacter != "1"
    }

    func isFormatEligible(_ format: MetadataPhoneNumberFormat) -> Bool {
        guard let phoneFormat = self.formatRule(of: format) else {
            return false
        }
        let validRegex = try? regexManager?.regexWithPattern(PhoneNumberPatterns.eligibleAsYouTypePattern)
        if validRegex?
            .firstMatch(in: phoneFormat, options: [], range: NSRange(location: 0, length: phoneFormat.count)) != nil {
            return true
        }
        return false
    }

    // MARK: Formatting Extractions

    /// Replaces full-width and Arabic digits, and a full-width plus sign, with ASCII ones. The plus sign and IDD are
    /// only matched in ASCII. Other characters are kept as typed.
    func replaceNonASCIIDigitsAndPlusSign(in rawNumber: String) -> String {
        rawNumber.map { character -> String in
            if PhoneNumberConstants.plusChars.contains(character) {
                return "+"
            }
            return PhoneNumberPatterns.allNormalizationMappings[String(character)] ?? String(character)
        }.joined()
    }

    func extractIDD(_ rawNumber: String) -> String {
        var processedNumber = rawNumber
        do {
            if let internationalPrefix = currentMetadata?.internationalPrefix {
                let prefixPattern = String(format: PhoneNumberPatterns.iddPattern, arguments: [internationalPrefix])
                let matches = try regexManager?.matchedStringByRegex(prefixPattern, string: rawNumber)
                if let m = matches?.first {
                    let startCallingCode = m.count
                    let index = rawNumber.index(rawNumber.startIndex, offsetBy: startCallingCode)
                    processedNumber = String(rawNumber[index...])
                    self.prefixBeforeNationalNumber = String(rawNumber[..<index])
                }
            }
        } catch {
            return processedNumber
        }
        return processedNumber
    }

    func extractNationalPrefix(_ rawNumber: String) -> String {
        var processedNumber = rawNumber
        var startOfNationalNumber = 0
        if self.isNanpaNumberWithNationalPrefix(rawNumber) {
            startOfNationalNumber = 1
            self.prefixBeforeNationalNumber.append("1 ")
        } else {
            do {
                if let nationalPrefix = currentMetadata?.nationalPrefixForParsing {
                    let nationalPrefixPattern = String(format: PhoneNumberPatterns.nationalPrefixParsingPattern,
                                                       arguments: [nationalPrefix])
                    let matches = try regexManager?.matchedStringByRegex(nationalPrefixPattern, string: rawNumber)
                    if let m = matches?.first {
                        startOfNationalNumber = m.count
                        self.prefixBeforeNationalNumber.append(m)
                    }
                }
            } catch {
                return processedNumber
            }
        }
        let index = rawNumber.index(rawNumber.startIndex, offsetBy: startOfNationalNumber)
        processedNumber = String(rawNumber[index...])
        return processedNumber
    }

    /// Removes a national prefix typed after the country code when the number isn't valid with it but is valid
    /// without it, so that it doesn't count towards `maxDigits`. Area codes that start like a national prefix are kept.
    func removeNationalPrefixAfterCountryCode(_ rawNumber: String) -> String {
        guard let regexManager,
              let nationalPrefix = currentMetadata?.nationalPrefixForParsing,
              let generalPattern = currentMetadata?.generalDesc?.nationalNumberPattern else {
            return rawNumber
        }
        let nationalPrefixPattern = "^(?:\(nationalPrefix))"
        guard let match = try? regexManager.matchedStringByRegex(nationalPrefixPattern, string: rawNumber).first,
              !match.isEmpty else {
            return rawNumber
        }
        let numberWithoutPrefix = String(rawNumber.dropFirst(match.count))
        // Digits after maxDigits are dropped, so check the numbers without them
        let limit = self.maxDigits ?? Int.max
        guard !regexManager.matchesEntirely(generalPattern, string: String(rawNumber.prefix(limit))),
              regexManager.matchesEntirely(generalPattern, string: String(numberWithoutPrefix.prefix(limit))) else {
            return rawNumber
        }
        return numberWithoutPrefix
    }

    func extractCountryCallingCode(_ rawNumber: String) -> String {
        var processedNumber = rawNumber
        if rawNumber.isEmpty {
            return rawNumber
        }
        var numberWithoutCountryCallingCode = String()
        if self.prefixBeforeNationalNumber.isEmpty == false, self.prefixBeforeNationalNumber.first != "+" {
            self.prefixBeforeNationalNumber.append(PhoneNumberConstants.separatorBeforeNationalNumber)
        }
        if let potentialCountryCode = parser?.extractPotentialCountryCode(rawNumber,
                                                                          nationalNumber: &numberWithoutCountryCallingCode),
            potentialCountryCode != 0 {
            processedNumber = numberWithoutCountryCallingCode
            self.currentMetadata = self.metadataManager?.mainTerritory(forCode: potentialCountryCode)
            let potentialCountryCodeString = String(potentialCountryCode)
            prefixBeforeNationalNumber.append(potentialCountryCodeString)
            self.prefixBeforeNationalNumber.append(" ")
        } else if self.withPrefix == false, self.prefixBeforeNationalNumber.isEmpty {
            let potentialCountryCodeString = String(describing: currentMetadata?.countryCode)
            self.prefixBeforeNationalNumber.append(potentialCountryCodeString)
            self.prefixBeforeNationalNumber.append(" ")
        }
        return processedNumber
    }

    func splitNumberAndPausesOrWaits(_ rawNumber: String) -> (number: String, pausesOrWaits: String) {
        if rawNumber.isEmpty {
            return (rawNumber, "")
        }

        let splitByComma = rawNumber.split(separator: ",", maxSplits: 1, omittingEmptySubsequences: false)
        let splitBySemiColon = rawNumber.split(separator: ";", maxSplits: 1, omittingEmptySubsequences: false)

        if splitByComma[0].count != splitBySemiColon[0].count {
            let foundCommasFirst = splitByComma[0].count < splitBySemiColon[0].count

            if foundCommasFirst {
                return (String(splitByComma[0]), "," + splitByComma[1])
            } else {
                return (String(splitBySemiColon[0]), ";" + splitBySemiColon[1])
            }
        }
        return (rawNumber, "")
    }

    func availableFormats(_ rawNumber: String) -> [MetadataPhoneNumberFormat]? {
        guard let regexManager else { return nil }
        var tempPossibleFormats = [MetadataPhoneNumberFormat]()
        var possibleFormats = [MetadataPhoneNumberFormat]()
        if let metadata = currentMetadata {
            var formatList = metadata.numberFormats
            if formatList.isEmpty {
                formatList = metadataManager?.mainTerritory(forCode: metadata.countryCode)?.numberFormats ?? []
            }
            let isInternational = self.usesInternationalFormats
            for format in formatList where !(isInternational && format.intlFormat == "NA") {
                if self.isFormatEligible(format) {
                    tempPossibleFormats.append(format)
                    if let leadingDigitPattern = isInternational ?
                        self.leadingDigitsPattern(of: format, for: rawNumber) : format.leadingDigitsPatterns?.last {
                        if regexManager.stringPositionByRegex(leadingDigitPattern, string: String(rawNumber)) == 0 {
                            possibleFormats.append(format)
                        }
                    } else {
                        if regexManager.matchesEntirely(format.pattern, string: String(rawNumber)) {
                            possibleFormats.append(format)
                        }
                    }
                }
            }
            if possibleFormats.isEmpty {
                // After a plus sign or IDD, don't fall back to formats whose leading digits don't match
                if isInternational, rawNumber.count >= Self.minLeadingDigitsLength {
                    return nil
                }
                possibleFormats.append(contentsOf: tempPossibleFormats)
            }
            return possibleFormats
        }
        return nil
    }

    /// Like libphonenumber's AsYouTypeFormatter, a number entered with a plus sign or IDD only uses formats allowed
    /// internationally. NANPA numbers keep their national formats, such as "(650) 253-0000".
    var usesInternationalFormats: Bool {
        self.hasInternationalPrefix && self.currentMetadata?.countryCode != 1
    }

    /// The international format of a number entered with a plus sign or IDD when there is one, like libphonenumber
    func formatRule(of format: MetadataPhoneNumberFormat) -> String? {
        if self.usesInternationalFormats, let intlFormat = format.intlFormat, intlFormat != "NA" {
            return intlFormat
        }
        return format.format
    }

    /// Like libphonenumber's AsYouTypeFormatter, use a more specific leading digits pattern as more digits are typed
    func leadingDigitsPattern(of format: MetadataPhoneNumberFormat, for rawNumber: String) -> String? {
        guard let patterns = format.leadingDigitsPatterns, !patterns.isEmpty else { return nil }
        let index = min(max(rawNumber.count - Self.minLeadingDigitsLength, 0), patterns.count - 1)
        return patterns[index]
    }

    func applyFormat(_ rawNumber: String, formats: [MetadataPhoneNumberFormat]) -> String? {
        guard let regexManager else { return nil }
        for format in formats {
            guard let pattern = format.pattern, let formatTemplate = self.formatRule(of: format) else { continue }
            let patternRegExp = String(format: PhoneNumberPatterns.formatPattern, arguments: [pattern])
            guard let matches = try? regexManager.regexMatches(patternRegExp, string: rawNumber),
                  !matches.isEmpty else { continue }
            if let nationalPrefixFormattingRule = format.nationalPrefixFormattingRule {
                let separatorRegex = try? regexManager.regexWithPattern(PhoneNumberPatterns.prefixSeparatorPattern)
                let nationalPrefixMatches = separatorRegex?.matches(
                    in: nationalPrefixFormattingRule,
                    options: [],
                    range: NSRange(
                        location: 0,
                        length: nationalPrefixFormattingRule.count
                    )
                )
                if let nationalPrefixMatches, !nationalPrefixMatches.isEmpty {
                    self.shouldAddSpaceAfterNationalPrefix = true
                }
            }
            let formattedNumber = regexManager.replaceStringByRegex(
                pattern,
                string: rawNumber,
                template: formatTemplate
            )
            return formattedNumber
        }
        return nil
    }

    func createFormattingTemplate(_ format: MetadataPhoneNumberFormat, rawNumber: String) -> String? {
        guard var numberPattern = format.pattern,
              let numberFormat = self.formatRule(of: format),
              let regexManager,
              numberPattern.range(of: "|") == nil,
              let characterClassRegex = try? regexManager.regexWithPattern(PhoneNumberPatterns.characterClassPattern),
              let standaloneDigitRegex = try? regexManager.regexWithPattern(PhoneNumberPatterns.standaloneDigitPattern)
        else {
            return nil
        }

        numberPattern = characterClassRegex.stringByReplacingMatches(in: numberPattern, withTemplate: "\\\\d")
        numberPattern = standaloneDigitRegex.stringByReplacingMatches(in: numberPattern, withTemplate: "\\\\d")

        if let tempTemplate = getFormattingTemplate(numberPattern, numberFormat: numberFormat, rawNumber: rawNumber) {
            if let nationalPrefixFormattingRule = format.nationalPrefixFormattingRule,
               let separatorRegex = try? regexManager.regexWithPattern(PhoneNumberPatterns.prefixSeparatorPattern),
               separatorRegex.firstMatch(
                   in: nationalPrefixFormattingRule,
                   options: [],
                   range: NSRange(location: 0, length: nationalPrefixFormattingRule.count)
               ) != nil {
                shouldAddSpaceAfterNationalPrefix = true
            }
            return tempTemplate
        }
        return nil
    }

    func getFormattingTemplate(_ numberPattern: String, numberFormat: String, rawNumber: String) -> String? {
        guard
            let regexManager,
            let matches = try? regexManager.matchedStringByRegex(
                numberPattern,
                string: PhoneNumberConstants.longPhoneNumber
            ),
            let match = matches.first else {
            return nil
        }
        if match.count < rawNumber.count {
            return nil
        }
        var template = regexManager.replaceStringByRegex(
            numberPattern,
            string: match,
            template: numberFormat
        )
        template = regexManager.replaceStringByRegex(
            "9",
            string: template,
            template: PhoneNumberConstants.digitPlaceholder
        )
        return template
    }

    func applyFormattingTemplate(_ template: String, rawNumber: String) -> String {
        guard rawNumber.count > PhoneNumberConstants.minLengthForNSN else { return rawNumber }
        var rebuiltString = String()
        var rebuiltIndex = 0
        for character in template {
            if character == PhoneNumberConstants.digitPlaceholder.first {
                if rebuiltIndex < rawNumber.count {
                    let nationalCharacterIndex = rawNumber.index(rawNumber.startIndex, offsetBy: rebuiltIndex)
                    rebuiltString.append(rawNumber[nationalCharacterIndex])
                    rebuiltIndex += 1
                }
            } else {
                if rebuiltIndex < rawNumber.count {
                    rebuiltString.append(character)
                }
            }
        }
        if rebuiltIndex < rawNumber.count {
            let nationalCharacterIndex = rawNumber.index(rawNumber.startIndex, offsetBy: rebuiltIndex)
            let remainingNationalNumber = String(rawNumber[nationalCharacterIndex...])
            rebuiltString.append(remainingNationalNumber)
        }
        rebuiltString = rebuiltString.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)

        return rebuiltString
    }
}
