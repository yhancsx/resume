# Resume (Typst)

Typst(`.typ`) 기반 이력서를 관리하고 편집·빌드하기 위한 작업 디렉토리입니다.

## 폴더 구조

```text
.
├── .vscode/            # VS Code Tinymist(Typst) 설정
├── typst/              # Typst 템플릿 및 섹션별 내용 분리
│   ├── template.typ
│   └── sections/
│       ├── summary.typ
│       ├── experience.typ
│       ├── projects.typ
│       ├── skills.typ
│       └── education.typ
├── resume.typ          # Typst 메인 엔트리 파일
└── Makefile            # Typst 빌드 및 환경 체크 명령
```

## 시작하기

### 1. 이력서 파일 편집
`resume.typ`에 직접 작성하거나, `typst/sections/*.typ`의 내용만 수정해 관리할 수 있습니다.

### 2. 컴파일 도구 및 VS Code 확장 설치

```bash
brew install typst
code --install-extension myriad-dreamin.tinymist
```

### 3. 빌드 및 미리보기

```bash
make check         # 설치된 Typst 도구 및 VS Code 확장 확인
make               # resume.typ -> resume.pdf
make watch         # 저장 시마다 실시간 자동 재컴파일
make open          # resume.pdf 열기
make clean         # 생성된 PDF 파일 정리
```

기본 출력 파일명을 덮어쓰거나 다른 파일을 지정할 수도 있습니다:

```bash
make OUT=custom.pdf
make SRC=other.typ
```
