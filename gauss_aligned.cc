
#include <vector>
#include <cstring>
#include <string>
#include <iostream>
#include <fstream>
#include <chrono>
#include <iomanip>
#include <sstream>
#include <sys/time.h>
#include <cstdlib>
#include <cmath>
#include <arm_neon.h>

using namespace std;

const int N = 1024;  // 矩阵大小，可改成 512/2048

// 生成对角占优矩阵（保证可解）
void generate_matrix(float *A, float *b, int n) {
    for (int i = 0; i < n; i++) {
        float sum = 0.0f;
        for (int j = 0; j < n; j++) {
            if (i != j) {
                A[i * n + j] = (rand() % 100) / 100.0f;
                sum += fabs(A[i * n + j]);
            }
        }
        A[i * n + i] = sum + 1.0f;
        b[i] = rand() % 100;
    }
}

// SIMD 高斯消去（ARM NEON 对齐版）
void gauss_simd(float *A, float *b, float *x, int n) {
    // 消去过程
    for (int k = 0; k < n; k++) {
        // 主元归一化（向量化）
        float pivot = A[k * n + k];
        float32x4_t v_pivot = vdupq_n_f32(pivot);
        int j = k + 1;

        for (; j + 4 <= n; j += 4) {
            float32x4_t v_row = vld1q_f32(&A[k * n + j]);
            float32x4_t v_div = vdivq_f32(v_row, v_pivot);
            vst1q_f32(&A[k * n + j], v_div);
        }
        for (; j < n; j++) A[k * n + j] /= pivot;
        A[k * n + k] = 1.0f;
        b[k] /= pivot;

        // 行消去（核心向量化）
        for (int i = k + 1; i < n; i++) {
            float factor = A[i * n + k];
            float32x4_t v_factor = vdupq_n_f32(factor);
            j = k + 1;

            for (; j + 4 <= n; j += 4) {
                float32x4_t v_ai = vld1q_f32(&A[i * n + j]);
                float32x4_t v_ak = vld1q_f32(&A[k * n + j]);
                float32x4_t v_mul = vmulq_f32(v_factor, v_ak);
                float32x4_t v_sub = vsubq_f32(v_ai, v_mul);
                vst1q_f32(&A[i * n + j], v_sub);
            }
            for (; j < n; j++) A[i * n + j] -= factor * A[k * n + j];
            A[i * n + k] = 0.0f;
            b[i] -= factor * b[k];
        }
    }

    // 回代求解
    for (int i = n - 1; i >= 0; i--) {
        x[i] = b[i];
        float32x4_t v_sum = vdupq_n_f32(0.0f);
        int j = i + 1;
        for (; j + 4 <= n; j += 4) {
            float32x4_t v_a = vld1q_f32(&A[i * n + j]);
            float32x4_t v_x = vld1q_f32(&x[j]);
            v_sum = vmlaq_f32(v_sum, v_a, v_x);
        }
        float s[4];
        vst1q_f32(s, v_sum);
        float total = s[0] + s[1] + s[2] + s[3];
        for (; j < n; j++) total += A[i * n + j] * x[j];
        x[i] -= total;
    }
}

int main(int argc, char *argv[])
{
    // 16字节对齐内存（NEON 要求）
    float *A = (float*)aligned_alloc(16, N * N * sizeof(float));
    float *b = (float*)aligned_alloc(16, N * sizeof(float));
    float *x = (float*)aligned_alloc(16, N * sizeof(float));

    generate_matrix(A, b, N);

    // ===== 只计时高斯消元核心部分 =====
    auto Start = std::chrono::high_resolution_clock::now();
    gauss_simd(A, b, x, N);
    auto End = std::chrono::high_resolution_clock::now();

    // 修正单位：输出微秒（us）
    std::chrono::duration<double, std::micro> elapsed = End - Start;
    std::cout << "average latency : " << elapsed.count() << " (us)" << std::endl;

    // 释放内存
    free(A);
    free(b);
    free(x);

    return 0;
}