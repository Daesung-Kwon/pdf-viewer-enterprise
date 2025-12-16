# 📄 PDF VIEWER ENTERPRISE

> 엔터프라이즈급 웹 기반 PDF 뷰어 - 8개 옵션 완전 제어

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PDF.js](https://img.shields.io/badge/PDF.js-3.11-blue.svg)](https://mozilla.github.io/pdf.js/)
[![Java](https://img.shields.io/badge/Java-1.6%2B-orange.svg)](https://www.oracle.com/java/)

[English](README.md) | [한국어](#korean)

---

## <a name="korean"></a>✨ 주요 기능

- **8개 옵션 완전 제어**: 썸네일, 네비게이션, 확대/축소, 회전, 제목, 인쇄, 다운로드, 폭맞춤
- **두 가지 열기 방식**: 모달 팝업 / 새 창
- **즉시 페이지 이동**: 스크롤 효과 없이 즉시 이동
- **고성능**: 500페이지 이상 대용량 PDF 지원
- **썸네일 패널**: 220px 고해상도 미리보기
- **폐쇄망 지원**: CDN 없이 완전 독립 실행
- **레거시 시스템 지원**: JSP (Java 1.6+) 완벽 지원
- **보안 기능**: 우클릭 방지, 다운로드 제어, 복사 방지
- **CMap 지원**: 한글, 중국어, 일본어 특수 폰트 완벽 렌더링
- **파일 업로드**: 드래그 앤 드롭 PDF 업로드 (IndexedDB 저장, 10MB+ 지원)
- **대용량 파일 지원**: IndexedDB 통합으로 대용량 PDF 파일 처리

---

## 🚀 빠른 시작

### HTML 버전 (테스트)

```bash
# 1. 저장소 클론
git clone https://github.com/YOUR_USERNAME/pdf-viewer-enterprise.git
cd pdf-viewer-enterprise

# 2. 로컬 서버 실행
python3 -m http.server 8000

# 3. 브라우저 접속
open http://localhost:8000/examples/html/demo-enterprise.html

# 기능:
# - 드래그 앤 드롭 PDF 업로드
# - 8개 옵션 완전 제어
# - 모달 팝업 / 새 창 모드
# - IndexedDB 파일 업로드 (10MB+ 지원)
```

### JSP 버전 (프로덕션)

```bash
# Tomcat 배포
cp dist/pdf-viewer-enterprise-v3-final.war $TOMCAT_HOME/webapps/

# 접속
http://localhost:8080/pdf-viewer-enterprise-v3-final/

# 상세 배포 가이드는 dist/README.md 참조
```

---

## 📁 프로젝트 구조

```
pdf-viewer-enterprise/
├── README.md              # 프로젝트 소개 (영문)
├── README.ko.md           # 한국어 README
├── LICENSE                # MIT 라이선스
├── CHANGELOG.md           # 버전 히스토리
├── CONTRIBUTING.md        # 기여 가이드
│
├── src/                   # 소스 코드
│   ├── viewer/            # HTML 뷰어
│   ├── jsp/               # JSP 버전
│   ├── css/               # 스타일시트
│   ├── js/                # JavaScript
│   └── lib/               # PDF.js 라이브러리
│
├── examples/              # 예제 및 데모
│   ├── html/              # HTML 예제
│   └── jsp/               # JSP 예제
│
├── docs/                  # 문서
│   ├── en/                # 영문 문서
│   ├── ko/                # 한글 문서
│   └── images/            # 스크린샷
│
├── dist/                  # 빌드 결과물
│   └── *.war              # Tomcat 배포 파일
│
└── scripts/               # 유틸리티 스크립트
```

---

## 📖 사용 예제

### JavaScript (레거시 시스템 통합)

```javascript
// 완전 기능 뷰어
function openPdf(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=true" +
              "&allowPrint=true" +
              "&allowDownload=false";
    
    window.open(url, "PDFViewer", "width=1400,height=900");
}

// 읽기 전용 최소 UI
function openPdfMinimal(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=false" +
              "&allowPrint=false" +
              "&allowDownload=false";
    
    window.open(url, "PDFViewer", "width=1000,height=800");
}
```

---

## 🔧 옵션 파라미터

| 파라미터 | 타입 | 기본값 | 설명 |
|----------|------|--------|------|
| `pdfPath` | String | required | PDF 파일 경로 |
| `pdfName` | String | filename | 표시할 파일명 |
| `showThumbnail` | Boolean | true | 썸네일 패널 표시 |
| `showNavigation` | Boolean | true | 페이지 네비게이션 버튼 |
| `showZoom` | Boolean | true | 확대/축소 버튼 |
| `showRotate` | Boolean | true | 회전 버튼 |
| `showTitle` | Boolean | true | 헤더 파일명 표시 |
| `allowPrint` | Boolean | true | 인쇄 허용 |
| `allowDownload` | Boolean | false | 다운로드 허용 |
| `fitToWidth` | Boolean | true | 열릴 때 폭맞춤 자동 |

---

## 📚 문서

- **JSP 구현 가이드**: [한국어](docs/ko/JSP_IMPLEMENTATION.md)
- **배포 가이드**: [dist/README.md](dist/README.md)
- **변경 이력**: [CHANGELOG.md](CHANGELOG.md)
- **기여 가이드**: [CONTRIBUTING.md](CONTRIBUTING.md)

---

## 🎯 왜 이 프로젝트인가?

기존 상용 PDF 뷰어 솔루션을 대체할 수 있는 **완전 무료 오픈소스**입니다.

**상용 솔루션 대비 장점:**

| 항목 | 상용 솔루션 | PDF VIEWER ENTERPRISE |
|------|-------------|----------------------|
| **비용** | 💰 유료 (라이선스) | ✅ 무료 (MIT) |
| **커스터마이징** | ⚠️ 제한적 | ✅ 완전 자유 |
| **소스 접근** | ❌ 불가 | ✅ 완전 공개 |
| **폐쇄망 지원** | ⚠️ 별도 계약 | ✅ 기본 지원 |
| **레거시 지원** | ⚠️ 제한적 | ✅ JSP 1.6+ |
| **대용량 PDF** | ✅ 지원 | ✅ 500페이지+ |

---

## 🌟 주요 특징

### 1. 즉시 페이지 이동
- 썸네일 클릭 → 본문 즉시 이동 (`behavior: 'auto'`)
- 페이지 네비게이션 버튼 → 즉시 이동
- 부드러운 스크롤 효과 없이 빠른 반응

### 2. 두 가지 열기 방식
- **모달 팝업**: 현재 페이지 위에 표시, 팝업 차단 없음
- **새 창**: 브라우저 새 창, 다중 PDF 동시 열기 가능

### 3. 고성능 최적화
- Lazy Loading (현재 페이지 ± 2 페이지만 렌더링)
- Intersection Observer (효율적인 스크롤 감지)
- Web Worker (PDF 파싱 백그라운드 처리)
- Canvas 최적화 (`alpha: false`, `willReadFrequently: false`)

### 4. 보안 기능
- 우클릭 방지 (`contextmenu` 이벤트 차단)
- 텍스트 선택 방지 (`user-select: none`)
- 드래그 방지 (`ondragstart` 차단)
- 단축키 차단 (Ctrl+C, Ctrl+S 등)
- 다운로드 옵션 제어

---

## 🔄 브라우저 지원

- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+
- ✅ IE 11 (제한적)

---

## 🛠️ 기술 스택

- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **PDF 렌더링**: PDF.js v3.11 (Mozilla)
- **Backend**: JSP 2.0+ (Java 1.6+)
- **서버**: Tomcat 7.0+

---

## 🤝 기여하기

기여는 언제나 환영합니다! 자세한 내용은 [CONTRIBUTING.md](CONTRIBUTING.md)를 참조하세요.

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 라이선스

이 프로젝트는 MIT 라이선스 하에 배포됩니다. 자세한 내용은 [LICENSE](LICENSE) 파일을 참조하세요.

---

## 🙏 감사의 말

- [PDF.js](https://mozilla.github.io/pdf.js/) - Mozilla의 PDF 렌더링 라이브러리
- [CMap](https://github.com/adobe-type-tools/cmap-resources) - Adobe의 문자 맵

---

## 📧 연락처

- 이슈: [GitHub Issues](https://github.com/YOUR_USERNAME/pdf-viewer-enterprise/issues)
- 이메일: your.email@example.com

---

## ⭐ Star History

이 프로젝트가 도움이 되셨다면 스타를 눌러주세요!

---

**오픈소스 커뮤니티를 위해 ❤️를 담아 만들었습니다**


