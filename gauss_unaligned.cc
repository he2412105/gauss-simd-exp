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

void gauss_simd_unaligned(float *A, float *b, float *x, int n) {
    for (int k = 0; k < n; k++) {
        float pivot = A[k * n + k];
        float32x4_t v_p = vdupq_n_f32(pivot);
        int j = k+1;
        for (; j+4 <= n; j+=4) {
            float32x4_t v = vld1q_f32(&A[k*n+j]);
            v = vdivq_f32(v, v_p);
            vst1q_f32(&A[k*n+j], v);
        }
        for (; j < n; j++) A[k*n+j] /= pivot;
        A[k*n+k] = 1.0;
        b[k] /= pivot;

        for (int i = k+1; i < n; i++) {
            float f = A[i*n+k];
            float32x4_t vf = vdupq_n_f32(f);
            j = k+1;
            for (; j+4 <= n; j+=4) {
                float32x4_t ai = vld1q_f32(&A[i*n+j]);
                float32x4_t ak = vld1q_f32(&A[k*n+j]);
                ai = vsubq_f32(ai, vmulq_f32(vf, ak));
                vst1q_f32(&A[i*n+j], ai);
            }
            for (; j < n; j++) A[i*n+j] -= f * A[k*n+j];
            A[i*n+k] = 0;
            b[i] -= f * b[k];
        }
    }

    for (int i = n-1; i >= 0; i--) {
        x[i] = b[i];
        float32x4_t sum = vdupq_n_f32(0);
        int j = i+1;
        for (; j+4 <= n; j+=4) {
            float32x4_t a = vld1q_f32(&A[i*n+j]);
            float32x4_t xx = vld1q_f32(&x[j]);
            sum = vmlaq_f32(sum, a, xx);
        }
        float s[4]; vst1q_f32(s, sum);
        float total = s[0]+s[1]+s[2]+s[3];
        for (; j < n; j++) total += A[i*n+j] * x[j];
        x[i] -= total;
    }
}

int main() {
    // 非对齐：用 new，不用 aligned_alloc
    float *A = new float[N*N];
    float *b = new float[N];
    float *x = new float[N];

    generate_matrix(A, b, N);

    auto st = chrono::high_resolution_clock::now();
    gauss_simd_unaligned(A, b, x, N);
    auto ed = chrono::high_resolution_clock::now();

    chrono::duration<double, micro> elapsed = ed - st;
    cout << "simd unaligned time: " << elapsed.count() << " us" << endl;

    delete[] A; delete[] b; delete[] x;
    return 0;
}