# 📦 Distribution Files

이 디렉토리는 프로덕션 배포를 위한 빌드 결과물을 포함합니다.

## 📁 파일 목록

### 최신 버전 (v1.1.0)

- `pdf-viewer-enterprise-v3-final.war` - 최신 Enterprise 버전 WAR 파일
  - 모든 기능 포함 (8개 옵션, 모달/새창, 파일 업로드)
  - CMap 지원 (한글/중국어/일본어)
  - IndexedDB 통합
  
- `pdf-viewer-enterprise-complete.tar.gz` - 전체 패키지
  - WAR 파일 + 소스 코드 + 문서
  - 수동 배포용

### 버전 정보

- **v1.1.0** (2024-12-05): CMap 경로 수정, IndexedDB 통합, 파일 업로드 기능
- **v1.0.0** (2024-12-05): 초기 Enterprise 버전 릴리스

## 🚀 배포 방법

### Tomcat 배포

```bash
# 1. WAR 파일 복사
cp dist/pdf-viewer-enterprise-v3-final.war $TOMCAT_HOME/webapps/

# 2. Tomcat 재시작
$TOMCAT_HOME/bin/shutdown.sh
$TOMCAT_HOME/bin/startup.sh

# 3. 접속
# http://localhost:8080/pdf-viewer-enterprise-v3-final/
```

### 수동 배포

전체 패키지를 사용하는 경우:

```bash
# 1. 압축 해제
tar -xzf dist/pdf-viewer-enterprise-complete.tar.gz

# 2. 서버에 배포
# (상세 내용은 docs/ko/JSP_IMPLEMENTATION.md 참조)
```

## 📚 상세 문서

- [JSP 구현 가이드](../docs/ko/JSP_IMPLEMENTATION.md)
- [README (영문)](../README.md)
- [README (한국어)](../README.ko.md)
- [CHANGELOG](../CHANGELOG.md)

## ⚠️ 주의사항

- WAR 파일은 Java 1.6+ 환경에서 실행 가능
- Tomcat 7.0 이상 권장
- 세션 기반 인증 필요
- CMap 파일 포함 (한글/중국어/일본어 지원)
- IndexedDB 지원 브라우저 필요 (파일 업로드 기능)

## 🔄 업데이트 내역

### v1.1.0 (2024-12-05)
- ✅ CMap 경로 문제 해결 (Worker 파일 위치 기준)
- ✅ IndexedDB 통합 (대용량 파일 지원)
- ✅ 파일 업로드 기능 추가
- ✅ 브라우저 캐싱 문제 해결 가이드

### v1.0.0 (2024-12-05)
- ✅ 초기 Enterprise 버전 릴리스
- ✅ 8개 옵션 완전 제어
- ✅ 모달/새창 두 가지 열기 방식

---

**배포 관련 문의는 GitHub Issues에 남겨주세요!**


