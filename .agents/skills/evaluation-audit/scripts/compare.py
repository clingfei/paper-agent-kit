"""Check positive baseline/candidate pairs in matching units. No file I/O."""

import argparse
from decimal import Decimal, DecimalException, Subnormal, localcontext


def metrics(metric, ratio):
    change = 100 * (ratio - 1)
    if metric == "time":
        return {"time_overhead_pct": change, "speedup": 1 / ratio}
    if metric == "throughput":
        return {
            "throughput_gain_pct": change,
            "throughput_loss_pct": -change,
            "throughput_ratio": ratio,
        }
    return {
        "footprint_reduction_pct": -change,
        "footprint_increase_pct": change,
        "footprint_ratio": ratio,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("metric", choices=("time", "throughput", "footprint"))
    parser.add_argument("values", nargs="+", metavar="VALUE",
                        help="baseline candidate [baseline candidate ...]")
    parser.add_argument("--geomean", action="store_true",
                        help="also report the equally weighted geometric mean of ratios")
    args = parser.parse_args()
    if len(args.values) % 2:
        parser.error("provide complete baseline/candidate pairs")

    with localcontext() as ctx:
        ctx.prec = 40
        ctx.traps[Subnormal] = True
        try:
            values = [Decimal(s) for s in args.values]
            if any(not v.is_finite() or v <= 0 for v in values):
                parser.error("all inputs must be finite and positive")
            ratios = [c / b for b, c in zip(values[::2], values[1::2])]
            rows = [(f"pair={i}", metrics(args.metric, r))
                    for i, r in enumerate(ratios, start=1)]
            if args.geomean:
                mean = (sum(r.ln() for r in ratios) / len(ratios)).exp()
                # Drop guard digits before subtracting 1 from a near-unit mean.
                ctx.prec = 28
                rows.append(("geomean", metrics(args.metric, +mean)))
        except DecimalException:
            parser.error("invalid number or ratio outside decimal range")

    for label, result in rows:
        print(label, *(f"{k}={v:.12g}" if v else f"{k}=0" for k, v in result.items()))


if __name__ == "__main__":
    main()
