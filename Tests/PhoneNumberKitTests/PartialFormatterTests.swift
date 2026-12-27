//
//  PartialFormatterTests.swift
//  PhoneNumberKit
//
//  Created by Roy Marmelstein on 09/02/2016.
//  Copyright © 2016 Roy Marmelstein. All rights reserved.
//

@testable import PhoneNumberKit
import XCTest

/// Testing partial formatter. Goal is to replicate formatting behaviour of Apple's dialer.
final class PartialFormatterTests: XCTestCase {
    private var utility: PhoneNumberUtility!

    override func setUp() {
        super.setUp()
        utility = PhoneNumberUtility()
    }

    override func tearDown() {
        utility = nil
        super.tearDown()
    }

    /// Input: +33689555555
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B33689555555&country=FR
    func testFrenchNumberFromFrenchRegion() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "FR")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+3"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+3")
        testNumber = "+33"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33")
        testNumber = "+336"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6")
        testNumber = "+3368"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 68")
        testNumber = "+33689"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89")
        testNumber = "+336895"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 5")
        testNumber = "+3368955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55")
        testNumber = "+33689555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 5")
        testNumber = "+336895555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 55")
        testNumber = "+3368955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 55 5")
        testNumber = "+33689555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 55 55")
    }

    /// Input: 0033689555555
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=0033689555555&country=FR
    func testFrenchNumberIDDFromFrenchRegion() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "FR")
        var testNumber = "0"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0")
        testNumber = "00"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00")
        testNumber = "003"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 3")
        testNumber = "0033"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33")
        testNumber = "00336"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6")
        testNumber = "003368"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 68")
        testNumber = "0033689"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89")
        testNumber = "00336895"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89 5")
        testNumber = "003368955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89 55")
        testNumber = "0033689555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89 55 5")
        testNumber = "00336895555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89 55 55")
        testNumber = "003368955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89 55 55 5")
        testNumber = "0033689555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "00 33 6 89 55 55 55")
    }

    // 268 464 1234
    // Test for number that is not the country code's main country
    func testAntiguaNumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AG")
        var number = "2"
        XCTAssertEqual(partialFormatter.formatPartial(number), "2")
        number = "26"
        XCTAssertEqual(partialFormatter.formatPartial(number), "26")
        number = "268"
        XCTAssertEqual(partialFormatter.formatPartial(number), "268")
        number = "2684"
        XCTAssertEqual(partialFormatter.formatPartial(number), "268-4")
        number = "26846"
        XCTAssertEqual(partialFormatter.formatPartial(number), "268-46")
        number = "268464"
        XCTAssertEqual(partialFormatter.formatPartial(number), "268-464")
        number = "2684641"
        XCTAssertEqual(partialFormatter.formatPartial(number), "268-4641")
        number = "26846412"
        XCTAssertEqual(partialFormatter.formatPartial(number), "(268) 464-12")
        number = "268464123"
        XCTAssertEqual(partialFormatter.formatPartial(number), "(268) 464-123")
        number = "2684641234"
        XCTAssertEqual(partialFormatter.formatPartial(number), "(268) 464-1234")
    }

    // Input: +33689555555
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B33689555555&country=US
    func testFrenchNumberFromAmericanRegion() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+3"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+3")
        testNumber = "+33"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33")
        testNumber = "+336"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6")
        testNumber = "+3368"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 68")
        testNumber = "+33689"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89")
        testNumber = "+336895"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 5")
        testNumber = "+3368955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55")
        testNumber = "+33689555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 5")
        testNumber = "+336895555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 55")
        testNumber = "+3368955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 55 5")
        testNumber = "+33689555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+33 6 89 55 55 55")
    }

    // Input: 01133689555555
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=01133689555555&country=US
    func testFrenchNumberIDDFromAmericanRegion() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "0"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0")
        testNumber = "01"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "01")
        testNumber = "011"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011")
        testNumber = "0113"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 3")
        testNumber = "01133"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33")
        testNumber = "011336"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6")
        testNumber = "0113368"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 68")
        testNumber = "01133689"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89")
        testNumber = "011336895"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89 5")
        testNumber = "0113368955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89 55")
        testNumber = "01133689555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89 55 5")
        testNumber = "011336895555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89 55 55")
        testNumber = "0113368955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89 55 55 5")
        testNumber = "01133689555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "011 33 6 89 55 55 55")
    }

    func testInvalidNumberNotANumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        let testNumber = "ae4c08c6-be33-40ef-a417-e5166e307b5e"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "ae4c08c6-be33-40ef-a417-e5166e307b5e")
    }

    /// Input: +390549555555
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B390549555555&country=US
    func testItalianLeadingZeroFromUS() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+3"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+3")
        testNumber = "+39"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39")
        testNumber = "+390"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0")
        testNumber = "+3905"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 05")
        testNumber = "+39054"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 054")
        testNumber = "+390549"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549")
        testNumber = "+3905495"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549 5")
        testNumber = "+39054955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549 55")
        testNumber = "+390549555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549 555")
        testNumber = "+3905495555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549 5555")
        testNumber = "+39054955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549 55555")
        testNumber = "+390549555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+39 0549 555555")
    }

    /// Input: 0689555555
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=0689555555&country=FR
    func testFrenchNumberLocal() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "FR")
        var testNumber = "0"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0")
        testNumber = "06"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06")
        testNumber = "068"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "068")
        testNumber = "0689"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89")
        testNumber = "06895"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89 5")
        testNumber = "068955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89 55")
        testNumber = "0689555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89 55 5")
        testNumber = "06895555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89 55 55")
        testNumber = "068955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89 55 55 5")
        testNumber = "0689555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "06 89 55 55 55")
    }

    func testUSTollFreeNumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "8"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "8")
        testNumber = "80"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "80")
        testNumber = "800"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "800")
        testNumber = "8002"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "800-2")
        testNumber = "80025"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "800-25")
        testNumber = "800253"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "800-253")
        testNumber = "8002530"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "800-2530")
        testNumber = "80025300"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(800) 253-00")
        testNumber = "800253000"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(800) 253-000")
        testNumber = "8002530000"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(800) 253-0000")
    }

    // Issue: https://github.com/marmelroy/PhoneNumberKit/issues/714
    // Input: 3148525477
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=3148525477&country=US
    func testUSNumberStartingWithThree() {
        // 3148525477
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "3"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "3")
        testNumber = "31"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "31")
        testNumber = "314"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "314")
        testNumber = "3148"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "314-8")
        testNumber = "31485"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "314-85")
        testNumber = "314852"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "314-852")
        testNumber = "3148525"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "314-8525")
        testNumber = "31485254"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(314) 852-54")
        testNumber = "314852547"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(314) 852-547")
        testNumber = "3148525477"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(314) 852-5477")
    }

    // Issue: https://github.com/marmelroy/PhoneNumberKit/issues/602
    // Input: 4372234563
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=4372234563&country=CA
    func testCANumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "CA")
        var testNumber = "4"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "4")
        testNumber = "43"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "43")
        testNumber = "437"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "437")
        testNumber = "4372"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "437-2")
        testNumber = "43722"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "437-22")
        testNumber = "437223"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "437-223")
        testNumber = "4372234"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "437-2234")
        testNumber = "43722345"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(437) 223-45")
        testNumber = "437223456"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(437) 223-456")
        testNumber = "4372234563"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "(437) 223-4563")
    }

    // Issues: https://github.com/marmelroy/PhoneNumberKit/issues/231, https://github.com/marmelroy/PhoneNumberKit/issues/543
    // Input: 16502530000
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=16502530000&country=US
    func testUSNumberWithNationalPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        XCTAssertEqual(partialFormatter.formatPartial("16502530000"), "1 (650) 253-0000")
    }

    // 16502530000
    func testUSNumberWithNationalPrefixAsYouType() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "1"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1")
        testNumber = "16"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "16")
        testNumber = "165"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "165")
        testNumber = "1650"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 650")
        testNumber = "16502"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 650-2")
        testNumber = "165025"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 650-25")
        testNumber = "1650253"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 650-253")
        testNumber = "16502530"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 650-2530")
        testNumber = "165025300"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 (650) 253-00")
        testNumber = "1650253000"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 (650) 253-000")
        testNumber = "16502530000"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1 (650) 253-0000")
    }

    // Input: 14372234563
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=14372234563&country=CA
    func testCANumberWithNationalPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "CA")
        XCTAssertEqual(partialFormatter.formatPartial("14372234563"), "1 (437) 223-4563")
    }

    func testUSNumberWithoutNationalPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        XCTAssertEqual(partialFormatter.formatPartial("+16502530000"), "+1 (650) 253-0000")
        XCTAssertEqual(partialFormatter.formatPartial("6502530000"), "(650) 253-0000")
    }

    // The national prefix must be stripped before maxDigits is applied, so the last digit is kept
    func testUSNumberWithNationalPrefixWithoutPrefixAndMaxDigits() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US", withPrefix: false, maxDigits: 10)
        XCTAssertEqual(partialFormatter.formatPartial("16502530000"), "(650) 253-0000")
    }

    // St Petersburg's area code 812 starts with Russia's national prefix 8
    // Input: +78123456789
    // Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B78123456789&country=RU
    func testRUNumberWithAreaCodeStartingWithNationalPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "RU")
        var testNumber = "+78"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+7 8")
        testNumber = "+781"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+7 81")
        testNumber = "+7812"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+7 812")
        testNumber = "+781234"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+7 812 34")
        testNumber = "+78123456"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+7 812 345-6")
        testNumber = "+78123456789"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+7 812 345-67-89")
    }

    func testRUNumberWithAreaCodeStartingWithNationalPrefixWithoutPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "RU", withPrefix: false)
        XCTAssertEqual(partialFormatter.formatPartial("+78123456789"), "812 345-67-89")
        XCTAssertEqual(partialFormatter.nationalNumber(from: "+78123456789"), "8123456789")
        XCTAssertEqual(PartialFormatter(utility: utility, defaultRegion: "RU").nationalNumber(from: "+78123456789"), "8123456789")
    }

    // Issue: https://github.com/marmelroy/PhoneNumberKit/issues/887
    // Input: +543876151234
    // Expected result: the as-you-type output of libphonenumber's JavaScript demo for region AR
    func testARNumberMatchingNationalPrefixPatternAfterCountryCode() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AR")
        var testNumber = "+543"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 3")
        testNumber = "+5438"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 38")
        testNumber = "+54387"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387")
        testNumber = "+543876"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 3876")
        testNumber = "+5438761"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387 61")
        testNumber = "+54387615"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387 615")
        testNumber = "+543876151"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387 615-1")
        testNumber = "+5438761512"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387 615-12")
        testNumber = "+54387615123"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387 615-123")
        testNumber = "+543876151234"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+54 387 615-1234")
    }

    // An international format is used after a plus sign: Argentina's national format for mobiles adds a 15
    func testARMobileNumberUsesInternationalFormat() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AR")
        XCTAssertEqual(partialFormatter.formatPartial("+54911234"), "+54 9 11 234")
        XCTAssertEqual(partialFormatter.formatPartial("+5491123456789"), "+54 9 11 2345-6789")
    }

    func testARNumberMatchingNationalPrefixPatternAfterCountryCodeWithoutPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AR", withPrefix: false)
        XCTAssertEqual(partialFormatter.formatPartial("+543876151234"), "387 615-1234")
        XCTAssertEqual(partialFormatter.formatPartial("+54387615"), "387 615")
        XCTAssertEqual(partialFormatter.nationalNumber(from: "+543876151234"), "3876151234")
    }

    // Without a plus sign or IDD, the national prefix is still removed
    func testNationalPrefixIsRemovedFromNationalNumbers() {
        XCTAssertEqual(PartialFormatter(utility: utility, defaultRegion: "RU").formatPartial("88123456789"), "8 812 345-67-89")
        XCTAssertEqual(PartialFormatter(utility: utility, defaultRegion: "RU", withPrefix: false).formatPartial("88123456789"), "812 345-67-89")
        XCTAssertEqual(PartialFormatter(utility: utility, defaultRegion: "GB", withPrefix: false).formatPartial("07911123456"), "7911 123456")

        // Also when the same formatter has just formatted a number, as a text field does
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "GB")
        XCTAssertEqual(partialFormatter.formatPartial("+447911123456"), "+44 7911 123456")
        XCTAssertEqual(partialFormatter.formatPartial("07911123456"), "07911 123456")
        XCTAssertEqual(partialFormatter.nationalNumber(from: "07911123456"), "7911123456")
    }

    // A national prefix typed after the country code is left unformatted, as no format matches it
    // Input: +4407911123456
    // Expected result: the as-you-type output of libphonenumber's JavaScript demo for region GB
    func testNationalPrefixAfterCountryCodeIsLeftUnformatted() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "GB")
        var testNumber = "+440"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+44 0")
        testNumber = "+4407"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+44 07")
        testNumber = "+44079"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+44079")
        testNumber = "+4407911"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+4407911")
        testNumber = "+440791112345"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+440791112345")
        testNumber = "+4407911123456"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+4407911123456")
        XCTAssertEqual(partialFormatter.nationalNumber(from: testNumber), "7911123456")

        // Without the prefix, the same digits are shown
        partialFormatter.withPrefix = false
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07911123456")
        XCTAssertEqual(partialFormatter.nationalNumber(from: testNumber), "7911123456")
    }

    // A national prefix typed after the country code doesn't count towards maxDigits
    func testNationalPrefixAfterCountryCodeWithMaxDigits() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "GB", maxDigits: 10)
        XCTAssertEqual(partialFormatter.nationalNumber(from: "+4407911123456"), "7911123456")
        XCTAssertEqual(partialFormatter.formatPartial("+4407911123456"), "+4407911123456")
        // A digit typed after the limit is dropped, not the last subscriber digit
        XCTAssertEqual(partialFormatter.nationalNumber(from: "+44079111234567"), "7911123456")
        XCTAssertEqual(partialFormatter.formatPartial("+44079111234567"), "+4407911123456")
        XCTAssertEqual(partialFormatter.formatPartial("+4479111234567"), "+44 7911 123456")

        // Leading digits that aren't a national prefix are kept
        let ruFormatter = PartialFormatter(utility: utility, defaultRegion: "RU", maxDigits: 10)
        XCTAssertEqual(ruFormatter.nationalNumber(from: "+78123456789"), "8123456789")
        XCTAssertEqual(ruFormatter.formatPartial("+781234567890"), "+7 812 345-67-89")
        let arFormatter = PartialFormatter(utility: utility, defaultRegion: "AR", maxDigits: 10)
        XCTAssertEqual(arFormatter.nationalNumber(from: "+543876151234"), "3876151234")
        XCTAssertEqual(arFormatter.formatPartial("+5438761512345"), "+54 387 615-1234")
    }

    // 07739555555
    func testUKMobileNumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "GB")
        var testNumber = "0"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0")
        testNumber = "07"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07")
        testNumber = "077"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "077")
        testNumber = "0773"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0773")
        testNumber = "07739"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739")
        testNumber = "077395"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 5")
        testNumber = "0773955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 55")
        testNumber = "07739555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555")
        testNumber = "077395555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 5555")
        testNumber = "0773955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 55555")
        testNumber = "07739555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555")
    }

    // 07739555555,9
    func testUKMobileNumberWithDigitsPausesAndWaits() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "GB")
        var testNumber = "0"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0")
        testNumber = "07"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07")
        testNumber = "077"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "077")
        testNumber = "0773"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "0773")
        testNumber = "07739"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739")
        testNumber = "077395"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 5")
        testNumber = "0773955"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 55")
        testNumber = "07739555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555")
        testNumber = "077395555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 5555")
        testNumber = "0773955555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 55555")
        testNumber = "07739555555"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555")
        testNumber = "07739555555,"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555,")
        testNumber = "07739555555,9"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555,9")
        testNumber = "07739555555,9,"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739555555,9,")
        testNumber = "07739555555,9,1"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555,9,1")
        testNumber = "07739555555,9,1;"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber),
                       "07739555555,9,1;") // not quite the expected, should keep formatting and just add pauses and
        // waits during typing.
        testNumber = "07739555555,9,1;2"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555,9,1;2")
        testNumber = "07739555555,9,1;2;"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber),
                       "07739555555,9,1;2;") // not quite the expected, should keep formatting and just add pauses and
        // waits during typing.
        testNumber = "07739555555,9,1;2;5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "07739 555555,9,1;2;5")
    }

    /// Input: +٩٧١٥٠٠٥٠٠٥٥٠ (+971500500550)
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B971500500550&country=AE
    func testAENumberWithHinduArabicNumerals() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AE")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+٩"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+9")
        testNumber = "+٩٧"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+97")
        testNumber = "+٩٧١"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971")
        testNumber = "+٩٧١٥"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 5")
        testNumber = "+٩٧١٥٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50")
        testNumber = "+٩٧١٥٠٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 0")
        testNumber = "+٩٧١٥٠٠٥"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 05")
        testNumber = "+٩٧١٥٠٠٥٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050")
        testNumber = "+٩٧١٥٠٠٥٠٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0")
        testNumber = "+٩٧١٥٠٠٥٠٠٥"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 05")
        testNumber = "+٩٧١٥٠٠٥٠٠٥٥"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 055")
        testNumber = "+٩٧١٥٠٠٥٠٠٥٥٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0550")
    }

    /// Input: +٩٧١5٠٠5٠٠55٠ (+971500500550)
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B971500500550&country=AE
    func testAENumberWithMixedHinduArabicNumerals() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AE")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+٩"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+9")
        testNumber = "+٩٧"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+97")
        testNumber = "+٩٧١"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971")
        testNumber = "+٩٧١5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 5")
        testNumber = "+٩٧١5٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50")
        testNumber = "+٩٧١5٠٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 0")
        testNumber = "+٩٧١5٠٠5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 05")
        testNumber = "+٩٧١5٠٠5٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050")
        testNumber = "+٩٧١5٠٠5٠٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0")
        testNumber = "+٩٧١5٠٠5٠٠5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 05")
        testNumber = "+٩٧١5٠٠5٠٠55"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 055")
        testNumber = "+٩٧١5٠٠5٠٠55٠"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0550")
    }

    /// Input: +۹۷۱۵۰۰۵۰۰۵۵۰ (+971500500550)
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B971500500550&country=AE
    func testAENumberWithEasternArabicNumerals() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AE")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+۹"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+9")
        testNumber = "+۹۷"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+97")
        testNumber = "+۹۷١"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971")
        testNumber = "+۹۷۱۵"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 5")
        testNumber = "+۹۷۱۵۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50")
        testNumber = "+۹۷۱۵۰۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 0")
        testNumber = "+۹۷۱۵۰۰۵"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 05")
        testNumber = "+۹۷۱۵۰۰۵۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050")
        testNumber = "+۹۷۱۵۰۰۵۰۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0")
        testNumber = "+۹۷۱۵۰۰۵۰۰۵"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 05")
        testNumber = "+۹۷۱۵۰۰۵۰۰۵۵"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 055")
        testNumber = "+۹۷۱۵۰۰۵۰۰۵۵۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0550")
    }

    /// Input: +۹۷۱5۰۰5۰۰55۰ (+971500500550)
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B971500500550&country=AE
    func testAENumberWithMixedEasternArabicNumerals() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "AE")
        var testNumber = "+"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+")
        testNumber = "+۹"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+9")
        testNumber = "+۹۷"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+97")
        testNumber = "+۹۷١"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971")
        testNumber = "+۹۷۱5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 5")
        testNumber = "+۹۷۱5۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50")
        testNumber = "+۹۷۱5۰۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 0")
        testNumber = "+۹۷۱5۰۰5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 05")
        testNumber = "+۹۷۱5۰۰5۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050")
        testNumber = "+۹۷۱5۰۰5۰۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0")
        testNumber = "+۹۷۱5۰۰5۰۰5"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 05")
        testNumber = "+۹۷۱5۰۰5۰۰55"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 055")
        testNumber = "+۹۷۱5۰۰5۰۰55۰"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "+971 50 050 0550")
    }

    /// Input: ０３１２３４５６７８ (0312345678)
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=0312345678&country=JP
    func testJPNumberWithFullWidthDigits() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "JP")
        let testNumber = "０３１２３４５６７８"
        let expected = ["0", "03", "031", "03-12", "03-123", "03-1234", "03-1234-5", "03-1234-56", "03-1234-567", "03-1234-5678"]
        for (index, result) in expected.enumerated() {
            XCTAssertEqual(partialFormatter.formatPartial(String(testNumber.prefix(index + 1))), result)
        }
        // A text field contains the formatted number when the next digit is typed
        XCTAssertEqual(partialFormatter.formatPartial("03-12３"), "03-123")
        XCTAssertEqual(partialFormatter.formatPartial("03-1234-567８"), "03-1234-5678")
    }

    /// Input: ＋８１３１２３４５６７８ (+81312345678)
    /// Expected result: https://libphonenumber.appspot.com/phonenumberparser?number=%2B81312345678&country=US
    func testJPNumberWithFullWidthPlusSign() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        let testNumber = "＋８１３１２３４５６７８"
        let expected = ["+8", "+81", "+81 3", "+81 31", "+81 3-12", "+81 3-123", "+81 3-1234", "+81 3-1234-5", "+81 3-1234-56", "+81 3-1234-567", "+81 3-1234-5678"]
        for (index, result) in expected.enumerated() {
            XCTAssertEqual(partialFormatter.formatPartial(String(testNumber.prefix(index + 2))), result)
        }
        XCTAssertEqual(partialFormatter.currentRegion, "JP")
        XCTAssertEqual(partialFormatter.formatPartial("＋81312345678"), "+81 3-1234-5678")

        partialFormatter.withPrefix = false
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "3-1234-5678")
        XCTAssertEqual(PartialFormatter(utility: utility, defaultRegion: "US").nationalNumber(from: testNumber), "312345678")
    }

    func testInternationalPrefixWithNonASCIIDigits() {
        let jpFormatter = PartialFormatter(utility: utility, defaultRegion: "JP")
        XCTAssertEqual(jpFormatter.formatPartial("０１０１６５０２５３００００"), "010 1 (650) 253-0000")
        XCTAssertEqual(jpFormatter.currentRegion, "US")

        let aeFormatter = PartialFormatter(utility: utility, defaultRegion: "AE")
        XCTAssertEqual(aeFormatter.formatPartial("٠٠٩٧١٥٠٠٥٠٠٥٥٠"), "00 971 50 050 0550")
        XCTAssertEqual(aeFormatter.formatPartial("۰۰۹۷۱۵۰۰۵۰۰۵۵۰"), "00 971 50 050 0550")
    }

    func testPausesAndWaitsWithFullWidthDigits() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "JP")
        XCTAssertEqual(partialFormatter.formatPartial("０３１２３４５６７８,１２３"), "03-1234-5678,123")
        XCTAssertEqual(partialFormatter.formatPartial("０３１２３４５６７８;１２３"), "03-1234-5678;123")
        // Other characters after a pause are kept as typed
        XCTAssertEqual(partialFormatter.formatPartial("０３１２３４５６７８;Ext １２３"), "03-1234-5678;Ext 123")
    }

    func testWithPrefixDisabled() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "CZ")
        partialFormatter.withPrefix = false
        let formatted = partialFormatter.formatPartial("+420777123456")
        XCTAssertEqual(formatted, "777 123 456")
    }

    // MARK: region prediction

    func testMinimalFrenchNumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        _ = partialFormatter.formatPartial("+33")
        XCTAssertEqual(partialFormatter.currentRegion, "FR")
    }

    func testMinimalUSNumberFromFrance() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "FR")
        _ = partialFormatter.formatPartial("+1")
        XCTAssertEqual(partialFormatter.currentRegion, "US")
    }

    func testRegionResetsWithEachCallToFormatPartial() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "DE")
        _ = partialFormatter.formatPartial("+1 212 555 1212")
        XCTAssertEqual(partialFormatter.currentRegion, "US")
        _ = partialFormatter.formatPartial("invalid raw number")
        XCTAssertEqual(partialFormatter.currentRegion, "DE")
    }

    // MARK: max digits

    func testMaxDigits() {
        func test(_ maxDigits: Int?, _ formatted: String) {
            let partialFormatter = PartialFormatter(
                utility: utility,
                defaultRegion: "US",
                maxDigits: maxDigits
            )
            XCTAssertEqual(partialFormatter.formatPartial("555 555 5555"), formatted)
        }

        test(nil, "(555) 555-5555")
        test(0, "")
        test(1, "5")
        test(2, "55")
        test(3, "555")
        test(4, "555-5")
        test(5, "555-55")
        test(6, "555-555")
        test(7, "555-5555")
        test(8, "(555) 555-55")
        test(9, "(555) 555-555")
        test(10, "(555) 555-5555")
        test(11, "(555) 555-5555")
    }

    // MARK: convenience initializer

    func testConvenienceInitializerAllowsFormatting() {
        let partialFormatter = PartialFormatter(defaultRegion: "US")

        let testNumber = "8675309"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "867-5309")
    }

    // *144
    func testBrazilianOperatorService() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "BR")
        var testNumber = "*"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*")
        testNumber = "*1"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*1")
        testNumber = "*14"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*14")
        testNumber = "*144"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*144")
    }

    // *#06#
    func testImeiCodeRetrieval() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "BR")
        var testNumber = "*"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*")
        testNumber = "*#"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#")
        testNumber = "*#0"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#0")
        testNumber = "*#06"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#06")
        testNumber = "*#06#"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#06#")
    }

    // *#*6#
    func testAsteriskShouldNotBeRejectedInTheMiddle() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "BR")
        var testNumber = "*"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*")
        testNumber = "*#"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#")
        testNumber = "*#*"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#*")
        testNumber = "*#*6"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#*6")
        testNumber = "*#*6#"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#*6#")
    }

    // *#*6#
    func testPoundShouldNotBeRejectedInTheMiddle() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "BR")
        var testNumber = "*"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*")
        testNumber = "*#"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#")
        testNumber = "*#*"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#*")
        testNumber = "*#*6"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#*6")
        testNumber = "*#*6#"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "*#*6#")
    }

    // Pauses and waits
    // (http://allgaierconsulting.com/techtalk/2014/8/1/why-and-how-to-insert-a-pause-or-wait-key-on-your-iphone)

    // 650,9,2
    func testPausedPhoneNumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "6"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "6")
        testNumber = "65"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "65")
        testNumber = "650"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "650")
        testNumber = "650,"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "650,")
        testNumber = "650,9"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "650,9")
        testNumber = "650,9,"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "650,9,")
        testNumber = "650,9,2"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "650,9,2")
    }

    // 121;4
    func testWaitPhoneNumber() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        var testNumber = "1"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "1")
        testNumber = "12"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "12")
        testNumber = "121"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "121")
        testNumber = "121;"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "121;")
        testNumber = "121;4"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "121;4")
    }

    func testMinimalRUNumberFromESRegion() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "ES")
        _ = partialFormatter.formatPartial("+7")
        XCTAssertEqual(partialFormatter.currentRegion, "RU")
    }

    func testMinimalRUNumberFromUSRegion() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        _ = partialFormatter.formatPartial("+7")
        XCTAssertEqual(partialFormatter.currentRegion, "RU")
    }
    
    func testJerseyPhoneNumberWithoutPrefix() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "JE", withPrefix: false)
        let testNumber = "078297"
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), "7829 7")
    }

    func testInputOverMaxLengthIsReturnedUnchanged() {
        let partialFormatter = PartialFormatter(utility: utility, defaultRegion: "US")
        let testNumber = String(repeating: "1", count: PhoneNumberConstants.maxInputStringLength + 1)
        XCTAssertEqual(partialFormatter.formatPartial(testNumber), testNumber)
        XCTAssertEqual(partialFormatter.nationalNumber(from: testNumber), testNumber)
    }
}
