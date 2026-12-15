import ParcelCore

func fail(_ message: String) -> Never {
    var error = StandardError()
    print(message, to: &error)
    exitFailure()
}

#if canImport(Darwin)
import Darwin
#else
import Glibc
#endif

struct StandardError: TextOutputStream {
    mutating func write(_ string: String) {
        string.withCString { pointer in _ = fputs(pointer, stderr) }
    }
}

func exitFailure() -> Never { exit(2) }

let arguments = CommandLine.arguments.dropFirst()
guard let first = arguments.first, let capacity = Int64(first), capacity > 0 else {
    fail("Usage: parcel-batch CAPACITY [WEIGHT ...]")
}
let weights = arguments.dropFirst().map { argument -> Int64 in
    guard let weight = Int64(argument), weight > 0, weight <= capacity else {
        fail("Each weight must be an integer between 1 and the capacity.")
    }
    return weight
}
var ends = Array(repeating: 0, count: weights.count)
let count = plan_batches(weights, weights.count, capacity, &ends)
print("Batches: \(count)")
var start = 0
for end in ends.prefix(count) {
    print(weights[start..<end].map(String.init).joined(separator: " "))
    start = end
}
