//! The program of the trial. Its arguments are ignored, so that the performance gate can run it like hl.

use std::hint::black_box;

/// Sets how long the program runs: each more takes about 60% longer.
const N: u32 = 27;

fn main() {
    println!("Fibonacci: {}", fibonacci(black_box(N)));
}

fn fibonacci(n: u32) -> u64 {
    // The first two numbers are 0 and 1.
    if n < 2 {
        return n.into();
    }
    black_box(fibonacci(n - 1) + fibonacci(n - 2))
}
