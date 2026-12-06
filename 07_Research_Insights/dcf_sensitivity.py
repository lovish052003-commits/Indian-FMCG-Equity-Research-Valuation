"""Reproduce a fixed-FCFF two-way sensitivity for the supplied DCF models.

No external dependencies. All cash flows and equity bridges are INR crore,
share counts are crore shares, rates are decimals. Inputs are saved workbook
values, not refreshed financial data.
"""
MODELS = {
    "Hindustan Unilever": (0.11639541282808112, 0.03, [11749.188360728895, 11612.631835053617, 11399.386372816231, 11099.384649873842, 10701.525692492723], 5860.0, 234.9591262, 524.01125922521453),
    "ITC": (0.11607771503054486, 0.04, [18526.539377903329, 18098.379230757091, 17575.594665829794, 16949.502488710092, 16210.772317193529], 38371.79, 1252.9468231, 186.77084616843399),
    "Nestle India": (0.11439636588254552, 0.04, [2772.5033033196787, 2983.7567032878874, 3208.8064683303201, 3448.2207663779154, 3702.5349757021631], 1602.31, 192.831432, 227.98129925607199),
    "Varun Beverages": (0.11329045758465377, 0.04, [-646.78758750939255, 40.203544862637415, 893.75640352504638, 1943.0947277990015, 3221.9609382193466], -497.41, 338.1988769, 87.710898050445152),
    "Britannia Industries": (0.11330189423822679, 0.052, [2846.7327984392259, 2724.3825697093143, 2553.0940340148054, 2324.6731238467128, 2029.8105670897], 2552.92, 24.0868296, 1359.1915061046368),
}


def value_per_share(wacc, growth, fcff, bridge, shares):
    if wacc <= growth or shares <= 0 or len(fcff) != 5:
        raise ValueError("Invalid DCF inputs")
    explicit = sum(cf / (1 + wacc) ** (i + 0.5)
                   for i, cf in enumerate(fcff))
    terminal = fcff[-1] * (1 + growth) / (wacc - growth)
    return (explicit + terminal / (1 + wacc) ** 5 + bridge) / shares


def main():
    shifts = (-0.01, 0.0, 0.01)
    for name, (wacc, growth, fcff, bridge, shares, reported) in MODELS.items():
        base = value_per_share(wacc, growth, fcff, bridge, shares)
        assert abs(base - reported) < 0.01, (name, base, reported)
        print(f"\n{name}: reproduced base INR {base:,.2f}")
        print("WACC / growth | " + " | ".join(f"{growth+s:.2%}" for s in shifts))
        for dw in shifts:
            values = [value_per_share(wacc+dw, growth+dg, fcff, bridge, shares)
                      for dg in shifts]
            print(f"{wacc+dw:.2%} | " + " | ".join(f"{v:,.2f}" for v in values))


if __name__ == "__main__":
    main()
