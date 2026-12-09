import XCTest
@testable import SaasTcoSwift

final class TcoModelTests: XCTestCase {
    func testDeterministicThreeYearTco() {
        let schedule = PricingSchedule(
            vendor: "Flat-Rate Fleet Telematics",
            baseMonthly: 0.0,
            perUnitMonthly: 28.0,
            activeUnits: 50,
            requiredAddonsMonthly: 100.0,
            onboardingFee: 1500.0,
            annualEscalator: 0.05
        )
        let result = TcoAudit.evaluate(schedule)
        XCTAssertEqual(result.year1, 19500.0, accuracy: 0.01)
        XCTAssertEqual(result.year2, 18900.0, accuracy: 0.01)
        XCTAssertEqual(result.year3, 19845.0, accuracy: 0.01)
        XCTAssertEqual(result.total3Year, 58245.0, accuracy: 0.01)
    }
}
