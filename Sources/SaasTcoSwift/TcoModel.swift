import Foundation

/// Vendor subscription inputs for a deterministic 36-month B2B SaaS TCO audit.
public struct PricingSchedule: Sendable, Equatable {
    public let vendor: String
    public let baseMonthly: Double
    public let perUnitMonthly: Double
    public let activeUnits: Int
    public let requiredAddonsMonthly: Double
    public let onboardingFee: Double
    public let annualEscalator: Double

    public init(
        vendor: String,
        baseMonthly: Double,
        perUnitMonthly: Double,
        activeUnits: Int,
        requiredAddonsMonthly: Double = 0.0,
        onboardingFee: Double = 0.0,
        annualEscalator: Double = 0.07
    ) {
        self.vendor = vendor
        self.baseMonthly = baseMonthly
        self.perUnitMonthly = perUnitMonthly
        self.activeUnits = activeUnits
        self.requiredAddonsMonthly = requiredAddonsMonthly
        self.onboardingFee = onboardingFee
        self.annualEscalator = annualEscalator
    }
}

/// Auditable 3-year cash outflow breakdown across Year 1, Year 2, and Year 3.
public struct AuditBreakdown: Sendable, Equatable {
    public let vendor: String
    public let year1: Double
    public let year2: Double
    public let year3: Double
    public let total3Year: Double
    public let effectiveMonthly: Double
}

/// Deterministic vertical SaaS and fleet telematics TCO audit engine.
public enum TcoAudit {
    /// Evaluates cumulative 36-month cash outflow including onboarding and compounding renewals.
    public static func evaluate(_ schedule: PricingSchedule) -> AuditBreakdown {
        let monthly = schedule.baseMonthly
            + (schedule.perUnitMonthly * Double(schedule.activeUnits))
            + schedule.requiredAddonsMonthly
        let y1 = schedule.onboardingFee + (monthly * 12.0)
        let y2 = monthly * (1.0 + schedule.annualEscalator) * 12.0
        let y3 = monthly * pow(1.0 + schedule.annualEscalator, 2.0) * 12.0
        let total = y1 + y2 + y3
        return AuditBreakdown(
            vendor: schedule.vendor,
            year1: roundToCents(y1),
            year2: roundToCents(y2),
            year3: roundToCents(y3),
            total3Year: roundToCents(total),
            effectiveMonthly: roundToCents(total / 36.0)
        )
    }

    /// Returns 3-year net savings of choosing `candidate` over `baseline`.
    public static func netSavings3Year(candidate: PricingSchedule, baseline: PricingSchedule) -> Double {
        roundToCents(evaluate(baseline).total3Year - evaluate(candidate).total3Year)
    }

    private static func roundToCents(_ value: Double) -> Double {
        (value * 100.0).rounded() / 100.0
    }
}
