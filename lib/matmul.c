#include <stdio.h>

#define N 512  // Define N for use in main()

void matmul(double A[N][N], double B[N][N], double C[N][N]) {
    double scale = 2.0; // loop-invariant scalar

    for (int i = 0; i < N; ++i) {
        for (int j = 0; j < N; ++j) {
            C[i][j] = scale * A[i][j] + B[i][j];
        }
    }
}

int main() {
    double A[N][N], B[N][N], C[N][N];
    for (int i = 0; i < N; i++)
        for (int j = 0; j < N; j++) {
            A[i][j] = i + j;
            B[i][j] = i - j;
        }

    matmul(A, B, C);

    printf("%f\n", C[N-1][N-1]);
    return 0;
}

