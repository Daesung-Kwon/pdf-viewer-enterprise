#!/bin/bash

# ============================================
# GitHub 오픈소스 배포 스크립트
# ============================================

echo "╔════════════════════════════════════════╗"
echo "║  GitHub 오픈소스 배포 시작            ║"
echo "╚════════════════════════════════════════╝"
echo ""

# 1. Git 초기화
echo "📦 1단계: Git 초기화..."
git init

# 2. 파일 추가
echo "📦 2단계: 파일 추가..."
git add .

# 3. 첫 커밋
echo "📦 3단계: 첫 커밋 생성..."
git commit -m "feat: initial release - enterprise PDF viewer with 8 options

✨ Features:
- 8 controllable options (thumbnail, navigation, zoom, rotate, title, print, download, fit-to-width)
- Two opening methods (modal popup, new window)
- Instant page navigation (no scroll animation)
- JSP support (Java 1.6+)
- Closed network support (no CDN)
- CMap support (Korean, Chinese, Japanese)
- High performance (500+ pages)
- Enterprise security features

🎯 Target:
- Legacy systems (JSP, Java 1.6+)
- Closed network environments
- Korean enterprises and public institutions
- Financial and manufacturing sectors"

echo ""
echo "✅ 로컬 Git 준비 완료!"
echo ""
echo "다음 단계:"
echo "1. GitHub에서 저장소 생성 (https://github.com/new)"
echo "2. 저장소 이름: pdf-viewer-enterprise"
echo "3. 아래 명령 실행:"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/pdf-viewer-enterprise.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""

