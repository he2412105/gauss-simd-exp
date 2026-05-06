#include <iostream>
#include <chrono>
#include <cstdlib>
#include <cmath>
using namespace std;

const int N = 1024;

void generate_matrix(float *A, float *b, int n) {
    for (int i = 0; i < n; i++) {
        float sum = 0;
        for (int j = 0; j < n; j++) {
            if (i != j) {
                A[i * n + j] = (rand() % 100) / 100.0;
                sum += fabs(A[i * n + j]);
            }
        }
        A[i * n + i] = sum + 1.0;
        b[i] = rand() % 100;
    }
}

void gauss_serial(float *A, float *b, float *x, int n) {
    for (int k = 0; k < n; k++) {
        float pivot = A[k * n + k];
        for (int j = k + 1; j < n; j++)
            A[k * n + j] /= pivot;
        A[k * n + k] = 1.0;
        b[k] /= pivot;

        for (int i = k + 1; i < n; i++) {
            float factor = A[i * n + k];
            for (int j = k + 1; j < n; j++)
                A[i * n + j] -= factor * A[k * n + j];
            A[i * n + k] = 0.0;
            b[i] -= factor * b[k];
        }
    }

    for (int i = n - 1; i >= 0; i--) {
        x[i] = b[i];
        for (int j = i + 1; j < n; j++)
            x[i] -= A[i * n + j] * x[j];
    }
}

int main() {
    float *A = new float[N * N];
    float *b = new float[N];
    float *x = new float[N];

    generate_matrix(A, b, N);

    auto st = chrono::high_resolution_clock::now();
    gauss_serial(A, b, x, N);
    auto ed = chrono::high_resolution_clock::now();

    chrono::duration<double, micro> elapsed = ed - st;
    cout << "serial time: " << elapsed.count() << " us" << endl;

    delete[] A;
    delete[] b;
    delete[] x;
    return 0;
}