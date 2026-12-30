def verify_odd_sum(n: int) -> bool:
    if not isinstance(n, int) or isinstance(n, bool):
        raise TypeError("n must be an integer")

    if n < 0:
        raise ValueError("n must be non-negative")

    odd_sum = sum(2 * k + 1 for k in range(n))
    expected = n ** 2

    return odd_sum == expected

def main():
    test_values = [
        0, 1, 2, 3, 5, 10, 100,
        1000, 10000, 100000
    ]

    for n in test_values:
        result = verify_odd_sum(n)
        print(f"n={n:6} | verified={result}")
        assert result, f"Failure at n={n}"

    print("\nAll computational tests passed.")

if __name__ == "__main__":
    main()
