// localStorage에서 PDF 파일 로드하는 헬퍼 스크립트
// test_server.html에서 업로드한 PDF를 뷰어에서 사용

(function() {
    // localStorage에서 업로드된 PDF 확인
    const savedPdfData = localStorage.getItem('testPdfData');
    const savedPdfName = localStorage.getItem('testPdfName');
    
    if (savedPdfData && savedPdfName) {
        console.log('✅ localStorage에서 PDF 파일 발견:', savedPdfName);
        
        // CONFIG 객체가 있으면 업데이트
        if (typeof CONFIG !== 'undefined') {
            // Base64를 Uint8Array로 변환
            const base64Data = savedPdfData.split(',')[1];
            const binaryString = atob(base64Data);
            const bytes = new Uint8Array(binaryString.length);
            for (let i = 0; i < binaryString.length; i++) {
                bytes[i] = binaryString.charCodeAt(i);
            }
            
            // CONFIG 업데이트
            CONFIG.pdfUrl = bytes;
            CONFIG.pdfName = savedPdfName;
            
            console.log('✅ CONFIG 업데이트 완료');
        }
        
        // 제목 업데이트
        const titleElement = document.getElementById('pdf-title');
        if (titleElement) {
            titleElement.textContent = savedPdfName;
        }
    } else {
        console.log('ℹ️ localStorage에 업로드된 PDF 없음');
    }
})();


