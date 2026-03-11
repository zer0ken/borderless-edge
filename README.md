# borderless-edge

[한국어](#한국어) | [English](#english)

---

## 한국어

Windows에서 Edge 브라우저를 테두리 없는 창으로 여는 간단한 CLI 도구입니다.

### 특징

- 🚀 빠르고 가벼움 - 순수 배치 스크립트
- 🎯 간단한 사용법 - `borderless-edge https://google.com`
- 🌐 시스템 전역 사용 - PATH에 등록하여 어디서나 실행
- ⚡ 즉시 실행 - 추가 의존성 없음

### 설치

1. 저장소를 클론하거나 다운로드합니다:
   ```bash
   git clone https://github.com/YOUR_USERNAME/borderless-edge.git
   cd borderless-edge
   ```

2. `install.bat`을 관리자 권한으로 실행합니다:
   - 파일을 우클릭 → "관리자 권한으로 실행"

3. 명령 프롬프트를 재시작합니다

### 사용법

```bash
# 웹사이트 열기
borderless-edge https://google.com

# YouTube 열기
borderless-edge https://youtube.com

# 로컬 파일 열기
borderless-edge file:///C:/Projects/index.html
```

### 문제 해결

#### "명령을 찾을 수 없습니다" 오류

- 명령 프롬프트를 재시작했는지 확인하세요
- PATH에 올바르게 추가되었는지 확인: `echo %PATH%`
- 필요시 `install.bat`을 다시 실행하세요

#### "Edge를 찾을 수 없습니다" 오류

Edge가 표준 경로에 설치되어 있지 않은 경우:
1. `borderless-edge.bat` 파일을 편집기로 엽니다
2. Edge 실행 파일 경로를 실제 설치 경로로 수정합니다
3. 파일을 저장합니다

### 제거

`uninstall.bat`을 관리자 권한으로 실행합니다.

### 라이선스

MIT License - 자세한 내용은 [LICENSE](LICENSE) 파일을 참조하세요.

---

## English

A simple CLI tool to launch Microsoft Edge in borderless window mode on Windows.

### Features

- 🚀 Fast and lightweight - pure batch script
- 🎯 Simple usage - `borderless-edge https://google.com`
- 🌐 System-wide availability - registered in PATH
- ⚡ Instant execution - no additional dependencies

### Installation

1. Clone or download the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/borderless-edge.git
   cd borderless-edge
   ```

2. Run `install.bat` as administrator:
   - Right-click the file → "Run as administrator"

3. Restart your command prompt

### Usage

```bash
# Open a website
borderless-edge https://google.com

# Open YouTube
borderless-edge https://youtube.com

# Open a local file
borderless-edge file:///C:/Projects/index.html
```

### Troubleshooting

#### "Command not found" error

- Make sure you've restarted your command prompt
- Verify PATH contains the directory: `echo %PATH%`
- Re-run `install.bat` if needed

#### "Edge not found" error

If Edge is not installed in a standard location:
1. Open `borderless-edge.bat` in a text editor
2. Modify the Edge executable path to match your installation
3. Save the file

### Uninstallation

Run `uninstall.bat` as administrator.

### License

MIT License - see [LICENSE](LICENSE) file for details.
