# Changelog

All notable changes to this project will be documented in this file.

## [1.1.0] - 2024-12-05

### 🔧 Fixed

- **CMap 경로 문제 해결**
  - PDF.js Worker 파일 위치 기준 상대 경로 사용 (`cmaps/`)
  - Worker 내부에서 올바른 CMap 경로 해석
  - 한글/중국어/일본어 폰트 렌더링 완벽 지원
  - 특정 페이지 구간 한글 표시 문제 해결

- **브라우저 캐싱 문제 해결**
  - 개발자 도구 "Disable cache" 옵션 권장
  - 강제 새로고침 가이드 추가

### ✨ Added

- **파일 업로드 기능**
  - Drag & Drop 파일 업로드
  - IndexedDB를 통한 대용량 파일 저장 (localStorage 대체)
  - 파일명 표시 및 삭제 기능
  - 업로드 진행 상태 표시

- **IndexedDB 통합**
  - `localStorage` 대신 IndexedDB 사용 (QuotaExceededError 해결)
  - 대용량 PDF 파일 지원 (10MB+)
  - 파일 업로드/삭제/조회 기능

### 🎨 UI/UX Improvements

- **데모 페이지 통합**
  - `demo-enterprise.html`에 모든 기능 통합
  - 파일 업로드 UI 추가
  - 설정 옵션 실시간 미리보기

### 📝 Documentation

- **문서 현행화**
  - JSP 구현 가이드 업데이트
  - CMap 설정 가이드 추가
  - 브라우저 캐싱 문제 해결 가이드

---

## [1.0.0] - 2024-12-05

### 🎉 Initial Release - Enterprise PDF Viewer

#### ✨ Added

- **8 Controllable Options**
  - Thumbnail panel (220px, high-resolution)
  - Page navigation buttons (First/Prev/Next/Last)
  - Zoom controls (In/Out/Fit-width/Fit-page)
  - Rotate buttons (Left/Right 90°)
  - Title display toggle
  - Print button
  - Download button
  - Auto fit-to-width on open

- **Two Opening Methods**
  - Modal popup (with animation, no popup blocker)
  - New window (traditional method)

- **Instant Page Navigation**
  - Click thumbnail → instant jump (no scroll animation)
  - Navigation buttons → instant jump
  - Thumbnail panel auto-sync → instant scroll

- **High Performance**
  - Lazy loading (current page ± 2)
  - Intersection Observer for efficient scroll detection
  - Web Worker for PDF parsing
  - Canvas optimization (alpha: false, willReadFrequently: false)
  - Supports 500+ pages large PDFs

- **Security Features**
  - Right-click prevention
  - Text selection prevention
  - Drag & drop prevention
  - Keyboard shortcut blocking (Ctrl+C, Ctrl+S)
  - Download control

- **CMap Support**
  - Perfect rendering for Korean, Chinese, Japanese fonts
  - Special character support

- **Offline Support**
  - No CDN dependency
  - Fully independent operation
  - Perfect for closed network environments

- **Legacy System Support**
  - JSP 2.0+ (Java 1.6+)
  - Tomcat 7.0+
  - Compatible with various enterprise frameworks

#### 🎨 UI/UX

- Clean, modern interface
- Responsive design
- Dark theme optimized for long reading
- Smooth animations (fade-in, slide-up)
- No status bar (maximized viewing area)
- Auto-adjusted close button (modal vs window)

#### 🔧 Technical

- HTML5 Canvas for rendering
- Vanilla JavaScript (no framework dependency)
- CSS Grid & Flexbox layout
- PDF.js v3.11.174
- UTF-8 encoding support
- Session-based authentication (JSP)

---

## Future Plans

### v1.1.0 (Planned)
- [ ] Search functionality
- [ ] Annotations support
- [ ] Bookmark management
- [ ] Multiple PDF comparison view
- [ ] Dark/Light theme toggle
- [ ] Internationalization (i18n)

### v1.2.0 (Planned)
- [ ] Mobile optimization
- [ ] Touch gesture support
- [ ] Full-screen mode
- [ ] PDF form filling
- [ ] Digital signature support

---

## Version History

- **v1.1.0** (2024-12-05): CMap 경로 수정, IndexedDB 통합, 파일 업로드 기능
- **v1.0.0** (2024-12-05): Initial enterprise release with 8 options

