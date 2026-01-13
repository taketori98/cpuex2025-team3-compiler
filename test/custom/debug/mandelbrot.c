#include <stdio.h>

void draw(int x, int y) {
  // ここでは実際の描画は行わず、描画した座標を表示するだけにする
  printf("draw at (%d, %d)\n", x, y);
}

int main() {
  int size = 4;    // 描く領域の一辺の長さ
  int pixel = 128; // 描く領域の一辺のピクセル数
  int i, j, k;
  double x, y, a, b, _a, _b;
  for (i = 0; pixel > i; i++) {        // x（実部）方向のループ
    x = i * size / pixel - size / 2;   // 定数Cの実部
    for (j = 0; pixel > j; j++) {      // y（虚部）方向のループ
      y = j * size / pixel - size / 2; // 定数Cの虚部
      a = 0;                           // くり返し計算に使う複素数zの実部
      b = 0;                           // くり返し計算に使う複素数zの虚部
      for (k = 0; 50 > k; k++) {       // 上限を50回とするくり返し計算
        _a = a * a - b * b + x;        // z^2+Cの計算（実部）
        _b = 2 * a * b + y;            // z^2+Cの計算（虚部）
        a = _a;                        // zの値を更新（実部）
        b = _b;                        // zの値を更新（虚部）
        if (a * a + b * b >
            4) { // もし絶対値が2を（絶対値の2乗が4を）超えていたら
          draw(
              i,
              j); // (i,j)の位置のピクセルを「マンデルブロ集合でない色」で塗りつぶして
          break; // 次の点の計算へ
        }
      }
    }
  }
  return 0;
}