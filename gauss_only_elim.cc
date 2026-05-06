#include <iostream>
#include <chrono>
#include <cstdlib>
#include <cmath>
#include <arm_neon.h>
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

// 只向量化【行消去】，主元行和回代保持串行
void gauss_only_elim_simd(float *A, float *b, float *x, int n) {
    for (int k = 0; k < n; k++) {
        // 主元行归一化：串行
        float pivot = A[k * n + k];
        for (int j = k + 1; j < n; j++)
            A[k * n + j] /= pivot;
        A[k * n + k] = 1.0;
        b[k] /= pivot;

        // 行消去：SIMD 向量化
        for (int i = k + 1; i < n; i++) {
            float factor = A[i * n + k];
            float32x4_t v_factor = vdupq_n_f32(factor);
            int j = k + 1;

            for (; j + 4 <= n; j += 4) {
                float32x4_t v_ai = vld1q_f32(&A[i * n + j]);
                float32x4_t v_ak = vld1q_f32(&A[k * n + j]);
                v_ai = vsubq_f32(v_ai, vmulq_f32(v_factor, v_ak));
                vst1q_f32(&A[i * n + j], v_ai);
            }
            for (; j < n; j++)
                A[i * n + j] -= factor * A[k * n + j];

            A[i * n + k] = 0.0;
            b[i] -= factor * b[k];
        }
    }

    // 回代：串行
    for (int i = n - 1; i >= 0; i--) {
        x[i] = b[i];
        for (int j = i + 1; j < n; j++)
            x[i] -= A[i * n + j] * x[j];
    }
}

int main() {
    float *A = (float*)aligned_alloc(16, N * N * sizeof(float));
    float *b = (float*)aligned_alloc(16, N * sizeof(float));
    float *x = (float*)aligned_alloc(16, N * sizeof(float));

    generate_matrix(A, b, N);

    auto st = chrono::high_resolution_clock::now();
    gauss_only_elim_simd(A, b, x, N);
    auto ed = chrono::high_resolution_clock::now();

    chrono::duration<double, micro> elapsed = ed - st;
    cout << "only elim simd time: " << elapsed.count() << " us" << endl;

    free(A); free(b); free(x);
    return 0;
}