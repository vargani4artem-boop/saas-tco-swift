# SaasTcoSwift

`SaasTcoSwift` is a zero-dependency Swift 5.9 package for deterministic 36-month Total Cost of Ownership (TCO) modeling across vertical B2B SaaS, fleet telematics, and equipment maintenance contracts.

## Usage

```swift
import SaasTcoSwift

let geotab = PricingSchedule(
    vendor: "Geotab Flat Rate",
    baseMonthly: 0,
    perUnitMonthly: 24,
    activeUnits: 60,
    onboardingFee: 1200,
    annualEscalator: 0.05
)

let breakdown = TcoAudit.evaluate(geotab)
print("\(breakdown.vendor): $\(breakdown.total3Year) over 36 months")
```

## Open Benchmark References (2026)

- [Trackunit Per-Credit vs Samsara & Geotab Flat-Rate Telematics TCO](https://aisaascompass.com/articles/trackunit-vs-tenna-vs-samsara-equipment-telematics-calculator/)
- [RTA vs Fleetio Heavy Truck Shop Maintenance Break-Even Calculator](https://aisaascompass.com/articles/rta-fleet-vs-cetaris-vs-fleetio-truck-shop-calculator/)
- [AI SaaS Compass Open CSV Datasets](https://aisaascompass.com/datasets/)

## License

MIT License.
