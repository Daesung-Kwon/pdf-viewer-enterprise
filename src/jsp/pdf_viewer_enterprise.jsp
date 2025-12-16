<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <% //============================================// PDF VIEWER ENTERPRISE - 엔터프라이즈급 뷰어
        //============================================// 1. 세션 인증 체크 HttpSession userSession=request.getSession(false);
        if (userSession==null || userSession.getAttribute("userId")==null) { out.println("<html>

        <body>
            <h3>로그인이 필요합니다.</h3>
        </body>

        </html>");
        return;
        }

        String userId = (String) userSession.getAttribute("userId");

        // 2. 파라미터 받기
        String pdfPath = request.getParameter("pdfPath");
        String pdfName = request.getParameter("pdfName");
        String allowDownload = request.getParameter("allowDownload");
        String allowPrint = request.getParameter("allowPrint");
        String showThumbnail = request.getParameter("showThumbnail");
        String showNavigation = request.getParameter("showNavigation");
        String showZoom = request.getParameter("showZoom");
        String showRotate = request.getParameter("showRotate");
        String showTitle = request.getParameter("showTitle");
        String fitToWidth = request.getParameter("fitToWidth");

        if (pdfPath == null || pdfPath.trim().isEmpty()) {
        out.println("<html>

        <body>
            <h3>PDF 파일 경로가 필요합니다.</h3>
        </body>

        </html>");
        return;
        }

        // 경로 검증
        if (pdfPath.contains("..") || pdfPath.contains("~")) {
        out.println("<html>

        <body>
            <h3>유효하지 않은 경로입니다.</h3>
        </body>

        </html>");
        return;
        }

        // 파일 존재 확인
        java.io.File pdfFile = new java.io.File(pdfPath);
        if (!pdfFile.exists() || !pdfFile.canRead()) {
        out.println("<html>

        <body>
            <h3>PDF 파일을 찾을 수 없습니다.</h3>
        </body>

        </html>");
        return;
        }

        if (pdfName == null || pdfName.trim().isEmpty()) {
        pdfName = pdfFile.getName();
        }

        // 옵션 설정
        boolean canDownload = "true".equalsIgnoreCase(allowDownload);
        boolean canPrint = !"false".equalsIgnoreCase(allowPrint);
        boolean enableThumbnail = !"false".equalsIgnoreCase(showThumbnail);
        boolean enableNavigation = !"false".equalsIgnoreCase(showNavigation);
        boolean enableZoom = !"false".equalsIgnoreCase(showZoom);
        boolean enableRotate = !"false".equalsIgnoreCase(showRotate);
        boolean enableTitle = !"false".equalsIgnoreCase(showTitle);
        boolean autoFitWidth = !"false".equalsIgnoreCase(fitToWidth);

        String contextPath = request.getContextPath();

        // PDF 스트리밍 URL
        String streamUrl = contextPath + "/jsp/viewer_simple.jsp?stream=true&pdfPath=" +
        java.net.URLEncoder.encode(pdfPath, "UTF-8");
        %>
        <% // PDF 스트리밍 모드 체크 (다운로드용) String downloadMode=request.getParameter("download"); if
            ("true".equals(downloadMode)) { response.reset(); response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "attachment; filename=\"" + 
            new String(pdfName.getBytes(" UTF-8"), "ISO-8859-1" ) + "\"");
        
        java.io.FileInputStream fis = null;
        java.io.OutputStream os = null;
        try {
            fis = new java.io.FileInputStream(pdfFile);
            os = response.getOutputStream();
            
            byte[] buffer = new byte[8192];
            int bytesRead;
            
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            os.flush();
        } finally {
            if (fis != null) fis.close();
        }
        
        out.clear();
        out = pageContext.pushBody();
        return;
    }
%>
<!DOCTYPE html>
<html lang=" ko">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <meta http-equiv="X-UA-Compatible" content="IE=edge">
                <title>PDF VIEWER</title>
                <style>
                    * {
                        margin: 0;
                        padding: 0;
                        box-sizing: border-box;
                    }

                    body {
                        font-family: -apple-system, BlinkMacSystemFont, "맑은 고딕", sans-serif;
                        background: #f5f5f5;
                        overflow: hidden;
                        /* 보안: 텍스트 선택 방지 */
                        -webkit-user-select: none;
                        user-select: none;
                        -webkit-touch-callout: none;
                    }

                    /* 로딩 */
                    #loading-overlay {
                        position: fixed;
                        top: 0;
                        left: 0;
                        width: 100%;
                        height: 100%;
                        background: rgba(0, 0, 0, 0.9);
                        display: flex;
                        flex-direction: column;
                        justify-content: center;
                        align-items: center;
                        z-index: 10000;
                        color: white;
                    }

                    .spinner {
                        width: 50px;
                        height: 50px;
                        border: 4px solid #3a3a3c;
                        border-top: 4px solid #2196f3;
                        border-radius: 50%;
                        animation: spin 1s linear infinite;
                    }

                    @keyframes spin {
                        0% {
                            transform: rotate(0deg);
                        }

                        100% {
                            transform: rotate(360deg);
                        }
                    }

                    #loading-text {
                        margin-top: 20px;
                        font-size: 16px;
                    }

                    #loading-progress {
                        margin-top: 10px;
                        font-size: 14px;
                        color: #2196f3;
                    }

                    /* 헤더 */
                    #header {
                        position: fixed;
                        top: 0;
                        left: 0;
                        right: 0;
                        height: 56px;
                        background: #37474f;
                        color: white;
                        display: flex;
                        align-items: center;
                        justify-content: space-between;
                        padding: 0 20px;
                        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
                        z-index: 1000;
                    }

                    #header .title {
                        display: flex;
                        align-items: center;
                        gap: 12px;
                        font-size: 16px;
                        font-weight: 500;
                    }

                    #header .logo {
                        width: 32px;
                        height: 32px;
                        background: #2196f3;
                        border-radius: 4px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        font-weight: bold;
                        font-size: 14px;
                    }

                    .btn-close {
                        background: #f44336;
                        color: white;
                        border: none;
                        padding: 6px 16px;
                        border-radius: 4px;
                        cursor: pointer;
                        font-size: 14px;
                    }

                    .btn-close:hover {
                        background: #d32f2f;
                    }

                    /* 툴바 */
                    #toolbar {
                        position: fixed;
                        top: 56px;
                        left: 0;
                        right: 0;
                        min-height: 50px;
                        background: white;
                        border-bottom: 1px solid #e0e0e0;
                        display: flex;
                        align-items: center;
                        padding: 8px 15px;
                        z-index: 999;
                        gap: 10px;
                        flex-wrap: wrap;
                    }

                    .toolbar-group {
                        display: flex;
                        align-items: center;
                        gap: 5px;
                    }

                    .toolbar-btn {
                        padding: 6px 12px;
                        background: #f5f5f5;
                        border: 1px solid #ddd;
                        border-radius: 4px;
                        cursor: pointer;
                        font-size: 13px;
                        transition: all 0.2s;
                        white-space: nowrap;
                    }

                    .toolbar-btn:hover:not(:disabled) {
                        background: #e0e0e0;
                    }

                    .toolbar-btn:disabled {
                        opacity: 0.4;
                        cursor: not-allowed;
                    }

                    .toolbar-btn svg {
                        vertical-align: middle;
                    }

                    .toolbar-btn.active {
                        background: #2196f3;
                        color: white;
                        border-color: #2196f3;
                    }

                    .page-input {
                        width: 60px;
                        padding: 5px;
                        border: 1px solid #ddd;
                        border-radius: 4px;
                        text-align: center;
                        font-size: 13px;
                    }

                    .separator {
                        width: 1px;
                        height: 30px;
                        background: #ddd;
                        margin: 0 5px;
                    }

                    /* 레이아웃 */
                    #main-layout {
                        position: fixed;
                        top: 106px;
                        left: 0;
                        right: 0;
                        bottom: 0;
                        /* 하단 상태바 완전 제거 - 뷰어 영역 확장 */
                        display: flex;
                    }

                    /* 좌측 썸네일 패널 */
                    #thumbnail-panel {
                        width: 220px;
                        background: #263238;
                        border-right: 1px solid #37474f;
                        overflow-y: auto;
                        padding: 8px;
                        display: flex;
                        flex-direction: column;
                        gap: 10px;
                    }

                    #thumbnail-panel.hidden {
                        display: none;
                    }

                    .thumbnail {
                        border: 2px solid transparent;
                        border-radius: 4px;
                        cursor: pointer;
                        transition: all 0.2s;
                        background: #37474f;
                        padding: 6px;
                        position: relative;
                        width: 100%;
                    }

                    .thumbnail:hover {
                        border-color: #2196f3;
                    }

                    .thumbnail.active {
                        border-color: #2196f3;
                        background: #455a64;
                    }

                    .thumbnail canvas {
                        width: 100%;
                        height: auto;
                        display: block;
                        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
                        object-fit: contain;
                    }

                    .thumbnail-label {
                        text-align: center;
                        color: white;
                        font-size: 11px;
                        margin-top: 5px;
                    }

                    .thumbnail-loading {
                        width: 100%;
                        min-height: 150px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: #78909c;
                        font-size: 11px;
                        background: #37474f;
                        border-radius: 2px;
                    }

                    /* PDF 컨테이너 */
                    #pdf-container {
                        flex: 1;
                        background: #525659;
                        overflow-y: auto;
                        overflow-x: hidden;
                        -webkit-overflow-scrolling: touch;
                    }

                    #pdf-wrapper {
                        display: flex;
                        flex-direction: column;
                        align-items: center;
                        padding: 20px;
                        gap: 10px;
                    }

                    .pdf-page-wrapper {
                        margin-bottom: 10px;
                    }

                    .pdf-page {
                        background: white;
                        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.4);
                        display: block;
                    }

                    .page-placeholder {
                        background: #3a3a3c;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        color: #78909c;
                        font-size: 14px;
                        min-height: 200px;
                    }

                    /* 하단 상태바 - 제거됨 */

                    /* 스크롤바 커스터마이징 */
                    #thumbnail-panel::-webkit-scrollbar,
                    #pdf-container::-webkit-scrollbar {
                        width: 12px;
                    }

                    #thumbnail-panel::-webkit-scrollbar-track,
                    #pdf-container::-webkit-scrollbar-track {
                        background: #1e282d;
                    }

                    #thumbnail-panel::-webkit-scrollbar-thumb,
                    #pdf-container::-webkit-scrollbar-thumb {
                        background: #546e7a;
                        border-radius: 6px;
                    }

                    #thumbnail-panel::-webkit-scrollbar-thumb:hover,
                    #pdf-container::-webkit-scrollbar-thumb:hover {
                        background: #607d8b;
                    }

                    /* 반응형 */
                    @media (max-width: 768px) {
                        #thumbnail-panel {
                            width: 150px;
                        }

                        .toolbar-btn {
                            padding: 5px 8px;
                            font-size: 11px;
                        }
                    }

                    @media print {

                        #header,
                        #toolbar,
                        #status-bar,
                        #thumbnail-panel {
                            display: none !important;
                        }

                        #pdf-container {
                            top: 0;
                            bottom: 0;
                            overflow: visible;
                        }
                    }
                </style>
            </head>

            <body>
                <!-- 로딩 -->
                <div id="loading-overlay">
                    <div class="spinner"></div>
                    <p id="loading-text">PDF 로딩 중...</p>
                    <p id="loading-progress">0%</p>
                </div>

                <!-- 헤더 -->
                <div id="header">
                    <div class="title">
                        <div class="logo">PDF</div>
                        <span id="pdf-title">
                            <%= streamUrl %>
                        </span>
                    </div>
                    <button class="btn-close" onclick="window.close()">✕ 닫기</button>
                </div>

                <!-- 툴바 -->
                <div id="toolbar">
                    <!-- 썸네일 토글 -->
                    <div class="toolbar-group" id="group-thumbnail">
                        <button class="toolbar-btn" id="btn-toggle-thumbnail" title="썸네일 패널">
                            <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                                <rect x="1" y="1" width="6" height="6" rx="1" />
                                <rect x="9" y="1" width="6" height="6" rx="1" />
                                <rect x="1" y="9" width="6" height="6" rx="1" />
                                <rect x="9" y="9" width="6" height="6" rx="1" />
                            </svg>
                        </button>
                    </div>

                    <div class="separator"></div>

                    <!-- 페이지 네비게이션 (옵션) -->
                    <div class="toolbar-group" id="group-navigation">
                        <button class="toolbar-btn" id="btn-first" title="첫 페이지">⏮</button>
                        <button class="toolbar-btn" id="btn-prev" title="이전">◀</button>
                        <input type="number" class="page-input" id="page-input" value="1" min="1">
                        <span>/ <span id="total-pages">0</span></span>
                        <button class="toolbar-btn" id="btn-next" title="다음">▶</button>
                        <button class="toolbar-btn" id="btn-last" title="마지막">⏭</button>
                    </div>

                    <!-- 확대/축소 (옵션) -->
                    <div class="toolbar-group" id="group-zoom">
                        <div class="separator"></div>
                        <button class="toolbar-btn" id="btn-zoom-out" title="축소">−</button>
                        <span id="zoom-level" style="min-width: 50px; text-align: center;">100%</span>
                        <button class="toolbar-btn" id="btn-zoom-in" title="확대">+</button>
                        <button class="toolbar-btn" id="btn-fit-width" title="너비 맞춤">
                            <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                                <rect x="2" y="1" width="12" height="14" fill="none" stroke="currentColor"
                                    stroke-width="2" />
                                <line x1="0" y1="8" x2="2" y2="8" stroke="currentColor" stroke-width="2" />
                                <line x1="14" y1="8" x2="16" y2="8" stroke="currentColor" stroke-width="2" />
                            </svg>
                        </button>
                        <button class="toolbar-btn" id="btn-fit-page" title="페이지 맞춤">
                            <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                                <rect x="2" y="2" width="12" height="12" fill="none" stroke="currentColor"
                                    stroke-width="2" />
                                <line x1="0" y1="0" x2="2" y2="2" stroke="currentColor" stroke-width="2" />
                                <line x1="14" y1="0" x2="16" y2="2" stroke="currentColor" stroke-width="2" />
                                <line x1="0" y1="14" x2="2" y2="16" stroke="currentColor" stroke-width="2" />
                                <line x1="14" y1="14" x2="16" y2="16" stroke="currentColor" stroke-width="2" />
                            </svg>
                        </button>
                    </div>

                    <!-- 회전 (옵션) -->
                    <div class="toolbar-group" id="group-rotate">
                        <div class="separator"></div>
                        <button class="toolbar-btn" id="btn-rotate-left" title="왼쪽 회전">↺</button>
                        <button class="toolbar-btn" id="btn-rotate-right" title="오른쪽 회전">↻</button>
                    </div>

                    <!-- 기능 버튼 (옵션) -->
                    <div class="toolbar-group" id="group-actions">
                        <div class="separator"></div>
                        <button class="toolbar-btn" id="btn-print" title="인쇄">
                            <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                                <path
                                    d="M5 1a2 2 0 0 0-2 2v2H2a2 2 0 0 0-2 2v3a2 2 0 0 0 2 2h1v1a2 2 0 0 0 2 2h6a2 2 0 0 0 2-2v-1h1a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-1V3a2 2 0 0 0-2-2H5zM4 3a1 1 0 0 1 1-1h6a1 1 0 0 1 1 1v2H4V3zm1 5a2 2 0 0 0-2 2v1H2a1 1 0 0 1-1-1V7a1 1 0 0 1 1-1h12a1 1 0 0 1 1 1v3a1 1 0 0 1-1 1h-1v-1a2 2 0 0 0-2-2H5zm7 2v3a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1v-3a1 1 0 0 1 1-1h6a1 1 0 0 1 1 1z" />
                            </svg>
                        </button>
                        <button class="toolbar-btn" id="btn-download" title="다운로드">
                            <svg width="16" height="16" viewBox="0 0 16 16" fill="currentColor">
                                <path
                                    d="M.5 9.9a.5.5 0 0 1 .5.5v2.5a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1v-2.5a.5.5 0 0 1 1 0v2.5a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2v-2.5a.5.5 0 0 1 .5-.5z" />
                                <path
                                    d="M7.646 11.854a.5.5 0 0 0 .708 0l3-3a.5.5 0 0 0-.708-.708L8.5 10.293V1.5a.5.5 0 0 0-1 0v8.793L5.354 8.146a.5.5 0 1 0-.708.708l3 3z" />
                            </svg>
                        </button>
                    </div>
                </div>

                <!-- 메인 레이아웃 -->
                <div id="main-layout">
                    <!-- 좌측 썸네일 패널 -->
                    <div id="thumbnail-panel">
                        <!-- 썸네일들이 여기에 동적으로 추가됨 -->
                    </div>

                    <!-- PDF 컨테이너 -->
                    <div id="pdf-container">
                        <div id="pdf-wrapper">
                            <!-- PDF 페이지들이 여기에 동적으로 추가됨 -->
                        </div>
                    </div>
                </div>


                <script src="<%= contextPath %>/lib/pdfjs/pdf.min.js"></script>
                <script>
                    // ✅ 절대 URL 계산 (Worker에서도 접근 가능하도록)
                    const libBasePath = window.location.origin + '<%= contextPath %>/lib/pdfjs';

                    console.log('[경로 확인] libBasePath (절대 URL):', libBasePath);
                    console.log('[경로 확인] 예상 CMap 경로:', libBasePath + '/cmaps/Adobe-Korea1-UCS2.bcmap');

                    pdfjsLib.GlobalWorkerOptions.workerSrc = libBasePath + '/pdf.worker.min.js';

                    // ========================================
                    // 설정 (옵션으로 제어 가능)
                    // ========================================

                    // localStorage에서 설정 불러오기
                    const savedConfig = localStorage.getItem('pdfViewerConfig');
                    const userConfig = savedConfig ? JSON.parse(savedConfig) : {};

                    // URL 파라미터 확인 (모달 팝업 여부)
                    const urlParams = new URLSearchParams(window.location.search);
                    const isModal = false;  // JSP는 항상 새 창

                    const CONFIG = {
                        pdfUrl: '<%= streamUrl %>',
                        pdfName: '<%= streamUrl %>',

                        // UI 옵션 (localStorage 설정 우선)
                        showThumbnail: <%= enableThumbnail? "true": "false" %>,
                        showNavigation: <%= enableNavigation? "true": "false" %>,  // 페이지 네비게이션
                        showZoom: <%= enableZoom? "true": "false" %>,  // 확대/축소
                        showRotate: <%= enableRotate? "true": "false" %>,
                        showPrint: <%= canPrint? "true": "false" %>,
                        showDownload: <%= canDownload? "true": "false" %>,
                        showTitle: <%= enableTitle? "true": "false" %>,  // 파일 제목 표시
                        fitToWidth: <%= autoFitWidth? "true": "false" %>,  // 폭맞춤 자동

                        // 성능 옵션
                        initialRenderPages: 3,    // 초기 렌더링 페이지 수
                        lazyLoadDistance: 2,      // 현재 페이지 ± N 페이지 로드
                        thumbnailScale: 0.25      // 썸네일 크기 증가 (점선 표시 개선)
                    };

                    // 설정 적용 로그
                    console.log('PDF Viewer 설정:', CONFIG);

                    // ========================================
                    // 전역 변수
                    // ========================================
                    let pdfDoc = null;
                    let currentPage = 1;
                    let totalPages = 0;
                    let scale = 1.3;
                    let rotation = 0;

                    const renderedPages = new Set();
                    const thumbnailCache = new Map();
                    let observerInitialized = false;

                    // ========================================
                    // 보안: 이벤트 차단
                    // ========================================
                    document.addEventListener('contextmenu', e => e.preventDefault());
                    document.addEventListener('dragstart', e => e.preventDefault());
                    document.addEventListener('copy', e => e.preventDefault());
                    document.addEventListener('cut', e => e.preventDefault());

                    // ========================================
                    // UI 옵션 적용
                    // ========================================
                    window.addEventListener('load', () => {
                        // UI 옵션에 따라 버튼 표시/숨김
                        if (!CONFIG.showThumbnail) {
                            document.getElementById('thumbnail-panel').classList.add('hidden');
                            document.getElementById('group-thumbnail').style.display = 'none';
                        }
                        if (!CONFIG.showNavigation) {
                            document.getElementById('group-navigation').style.display = 'none';
                        }
                        if (!CONFIG.showZoom) {
                            document.getElementById('group-zoom').style.display = 'none';
                        }
                        if (!CONFIG.showRotate) {
                            document.getElementById('group-rotate').style.display = 'none';
                        }
                        if (!CONFIG.showTitle) {
                            document.getElementById('pdf-title').style.display = 'none';
                        }
                        // 모달 팝업일 때는 헤더 닫기 버튼 숨김 (모달 자체에 닫기 버튼 있음)
                        if (isModal) {
                            document.querySelector('.btn-close').style.display = 'none';
                        }
                        if (!CONFIG.showPrint && !CONFIG.showDownload) {
                            document.getElementById('group-actions').style.display = 'none';
                        } else {
                            if (!CONFIG.showPrint) {
                                document.getElementById('btn-print').style.display = 'none';
                            }
                            if (!CONFIG.showDownload) {
                                document.getElementById('btn-download').style.display = 'none';
                            }
                        }
                    });

                    // ========================================
                    // PDF 로드
                    // ========================================
                    async function loadPDF() {
                        try {
                            // ✅ 중요: PDF.js Worker는 Worker 파일 위치를 기준으로 상대 경로를 해석함
                            // Worker 파일이 contextPath/lib/pdfjs/pdf.worker.min.js에 있으므로
                            // Worker 내부에서 "cmaps/"는 contextPath/lib/pdfjs/cmaps/를 가리킴
                            // 따라서 Worker 파일 위치 기준 상대 경로 "cmaps/" 사용
                            const cMapUrl = 'cmaps/';  // Worker 파일 위치 기준 상대 경로

                            console.log('[CMap 설정] Worker 파일 위치 기준 상대 경로 사용:', cMapUrl);
                            console.log('[CMap 설정] Worker 파일:', libBasePath + '/pdf.worker.min.js');
                            console.log('[CMap 설정] 예상 CMap 경로:', libBasePath + '/cmaps/');
                            console.log('[CMap 설정] 테스트 파일 URL:', libBasePath + '/cmaps/Adobe-Korea1-UCS2.bcmap');

                            const loadingTask = pdfjsLib.getDocument({
                                url: CONFIG.pdfUrl,
                                rangeChunkSize: 65536,
                                disableAutoFetch: false,
                                disableStream: false,
                                disableFontFace: false,  // 폰트 렌더링 활성화
                                useSystemFonts: true,    // ✅ 시스템 폰트 사용 (서브셋팅된 폰트 대체)
                                standardFontDataUrl: new URL(libBasePath + '/', window.location.href).href,  // 표준 폰트 경로 (절대 URL)
                                // ✅ CMap 설정 추가 (한글/특수 인코딩 지원)
                                // Worker 파일 위치 기준 상대 경로 사용 (Worker가 자동으로 해석)
                                cMapUrl: cMapUrl,
                                cMapPacked: true,
                                // ✅ 특정 페이지 구간 한글 문제 해결을 위한 추가 옵션
                                verbosity: 1,  // 경고 레벨 로그 (폰트 문제 디버깅)
                                stopAtErrors: false  // 에러 발생 시에도 계속 렌더링
                            });

                            loadingTask.onProgress = progress => {
                                if (progress.total > 0) {
                                    const percent = Math.round((progress.loaded / progress.total) * 100);
                                    document.getElementById('loading-progress').textContent =
                                        `${percent}% (${(progress.loaded / 1024 / 1024).toFixed(1)}MB / ${(progress.total / 1024 / 1024).toFixed(1)}MB)`;
                                }
                            };

                            pdfDoc = await loadingTask.promise;
                            totalPages = pdfDoc.numPages;

                            console.log('PDF 로드 완료:', totalPages, '페이지');

                            document.getElementById('total-pages').textContent = totalPages;
                            document.getElementById('page-input').max = totalPages;

                            // 페이지 플레이스홀더 생성
                            await createPagePlaceholders();

                            // 썸네일 생성
                            if (CONFIG.showThumbnail) {
                                await createThumbnails();
                            }

                            // Intersection Observer 설정
                            setupIntersectionObserver();

                            // 초기 페이지 렌더링
                            for (let i = 1; i <= CONFIG.initialRenderPages; i++) {
                                await renderPage(i);
                            }

                            document.getElementById('loading-overlay').style.display = 'none';

                            // 폭맞춤 자동 적용
                            if (CONFIG.fitToWidth) {
                                setTimeout(() => {
                                    fitToWidth();
                                    console.log('폭맞춤 자동 적용 완료');
                                }, 100);
                            }

                        } catch (error) {
                            console.error('PDF 로드 실패:', error);
                            document.getElementById('loading-text').textContent = 'PDF 로드 실패';
                            document.getElementById('loading-progress').textContent = error.message;
                        }
                    }

                    // ========================================
                    // 페이지 플레이스홀더 생성
                    // ========================================
                    async function createPagePlaceholders() {
                        const wrapper = document.getElementById('pdf-wrapper');
                        wrapper.innerHTML = '';

                        // 첫 페이지로 크기 계산
                        const firstPage = await pdfDoc.getPage(1);
                        const viewport = firstPage.getViewport({ scale: scale });

                        for (let i = 1; i <= totalPages; i++) {
                            const pageWrapper = document.createElement('div');
                            pageWrapper.className = 'pdf-page-wrapper';
                            pageWrapper.id = `wrapper-${i}`;
                            pageWrapper.setAttribute('data-page', i);

                            const placeholder = document.createElement('div');
                            placeholder.className = 'page-placeholder';
                            placeholder.style.width = viewport.width + 'px';
                            placeholder.style.height = viewport.height + 'px';
                            placeholder.textContent = `페이지 ${i}`;

                            pageWrapper.appendChild(placeholder);
                            wrapper.appendChild(pageWrapper);
                        }
                    }

                    // ========================================
                    // Intersection Observer 설정 (핵심!)
                    // ========================================
                    function setupIntersectionObserver() {
                        const options = {
                            root: document.getElementById('pdf-container'),
                            rootMargin: '500px 0px', // 500px 전에 미리 로드
                            threshold: 0.01
                        };

                        const observer = new IntersectionObserver((entries) => {
                            entries.forEach(entry => {
                                if (entry.isIntersecting) {
                                    const pageNum = parseInt(entry.target.getAttribute('data-page'));
                                    if (!renderedPages.has(pageNum)) {
                                        console.log('Lazy loading 페이지:', pageNum);
                                        renderPage(pageNum);
                                    }
                                }
                            });
                        }, options);

                        // 모든 페이지 래퍼 감시
                        const wrappers = document.querySelectorAll('.pdf-page-wrapper');
                        wrappers.forEach(wrapper => observer.observe(wrapper));

                        observerInitialized = true;
                    }

                    // ========================================
                    // 페이지 렌더링
                    // ========================================
                    async function renderPage(pageNum) {
                        if (renderedPages.has(pageNum)) return;

                        try {
                            const page = await pdfDoc.getPage(pageNum);
                            const viewport = page.getViewport({ scale: scale, rotation: rotation });

                            // ✅ 특정 페이지 구간(24-53) 폰트 정보 확인 (디버깅)
                            if (pageNum >= 24 && pageNum <= 53) {
                                try {
                                    const opList = await page.getOperatorList();
                                    console.log(`[페이지 ${pageNum}] 폰트 정보 확인 중...`);

                                    // 폰트 리소스 확인
                                    const fontRes = await page.getFont();
                                    if (fontRes) {
                                        console.log(`[페이지 ${pageNum}] 폰트 발견:`, Object.keys(fontRes));
                                    }
                                } catch (e) {
                                    console.warn(`[페이지 ${pageNum}] 폰트 정보 확인 실패:`, e);
                                }
                            }

                            const canvas = document.createElement('canvas');
                            canvas.className = 'pdf-page';
                            canvas.id = `page-${pageNum}`;
                            const context = canvas.getContext('2d');

                            canvas.width = viewport.width;
                            canvas.height = viewport.height;

                            // 고해상도 대응
                            const outputScale = window.devicePixelRatio || 1;
                            if (outputScale > 1) {
                                canvas.width = viewport.width * outputScale;
                                canvas.height = viewport.height * outputScale;
                                canvas.style.width = viewport.width + 'px';
                                canvas.style.height = viewport.height + 'px';

                                await page.render({
                                    canvasContext: context,
                                    viewport: viewport,
                                    transform: [outputScale, 0, 0, outputScale, 0, 0],
                                    intent: 'display',
                                    enableWebGL: false,
                                    renderInteractiveForms: false,
                                    // ✅ 특정 페이지 구간 강제 폰트 대체
                                    annotationMode: 0
                                }).promise;
                            } else {
                                await page.render({
                                    canvasContext: context,
                                    viewport: viewport,
                                    intent: 'display',
                                    enableWebGL: false,
                                    renderInteractiveForms: false,
                                    // ✅ 특정 페이지 구간 강제 폰트 대체
                                    annotationMode: 0
                                }).promise;
                            }

                            console.log(`페이지 ${pageNum} 렌더링 완료 (텍스트 포함)`);

                            // 플레이스홀더를 캔버스로 교체
                            const wrapper = document.getElementById(`wrapper-${pageNum}`);
                            wrapper.innerHTML = '';
                            wrapper.appendChild(canvas);

                            renderedPages.add(pageNum);
                            console.log(`페이지 ${pageNum} 렌더링 완료`);

                        } catch (error) {
                            console.error(`페이지 ${pageNum} 렌더링 실패:`, error);
                        }
                    }

                    // ========================================
                    // 썸네일 생성 (Intersection Observer로 최적화)
                    // ========================================
                    let thumbnailObserver = null;

                    async function createThumbnails() {
                        const panel = document.getElementById('thumbnail-panel');
                        panel.innerHTML = '';

                        // 모든 썸네일 플레이스홀더 생성
                        for (let i = 1; i <= totalPages; i++) {
                            const thumbDiv = document.createElement('div');
                            thumbDiv.className = 'thumbnail';
                            thumbDiv.id = `thumb-${i}`;
                            thumbDiv.setAttribute('data-page', i);
                            thumbDiv.onclick = () => goToPage(i);

                            const loading = document.createElement('div');
                            loading.className = 'thumbnail-loading';
                            loading.textContent = `${i}`;

                            thumbDiv.appendChild(loading);
                            panel.appendChild(thumbDiv);
                        }

                        // Intersection Observer 설정 (썸네일용)
                        setupThumbnailObserver();

                        // 현재 페이지 주변만 즉시 렌더링 (성능 최적화)
                        const startPage = Math.max(1, currentPage - 2);
                        const endPage = Math.min(totalPages, currentPage + 2);

                        for (let i = startPage; i <= endPage; i++) {
                            renderThumbnail(i);
                        }
                    }

                    // 썸네일 Intersection Observer 설정
                    function setupThumbnailObserver() {
                        const options = {
                            root: document.getElementById('thumbnail-panel'),
                            rootMargin: '200px 0px', // 200px 전에 미리 로드
                            threshold: 0.01
                        };

                        thumbnailObserver = new IntersectionObserver((entries) => {
                            entries.forEach(entry => {
                                if (entry.isIntersecting) {
                                    const pageNum = parseInt(entry.target.getAttribute('data-page'));
                                    if (!thumbnailCache.has(pageNum)) {
                                        console.log('Lazy loading 썸네일:', pageNum);
                                        renderThumbnail(pageNum);
                                    }
                                }
                            });
                        }, options);

                        // 모든 썸네일 감시
                        const thumbnails = document.querySelectorAll('.thumbnail');
                        thumbnails.forEach(thumb => thumbnailObserver.observe(thumb));
                    }

                    // 썸네일 렌더링 (최적화 - 점선 표시 개선)
                    async function renderThumbnail(pageNum) {
                        if (thumbnailCache.has(pageNum)) return;

                        try {
                            const page = await pdfDoc.getPage(pageNum);

                            // 패널 너비에 맞춰 스케일 자동 조정
                            const panel = document.getElementById('thumbnail-panel');
                            const panelWidth = panel.clientWidth - 20; // padding 제외
                            const pageViewport = page.getViewport({ scale: 1 });
                            const autoScale = panelWidth / pageViewport.width;

                            // CONFIG 스케일과 자동 스케일 중 큰 값 사용
                            const finalScale = Math.max(CONFIG.thumbnailScale, autoScale);
                            const viewport = page.getViewport({ scale: finalScale });

                            const canvas = document.createElement('canvas');
                            const context = canvas.getContext('2d', {
                                alpha: false,
                                willReadFrequently: false,
                                desynchronized: true
                            });

                            // 고해상도 렌더링 (점선 선명도 개선)
                            const outputScale = window.devicePixelRatio || 2;
                            canvas.width = viewport.width * outputScale;
                            canvas.height = viewport.height * outputScale;
                            canvas.style.width = '100%';
                            canvas.style.height = 'auto';

                            // 스케일 변환 적용
                            const transform = outputScale !== 1
                                ? [outputScale, 0, 0, outputScale, 0, 0]
                                : null;

                            // 썸네일 렌더링 (고품질, 점선 포함)
                            await page.render({
                                canvasContext: context,
                                viewport: viewport,
                                transform: transform,
                                intent: 'display',
                                renderInteractiveForms: false,
                                enableWebGL: false,
                                annotationMode: 0  // 주석 비활성화
                            }).promise;

                            const label = document.createElement('div');
                            label.className = 'thumbnail-label';
                            label.textContent = pageNum;

                            const thumbDiv = document.getElementById(`thumb-${pageNum}`);
                            if (thumbDiv) {
                                thumbDiv.innerHTML = '';
                                thumbDiv.appendChild(canvas);
                                thumbDiv.appendChild(label);

                                thumbnailCache.set(pageNum, true); // 캔버스 대신 boolean으로 메모리 절약
                            }

                        } catch (error) {
                            console.error(`썸네일 ${pageNum} 생성 실패:`, error);
                        }
                    }

                    // ========================================
                    // 페이지 이동
                    // ========================================
                    function goToPage(pageNum, smoothScroll = false) {
                        if (pageNum < 1 || pageNum > totalPages) return;

                        currentPage = pageNum;
                        document.getElementById('page-input').value = pageNum;
                        // 페이지 표시 (하단 상태바 제거로 인해 주석 처리)
                        // document.getElementById('page-indicator').textContent = `페이지 ${pageNum} / ${totalPages}`;

                        // 스크롤 (네비게이션 버튼/입력: 즉시 이동, 자동 스크롤: smooth)
                        const wrapper = document.getElementById(`wrapper-${pageNum}`);
                        if (wrapper) {
                            wrapper.scrollIntoView({ behavior: smoothScroll ? 'smooth' : 'auto', block: 'start' });
                        }

                        // 썸네일 동기화 (즉시)
                        updateThumbnailSync(pageNum);

                        // 썸네일 활성화 및 스크롤 동기화
                        updateThumbnailScroll(pageNum);

                        updateButtons();
                    }

                    // 썸네일 동기화 함수 (즉시 이동)
                    function updateThumbnailSync(pageNum) {
                        // 현재 활성화된 썸네일 제거
                        document.querySelectorAll('.thumbnail.active').forEach(t => t.classList.remove('active'));

                        // 새 페이지 활성화
                        const thumb = document.getElementById(`thumb-${pageNum}`);
                        if (thumb) {
                            thumb.classList.add('active');

                            // 썸네일 패널도 즉시 스크롤 (smooth 없이)
                            const panel = document.getElementById('thumbnail-panel');
                            const thumbTop = thumb.offsetTop;
                            const thumbHeight = thumb.offsetHeight;
                            const panelHeight = panel.clientHeight;
                            const scrollTop = thumbTop - (panelHeight / 2) + (thumbHeight / 2);

                            panel.scrollTo({ top: scrollTop, behavior: 'auto' });
                        }
                    }

                    // 버튼 상태 업데이트
                    function updateButtons() {
                        document.getElementById('btn-first').disabled = (currentPage === 1);
                        document.getElementById('btn-prev').disabled = (currentPage === 1);
                        document.getElementById('btn-next').disabled = (currentPage === totalPages);
                        document.getElementById('btn-last').disabled = (currentPage === totalPages);
                    }

                    // ========================================
                    // 스크롤 이벤트 (현재 페이지 감지 + 썸네일 동기화) - 개선 버전
                    // ========================================
                    let scrollTimeout;
                    let lastDetectedPage = 0;

                    document.getElementById('pdf-container').addEventListener('scroll', () => {
                        // 디바운스 없이 즉시 페이지 감지 (더 반응적)
                        detectCurrentPageImmediate();

                        // 썸네일 스크롤은 약간의 디바운스 적용 (부드러운 애니메이션)
                        clearTimeout(scrollTimeout);
                        scrollTimeout = setTimeout(() => {
                            if (currentPage !== lastDetectedPage) {
                                updateThumbnailScroll(currentPage);
                                lastDetectedPage = currentPage;
                            }
                        }, 50); // 100ms → 50ms로 단축
                    });

                    // 즉시 페이지 감지 함수
                    function detectCurrentPageImmediate() {
                        const container = document.getElementById('pdf-container');
                        const containerRect = container.getBoundingClientRect();
                        const scrollTop = container.scrollTop;

                        // 화면 중앙 기준으로 페이지 감지
                        const centerY = containerRect.top + (containerRect.height / 2);

                        const wrappers = document.querySelectorAll('.pdf-page-wrapper');
                        let detectedPage = currentPage;

                        for (let i = 0; i < wrappers.length; i++) {
                            const wrapper = wrappers[i];
                            const rect = wrapper.getBoundingClientRect();

                            // 페이지가 화면 중앙을 지나고 있으면 현재 페이지로 간주
                            if (rect.top <= centerY && rect.bottom >= centerY) {
                                detectedPage = parseInt(wrapper.getAttribute('data-page'));
                                break;
                            }
                        }

                        // 페이지가 변경되었을 때만 업데이트
                        if (detectedPage !== currentPage) {
                            currentPage = detectedPage;
                            document.getElementById('page-input').value = currentPage;
                            updateButtons();

                            // 썸네일 즉시 활성화 (스크롤은 디바운스)
                            document.querySelectorAll('.thumbnail.active').forEach(t => t.classList.remove('active'));
                            const thumb = document.getElementById(`thumb-${currentPage}`);
                            if (thumb) {
                                thumb.classList.add('active');
                            }
                        }
                    }

                    // 썸네일 패널 스크롤 동기화 (즉시 반응)
                    function updateThumbnailScroll(pageNum) {
                        // 현재 페이지 썸네일 활성화 (이미 detectCurrentPageImmediate에서 처리됨)
                        const thumb = document.getElementById(`thumb-${pageNum}`);
                        if (!thumb) return;

                        // 썸네일 패널이 보이는 경우에만 스크롤
                        const panel = document.getElementById('thumbnail-panel');
                        if (panel.classList.contains('hidden')) return;

                        // 썸네일을 패널 중앙으로 스크롤
                        const thumbOffset = thumb.offsetTop;
                        const thumbHeight = thumb.offsetHeight;
                        const panelHeight = panel.clientHeight;

                        // 중앙 정렬을 위한 스크롤 위치 계산
                        const scrollTarget = thumbOffset - (panelHeight / 2) + (thumbHeight / 2);

                        // 부드러운 스크롤
                        panel.scrollTo({
                            top: scrollTarget,
                            behavior: 'smooth'
                        });

                        // 현재 페이지 주변 썸네일 미리 렌더링
                        const startPage = Math.max(1, pageNum - 5);
                        const endPage = Math.min(totalPages, pageNum + 5);

                        for (let i = startPage; i <= endPage; i++) {
                            if (!thumbnailCache.has(i)) {
                                renderThumbnail(i);
                            }
                        }
                    }

                    // ========================================
                    // 확대/축소
                    // ========================================
                    function zoom(delta) {
                        scale += delta;
                        if (scale < 0.5) scale = 0.5;
                        if (scale > 3.0) scale = 3.0;

                        document.getElementById('zoom-level').textContent = Math.round(scale * 100) + '%';
                        rerenderAll();
                    }

                    function fitToWidth() {
                        const container = document.getElementById('pdf-container');
                        const containerWidth = container.clientWidth - 40;

                        pdfDoc.getPage(1).then(page => {
                            scale = containerWidth / page.getViewport({ scale: 1 }).width;
                            document.getElementById('zoom-level').textContent = Math.round(scale * 100) + '%';
                            rerenderAll();
                        });
                    }

                    function fitToPage() {
                        const container = document.getElementById('pdf-container');
                        const containerWidth = container.clientWidth - 40;
                        const containerHeight = container.clientHeight - 40;

                        pdfDoc.getPage(1).then(page => {
                            const viewport = page.getViewport({ scale: 1 });
                            const scaleX = containerWidth / viewport.width;
                            const scaleY = containerHeight / viewport.height;
                            scale = Math.min(scaleX, scaleY);
                            document.getElementById('zoom-level').textContent = Math.round(scale * 100) + '%';
                            rerenderAll();
                        });
                    }

                    // ========================================
                    // 회전
                    // ========================================
                    function rotate(angle) {
                        rotation = (rotation + angle) % 360;
                        if (rotation < 0) rotation += 360;
                        rerenderAll();
                    }

                    // ========================================
                    // 전체 재렌더링
                    // ========================================
                    async function rerenderAll() {
                        renderedPages.clear();
                        await createPagePlaceholders();
                        setupIntersectionObserver();

                        for (let i = 1; i <= CONFIG.initialRenderPages; i++) {
                            await renderPage(i);
                        }

                        goToPage(currentPage);
                    }

                    // ========================================
                    // 기능 버튼
                    // ========================================
                    function toggleThumbnail() {
                        const panel = document.getElementById('thumbnail-panel');
                        const btn = document.getElementById('btn-toggle-thumbnail');

                        panel.classList.toggle('hidden');
                        btn.classList.toggle('active');

                        // 패널이 열릴 때 현재 페이지로 스크롤
                        if (!panel.classList.contains('hidden')) {
                            setTimeout(() => {
                                updateThumbnailScroll(currentPage);
                            }, 100);
                        }
                    }

                    function printPDF() {
                        window.print();
                    }

                    function downloadPDF() {
                        const link = document.createElement('a');
                        link.href = CONFIG.pdfUrl;
                        link.download = CONFIG.pdfName;
                        document.body.appendChild(link);
                        link.click();
                        document.body.removeChild(link);
                    }

                    // ========================================
                    // 이벤트 리스너
                    // ========================================
                    document.getElementById('btn-toggle-thumbnail').addEventListener('click', toggleThumbnail);
                    document.getElementById('btn-first').addEventListener('click', () => goToPage(1));
                    document.getElementById('btn-prev').addEventListener('click', () => goToPage(currentPage - 1));
                    document.getElementById('btn-next').addEventListener('click', () => goToPage(currentPage + 1));
                    document.getElementById('btn-last').addEventListener('click', () => goToPage(totalPages));

                    document.getElementById('page-input').addEventListener('change', e => {
                        const pageNum = parseInt(e.target.value);
                        if (pageNum >= 1 && pageNum <= totalPages) {
                            goToPage(pageNum);
                        } else {
                            e.target.value = currentPage;
                        }
                    });

                    document.getElementById('btn-zoom-in').addEventListener('click', () => zoom(0.25));
                    document.getElementById('btn-zoom-out').addEventListener('click', () => zoom(-0.25));
                    document.getElementById('btn-fit-width').addEventListener('click', fitToWidth);
                    document.getElementById('btn-fit-page').addEventListener('click', fitToPage);

                    if (CONFIG.showRotate) {
                        document.getElementById('btn-rotate-left').addEventListener('click', () => rotate(-90));
                        document.getElementById('btn-rotate-right').addEventListener('click', () => rotate(90));
                    }

                    if (CONFIG.showPrint) {
                        document.getElementById('btn-print').addEventListener('click', printPDF);
                    }

                    if (CONFIG.showDownload) {
                        document.getElementById('btn-download').addEventListener('click', downloadPDF);
                    }

                    // 키보드 단축키
                    document.addEventListener('keydown', e => {
                        if (e.target.tagName === 'INPUT') return;

                        if (e.key === 'ArrowLeft') goToPage(currentPage - 1);
                        else if (e.key === 'ArrowRight') goToPage(currentPage + 1);
                        else if (e.key === 'Home') goToPage(1);
                        else if (e.key === 'End') goToPage(totalPages);
                        else if (e.key === '+' || e.key === '=') zoom(0.25);
                        else if (e.key === '-') zoom(-0.25);
                        else if (e.ctrlKey && e.key === 'p') {
                            e.preventDefault();
                            if (CONFIG.showPrint) printPDF();
                        }
                    });

                    // ========================================
                    // 초기화
                    // ========================================
                    window.onload = loadPDF;
                    window.onbeforeunload = () => {
                        if (pdfDoc) pdfDoc.destroy();
                        if (thumbnailObserver) thumbnailObserver.disconnect();
                        thumbnailCache.clear();
                        renderedPages.clear();
                    };
                </script>
            </body>

            </html>