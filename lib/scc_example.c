// file: scc_example.c
#include <stdio.h>

// Forward declarations
int even(int n);
int odd(int n);

int even(int n) {
    if (n == 0)
        return 1;
    return odd(n - 1);
}

int odd(int n) {
    if (n == 0)
        return 0;
    return even(n - 1);
}

// Simple acyclic function
int square(int x) {
    return x * x;
}

// A wrapper that depends on both cycles and non-cycles
int parity_score(int n) {
    if (even(n))
        return square(n);
    else
        return -square(n);
}

int main() {
    int n = 5;
    int result = parity_score(n);
    printf("Result = %d\n", result);
    return 0;
}

