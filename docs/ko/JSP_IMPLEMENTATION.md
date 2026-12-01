# JSP 구현 가이드

> PDF VIEWER ENTERPRISE를 JSP 환경에 통합하는 방법

---

## 📋 목차

1. [개요](#개요)
2. [파일 구조](#파일-구조)
3. [기본 구현](#기본-구현)
4. [옵션 설정](#옵션-설정)
5. [예제 코드](#예제-코드)
6. [배포 가이드](#배포-가이드)

---

## 개요

이 문서는 **PDF VIEWER ENTERPRISE**를 JSP 기반 웹 애플리케이션에 통합하는 방법을 설명합니다.

### 지원 환경

- **Java:** 1.6 이상
- **Tomcat:** 7.0 이상
- **JSP:** 2.0 이상

---

## 파일 구조

```
your-webapp/
├── WEB-INF/
│   └── web.xml
├── pdf-viewer/              # PDF 뷰어 리소스
│   ├── src/
│   │   ├── viewer/
│   │   │   └── pdf_viewer_enterprise.html
│   │   ├── jsp/
│   │   │   └── pdf_viewer_enterprise.jsp
│   │   ├── lib/
│   │   │   └── pdfjs/
│   │   │       ├── pdf.min.js
│   │   │       ├── pdf.worker.min.js
│   │   │       └── cmaps/        # 한글/중국어/일본어 지원
│   │   └── css/
│   │       └── viewer.css
│   └── examples/
│       └── jsp/
│           └── demo-*.jsp
└── pdfs/                    # PDF 파일 저장소
    └── sample.pdf
```

---

## 기본 구현

### 1. JSP 페이지 생성

`pdf_viewer_enterprise.jsp` 파일은 이미 완성되어 있습니다:

```
src/jsp/pdf_viewer_enterprise.jsp
```

이 파일은 HTML 버전(`demo-enterprise.html`)의 모든 기능을 포함하고 있습니다.

### 2. 뷰어 호출 방법

#### 방법 1: JavaScript로 새 창 열기

```javascript
function openPdfViewer(pdfPath, pdfName) {
    var url = "/your-webapp/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=true" +
              "&showNavigation=true" +
              "&showZoom=true" +
              "&showRotate=true" +
              "&showTitle=true" +
              "&allowPrint=true" +
              "&allowDownload=false" +
              "&fitToWidth=true";
    
    var features = "width=1400,height=900,left=260,top=90," +
                   "menubar=no,toolbar=no,scrollbars=yes,resizable=yes";
    
    window.open(url, "PDFViewer", features);
}
```

#### 방법 2: 링크로 열기

```html
<a href="javascript:void(0);" 
   onclick="openPdfViewer('/pdfs/sample.pdf', 'sample.pdf')">
    PDF 보기
</a>
```

#### 방법 3: 버튼으로 열기

```html
<button type="button" 
        onclick="openPdfViewer('/pdfs/sample.pdf', 'sample.pdf')"
        class="btn-pdf">
    📄 PDF 열기
</button>
```

---

## 옵션 설정

### 전체 옵션 목록

| 파라미터 | 타입 | 기본값 | 설명 |
|---------|------|--------|------|
| `pdfPath` | String | **필수** | PDF 파일 경로 |
| `pdfName` | String | 파일명 | 표시될 파일명 |
| `showThumbnail` | Boolean | true | 좌측 썸네일 패널 표시 |
| `showNavigation` | Boolean | true | 페이지 네비게이션 버튼 |
| `showZoom` | Boolean | true | 확대/축소 버튼 |
| `showRotate` | Boolean | true | 회전 버튼 |
| `showTitle` | Boolean | true | 헤더에 파일명 표시 |
| `allowPrint` | Boolean | true | 인쇄 버튼 표시 |
| `allowDownload` | Boolean | false | 다운로드 버튼 표시 |
| `fitToWidth` | Boolean | true | 열릴 때 폭맞춤 자동 적용 |

### 옵션 조합 예제

#### 예제 1: 전체 기능 (기본)

```javascript
function openPdfFull(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName);
    
    window.open(url, "PDFViewer", "width=1400,height=900");
}
```

#### 예제 2: 읽기 전용 (다운로드/인쇄 불가)

```javascript
function openPdfReadOnly(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&allowPrint=false" +
              "&allowDownload=false";
    
    window.open(url, "PDFViewer", "width=1200,height=800");
}
```

#### 예제 3: 최소 UI (썸네일/회전 제거)

```javascript
function openPdfMinimal(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=false" +
              "&showRotate=false" +
              "&showTitle=false";
    
    window.open(url, "PDFViewer", "width=1000,height=700");
}
```

#### 예제 4: 약관 보기 전용

```javascript
function openTermsViewer(pdfPath, pdfName) {
    var url = "/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
              "?pdfPath=" + encodeURIComponent(pdfPath) +
              "&pdfName=" + encodeURIComponent(pdfName) +
              "&showThumbnail=false" +
              "&showRotate=false" +
              "&allowPrint=false" +
              "&allowDownload=false";
    
    window.open(url, "PDFViewer", "width=900,height=800");
}
```

---

## 예제 코드

### JSP에서 직접 호출

```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>PDF 뷰어 테스트</title>
    <script>
        function openPdfViewer(pdfPath, pdfName) {
            var url = "/your-webapp/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
                      "?pdfPath=" + encodeURIComponent(pdfPath) +
                      "&pdfName=" + encodeURIComponent(pdfName) +
                      "&showThumbnail=true" +
                      "&allowPrint=true" +
                      "&allowDownload=false";
            
            window.open(url, "PDFViewer", "width=1400,height=900");
        }
    </script>
</head>
<body>
    <h1>PDF 문서 목록</h1>
    
    <button onclick="openPdfViewer('/pdfs/document1.pdf', '문서1.pdf')">
        📄 문서1 보기
    </button>
    
    <button onclick="openPdfViewer('/pdfs/document2.pdf', '문서2.pdf')">
        📄 문서2 보기
    </button>
</body>
</html>
```

### 동적 경로 생성

```jsp
<%
    String contextPath = request.getContextPath();
    String pdfPath = "/pdfs/sample.pdf";
    String pdfName = "샘플문서.pdf";
%>

<script>
    function openPdf() {
        var url = "<%=contextPath%>/pdf-viewer/src/jsp/pdf_viewer_enterprise.jsp" +
                  "?pdfPath=<%=pdfPath%>" +
                  "&pdfName=<%=pdfName%>" +
                  "&allowDownload=false";
        
        window.open(url, "PDFViewer", "width=1400,height=900");
    }
</script>

<button onclick="openPdf()">PDF 열기</button>
```

---

## 배포 가이드

### 1. 파일 복사

프로젝트의 필요한 파일들을 Tomcat webapp 디렉토리로 복사:

```bash
# 전체 pdf-viewer 디렉토리 복사
cp -r pdf-viewer-system/src YOUR_WEBAPP/pdf-viewer/src
cp -r pdf-viewer-system/examples YOUR_WEBAPP/pdf-viewer/examples
```

### 2. PDF 저장 경로 설정

PDF 파일들을 저장할 디렉토리 생성:

```bash
mkdir YOUR_WEBAPP/pdfs
chmod 755 YOUR_WEBAPP/pdfs
```

### 3. Tomcat 배포

```bash
# WAR 파일로 배포 (선택사항)
cd YOUR_WEBAPP
jar cvf your-webapp.war *
cp your-webapp.war $TOMCAT_HOME/webapps/

# 또는 직접 복사
cp -r YOUR_WEBAPP $TOMCAT_HOME/webapps/
```

### 4. Tomcat 재시작

```bash
$TOMCAT_HOME/bin/shutdown.sh
$TOMCAT_HOME/bin/startup.sh
```

### 5. 접속 확인

```
http://localhost:8080/your-webapp/pdf-viewer/examples/jsp/demo-basic.jsp
```

---

## 보안 설정

### 1. PDF 경로 검증

```jsp
<%
    String pdfPath = request.getParameter("pdfPath");
    
    // 경로 검증 (상위 디렉토리 접근 방지)
    if (pdfPath != null && pdfPath.contains("..")) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }
    
    // 허용된 경로만 접근
    if (pdfPath != null && !pdfPath.startsWith("/pdfs/")) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }
%>
```

### 2. 권한 체크

```jsp
<%
    // 로그인 체크
    if (session.getAttribute("user") == null) {
        response.sendRedirect("/login.jsp");
        return;
    }
    
    // 권한 체크
    String userRole = (String) session.getAttribute("userRole");
    if (!"ADMIN".equals(userRole) && !"USER".equals(userRole)) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }
%>
```

---

## 문제 해결

### Q1. PDF가 로드되지 않습니다

**확인사항:**
1. PDF 파일 경로가 올바른지 확인
2. 파일 읽기 권한 확인 (`chmod 644 file.pdf`)
3. 브라우저 콘솔에서 에러 확인 (F12)

### Q2. 한글이 깨져 보입니다

**해결방법:**
1. JSP 파일 상단에 charset 설정 확인:
   ```jsp
   <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
   ```
2. CMap 파일 경로 확인: `src/lib/pdfjs/cmaps/`

### Q3. 썸네일이 흐릿합니다

**해결방법:**
- 이미 최적화되어 있습니다 (thumbnailScale: 0.25)
- Retina 디스플레이 지원 포함

### Q4. 대용량 PDF가 느립니다

**해결방법:**
- Lazy Loading 적용됨 (현재 페이지 ± 2 페이지만 로드)
- 500+ 페이지 PDF도 빠르게 처리

---

## 참고 문서

- [README.md](../../README.md) - 프로젝트 개요
- [LEGACY_INTEGRATION.md](../LEGACY_INTEGRATION.md) - 레거시 시스템 통합
- [examples/jsp/](../../examples/jsp/) - JSP 예제 파일들

---

## 추가 지원

문제가 발생하면 다음을 확인하세요:

1. **브라우저 콘솔** (F12 → Console)
2. **Tomcat 로그** (`$TOMCAT_HOME/logs/catalina.out`)
3. **PDF 파일 권한** (`ls -la /path/to/pdf`)

---

**작성일:** 2025-12-05  
**버전:** 1.0  
**라이선스:** MIT



