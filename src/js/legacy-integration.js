/**
 * 웹스퀘어5 SP4 - PDF 뷰어 연동 브릿지
 * 
 * 이 파일을 웹스퀘어 화면 XML에 포함하여 사용할 수 있습니다.
 * 
 * 사용 예시:
 * <script type="text/javascript" src="/pdf-viewer/js/websquare-bridge.js"></script>
 */

(function(window) {
    'use strict';
    
    /**
     * PDF 뷰어 네임스페이스
     */
    window.PDFViewer = window.PDFViewer || {};
    
    /**
     * 설정
     */
    var config = {
        apiEndpoint: '/pdf-viewer/jsp/generateToken.jsp',
        viewerEndpoint: '/pdf-viewer/jsp/viewer.jsp',
        defaultWidth: 1200,
        defaultHeight: 800,
        tokenExpireTime: 300000  // 5분
    };
    
    /**
     * PDF 뷰어 열기
     * 
     * @param {Object} options - 옵션
     * @param {string} options.pdfPath - 서버 내부 PDF 파일 경로 (필수)
     * @param {string} options.pdfName - 표시할 파일명 (선택, 기본값: 경로에서 추출)
     * @param {number} options.width - 팝업 너비 (선택, 기본값: 1200)
     * @param {number} options.height - 팝업 높이 (선택, 기본값: 800)
     * @param {function} options.onSuccess - 성공 콜백 (선택)
     * @param {function} options.onError - 오류 콜백 (선택)
     */
    window.PDFViewer.open = function(options) {
        if (!options || !options.pdfPath) {
            alert('PDF 파일 경로가 필요합니다.');
            return;
        }
        
        var pdfPath = options.pdfPath;
        var pdfName = options.pdfName || extractFileName(pdfPath);
        var width = options.width || config.defaultWidth;
        var height = options.height || config.defaultHeight;
        var onSuccess = options.onSuccess || function() {};
        var onError = options.onError || function(msg) { alert('오류: ' + msg); };
        
        // 토큰 생성 API 호출
        generateToken(pdfPath, pdfName, function(result) {
            if (result.success) {
                openPopup(result.viewerUrl, width, height);
                onSuccess(result);
            } else {
                onError(result.message);
            }
        }, onError);
    };
    
    /**
     * 웹스퀘어 Ajax 방식으로 PDF 뷰어 열기
     * 
     * @param {string} pdfPath - PDF 파일 경로
     * @param {string} pdfName - 파일명
     * @param {Object} websquareScope - 웹스퀘어 scope (scwin)
     */
    window.PDFViewer.openWithWebSquare = function(pdfPath, pdfName, websquareScope) {
        if (!pdfPath) {
            alert('PDF 파일 경로가 필요합니다.');
            return;
        }
        
        var param = {
            "pdfPath": pdfPath,
            "pdfName": pdfName || extractFileName(pdfPath)
        };
        
        var options = {
            action: config.apiEndpoint,
            mode: "asynchronous",
            method: "post",
            requestData: param,
            callback: function(res) {
                var result = JSON.parse(res);
                
                if (result.success) {
                    openPopup(result.viewerUrl, config.defaultWidth, config.defaultHeight);
                } else {
                    alert("PDF 뷰어를 열 수 없습니다: " + result.message);
                }
            },
            error: function(e) {
                console.error("PDF 토큰 생성 실패:", e);
                alert("PDF 뷰어를 여는 중 오류가 발생했습니다.");
            }
        };
        
        // 웹스퀘어 $p.ajax 사용
        if (window.$p && window.$p.ajax) {
            window.$p.ajax(options);
        } else {
            alert('웹스퀘어 $p.ajax를 찾을 수 없습니다.');
        }
    };
    
    /**
     * 토큰 생성 (내부 함수)
     */
    function generateToken(pdfPath, pdfName, successCallback, errorCallback) {
        var xhr = new XMLHttpRequest();
        xhr.open("POST", config.apiEndpoint, true);
        xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
        
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    try {
                        var result = JSON.parse(xhr.responseText);
                        successCallback(result);
                    } catch (e) {
                        errorCallback('JSON 파싱 오류: ' + e.message);
                    }
                } else {
                    errorCallback('HTTP 오류: ' + xhr.status);
                }
            }
        };
        
        var params = "pdfPath=" + encodeURIComponent(pdfPath) + 
                     "&pdfName=" + encodeURIComponent(pdfName);
        
        xhr.send(params);
    }
    
    /**
     * 팝업 열기 (내부 함수)
     */
    function openPopup(url, width, height) {
        var left = (screen.width - width) / 2;
        var top = (screen.height - height) / 2;
        
        var features = 
            "width=" + width + 
            ",height=" + height +
            ",left=" + left +
            ",top=" + top +
            ",toolbar=no,menubar=no,location=no,status=no,scrollbars=yes,resizable=yes";
        
        var popup = window.open(url, "PDFViewer_" + new Date().getTime(), features);
        
        if (!popup || popup.closed || typeof popup.closed === 'undefined') {
            alert('팝업이 차단되었습니다. 팝업 차단을 해제해주세요.');
            return false;
        }
        
        return true;
    }
    
    /**
     * 파일명 추출 (내부 함수)
     */
    function extractFileName(path) {
        if (!path) return 'document.pdf';
        var parts = path.split('/');
        return parts[parts.length - 1] || 'document.pdf';
    }
    
    /**
     * 설정 변경
     * 
     * @param {Object} newConfig - 새 설정
     */
    window.PDFViewer.configure = function(newConfig) {
        for (var key in newConfig) {
            if (config.hasOwnProperty(key)) {
                config[key] = newConfig[key];
            }
        }
    };
    
    /**
     * 현재 설정 가져오기
     * 
     * @returns {Object} 현재 설정
     */
    window.PDFViewer.getConfig = function() {
        return config;
    };
    
})(window);

/**
 * 사용 예시:
 * 
 * // 1. 기본 사용
 * PDFViewer.open({
 *     pdfPath: '/upload/documents/report.pdf',
 *     pdfName: '보고서.pdf'
 * });
 * 
 * // 2. 옵션 지정
 * PDFViewer.open({
 *     pdfPath: '/upload/documents/report.pdf',
 *     pdfName: '보고서.pdf',
 *     width: 1400,
 *     height: 900,
 *     onSuccess: function(result) {
 *         console.log('성공:', result);
 *     },
 *     onError: function(message) {
 *         alert('오류: ' + message);
 *     }
 * });
 * 
 * // 3. 웹스퀘어 환경에서 사용
 * scwin.openPdf = function() {
 *     PDFViewer.openWithWebSquare(
 *         '/upload/documents/report.pdf',
 *         '보고서.pdf',
 *         scwin
 *     );
 * };
 * 
 * // 4. 설정 변경
 * PDFViewer.configure({
 *     apiEndpoint: '/custom/path/generateToken.jsp',
 *     defaultWidth: 1400
 * });
 */

