#!/bin/bash
# Enterprise HTML을 JSP로 변환하는 스크립트

HTML_FILE="pdf_viewer_enterprise.html"
JSP_FILE="jsp/pdf_viewer_enterprise.jsp"

# JSP 헤더 생성
cat > "$JSP_FILE" << 'EOF'
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // PDF VIEWER ENTERPRISE - JSP 버전
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("userId") == null) {
        out.println("<html><body><h3>로그인이 필요합니다.</h3></body></html>");
        return;
    }
    
    String userId = (String) userSession.getAttribute("userId");
    String pdfPath = request.getParameter("pdfPath");
    String pdfName = request.getParameter("pdfName");
    String allowDownload = request.getParameter("allowDownload");
    String allowPrint = request.getParameter("allowPrint");
    String showThumbnail = request.getParameter("showThumbnail");
    String showRotate = request.getParameter("showRotate");
    
    if (pdfPath == null || pdfPath.trim().isEmpty()) {
        out.println("<html><body><h3>PDF 파일 경로가 필요합니다.</h3></body></html>");
        return;
    }
    
    if (pdfPath.contains("..") || pdfPath.contains("~")) {
        out.println("<html><body><h3>유효하지 않은 경로입니다.</h3></body></html>");
        return;
    }
    
    java.io.File pdfFile = new java.io.File(pdfPath);
    if (!pdfFile.exists() || !pdfFile.canRead()) {
        out.println("<html><body><h3>PDF 파일을 찾을 수 없습니다.</h3></body></html>");
        return;
    }
    
    if (pdfName == null || pdfName.trim().isEmpty()) {
        pdfName = pdfFile.getName();
    }
    
    boolean canDownload = "true".equalsIgnoreCase(allowDownload);
    boolean canPrint = !"false".equalsIgnoreCase(allowPrint);
    boolean enableThumbnail = !"false".equalsIgnoreCase(showThumbnail);
    boolean enableRotate = !"false".equalsIgnoreCase(showRotate);
    
    String contextPath = request.getContextPath();
    String streamUrl = contextPath + "/jsp/viewer_simple.jsp?stream=true&pdfPath=" + 
                       java.net.URLEncoder.encode(pdfPath, "UTF-8");
%>
EOF

# HTML 내용 추가 (<!DOCTYPE html>부터)
tail -n +2 "$HTML_FILE" >> "$JSP_FILE"

echo "JSP 변환 완료: $JSP_FILE"
