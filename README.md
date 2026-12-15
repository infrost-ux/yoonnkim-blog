# 윤앤김 (Yoon & Kim)

`https://yoonnkim.com` — GitHub Pages로 호스팅하는 정적 블로그입니다.

> **발행 브랜치: `gh-pages`**
> GitHub Pages가 이 저장소의 `gh-pages` 브랜치를 발행 소스로 쓰도록 설정되어 있습니다.
> 글을 고친 뒤에는 `main`과 `gh-pages` 양쪽에 올려야 사이트에 반영됩니다.
> 터미널에서는 `./publish.sh "글 제목"` 한 줄이면 됩니다.

## 구성

| 파일 | 설명 |
|---|---|
| `index.html` | 첫 화면. 히어로 + 글 목록 |
| `photos.html` | 사진 게시판 |
| `videos.html` | 영상 게시판 |
| `game.html` | 원주율 유리다리 — 0~9 유리판 중 원주율의 다음 숫자를 밟는 미니게임 |
| `economy.html` | 시중통화(M2) 경제 시뮬레이션 — 농부 3·어부 2·의사 1, 생산·소모·잉여가치와 M2·물가 |
| `write.html` | 글·사진·영상 쓰기/수정 화면 (PIN 잠금) |
| `posts/hello.html` | 첫 글 「윤앤김 블로그를 시작하며」 |
| `posts/` | 글은 여기에 `.html` 파일로 하나씩 추가합니다 |
| `assets/style.css` | 전체 디자인(모바일 우선, 다크 모드 자동) |
| `CNAME` | `yoonnkim.com` — 커스텀 도메인 연결용. 지우지 마세요 |
| `404.html` | 없는 주소로 들어왔을 때 보여지는 화면 |
| `publish.sh` | main → gh-pages 동기화 후 푸시 |

## 새 글 추가하는 법

1. `posts/hello.html`을 복사해 `posts/글주소.html`로 이름을 바꿉니다 (영문·숫자·하이픈 권장, 예: `posts/2026-12-first-snow.html`).
2. `<title>`, `og:title`, `og:url`, `canonical`, `.article-title`, `.article-meta time`, `.prose` 안의 내용을 새 글로 바꿉니다.
3. `index.html`의 `<ul class="post-list">` 맨 위에 새 `<li class="post-item">` 항목을 복사해 추가합니다 (날짜·제목·요약·링크).
4. `index.html`의 "전체 N편" 숫자를 고칩니다.
5. `./publish.sh "새 글 제목"` 로 올리면 1~2분 안에 사이트에 반영됩니다.

## 배포

GitHub Pages · Source: `main` 브랜치 `/` (root) · 커스텀 도메인 `yoonnkim.com`
