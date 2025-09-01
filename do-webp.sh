#!/bin/bash

# 변환 품질 설정 (0~100)
QUALITY=80

# 시작 디렉토리 (현재 디렉토리 기준)
START_DIR="."

# png → webp 변환 함수
convert_png_to_webp() {
  find "$START_DIR" -type f -name "*.png" | while read -r file; do
    # .png → .webp 경로 변경
    webp_file="${file%.png}.webp"

    # 변환 실행
    cwebp -q $QUALITY "$file" -o "$webp_file"

    echo "✅ 변환 완료: $file → $webp_file"
  done
}

# 실행
convert_png_to_webp