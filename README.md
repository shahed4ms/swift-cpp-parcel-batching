# Parcel Batching

Split a queue of parcels into the fewest capacity-limited batches while preserving parcel order. The Swift CLI validates the input and formats the plan. A C++17 engine computes batch boundaries through a small C interface.

## Run

Requires Swift 5.9 or newer and a C++17 compiler.

```sh
swift run parcel-batch 10 4 6 7 3 2
```

```text
Batches: 3
4 6
7 3
2
```

The first argument is the batch capacity. Each subsequent argument is a parcel weight in the same unit. The example uses synthetic data. All weights must be positive integers at most equal to the capacity.

The engine packs the longest prefix that fits into each batch. No valid first batch can include more parcels, and consuming that prefix leaves a suffix that needs no more batches than a longer suffix. Repeating this choice gives a minimum batch count in one pass.

The planner uses weight alone and preserves the input order. It does not account for parcel dimensions or optimize layouts with reordering.

## Resume bullet

Built a Swift command-line tool with a C++17 engine that computes minimum ordered parcel batches in linear time using a C interface.
