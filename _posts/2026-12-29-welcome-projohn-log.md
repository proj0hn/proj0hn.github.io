---
title: "Projohn's Log 시작하기: Chirpy 장점과 마크다운 기능 총정리"
date: 2026-12-29 15:00:00 +0900
categories: [Projects, Setup]
tags: [github-pages, chirpy, markdown, guide]
pin: true
math: true
mermaid: true
---

안녕하세요! **Projohn's Log**의 첫 번째 기록입니다. 이 글은 `GitHub` 웹에서 직접 포스트를 작성하는 방법과, `Chirpy` 테마에서 사용할 수 있는 마크다운·컴포넌트 기능을 한눈에 확인하기 위한 **라이브 가이드**입니다.

---

## 1. 왜 Chirpy 테마를 선택했는가?

* **깔끔한 기본 구조:** 좌측 고정 사이드바, 프로필, 소셜 아이콘, 다크모드, TOC(목차) 기본 탑재
* **검색 & 분류 최적화:** 별도 서버 없이 제목·본문 검색(`Simple-Jekyll-Search`), 카테고리, 태그, 연도별 아카이브 지원
* **기술 문서 친화적:** 코드 하이라이팅, 수식(LaTeX), 다이어그램(Mermaid), 콜아웃 박스(Prompt) 기본 내장
* **멀티기기 동기화:** GitHub 웹/모바일 앱에서 `.md` 파일만 수정·저장하면 자동 배포

---

## 2. GitHub 웹에서 글 작성하는 법 (3단계)

1. 저장소 **`_posts/`** 폴더로 이동합니다.
2. **`Add file` → `Create new file`**을 클릭하고 파일명을 `YYYY-MM-DD-영문-제목.md` 형식으로 입력합니다.
3. 최상단에 `---`로 감싼 머리말(Front Matter)을 작성한 뒤 본문을 쓰고 **`Commit changes`**를 누릅니다.

---

## 3. 마크다운 & Chirpy 전체 기능 쇼케이스

### 3-1. 텍스트 강조 및 인라인 스타일
**굵은 글씨(Bold)**, *기울임(Italic)*, ***굵은 기울임***, ~~취소선~~, `인라인 코드(inline code)`, 그리고 [외부 링크](https://github.com/cotes2020/jekyll-theme-chirpy)를 지원합니다.

### 3-2. 인용문 및 Chirpy 전용 콜아웃 박스 (Prompts)

> 일반 인용문(Blockquote)은 핵심 문장이나 출처를 강조할 때 유용합니다.

> **팁(Tip):** Chirpy에서는 인용문 아래에 `{: .prompt-tip }`을 붙이면 초록색 팁 박스가 됩니다.
{: .prompt-tip }

> **정보(Info):** `{: .prompt-info }`를 사용하면 파란색 정보 안내 박스가 표시됩니다.
{: .prompt-info }

> **주의(Warning):** `{: .prompt-warning }`을 사용하면 노란색 주의 박스가 표시됩니다.
{: .prompt-warning }

> **위험(Danger):** `{: .prompt-danger }`를 사용하면 빨간색 경고 박스가 표시됩니다.
{: .prompt-danger }

### 3-3. 목록 및 체크리스트 (Task List)
- [x] `proj0hn.github.io` 기본 세팅 완료
- [x] 반응형 상단 배너 & 컴팩트 스타일 적용
- [ ] 프로젝트 / 도메인 / 트렌드 글 꾸준히 연재하기

### 3-4. 표 (Table)

| 구분 | 역할 | 예시 경로 |
| :--- | :--- | :--- |
| **Projects** | 진행한 프로젝트 아카이브 | `_posts/projects/` |
| **Domain** | 도메인 지식 정리 | `_posts/domain/` |
| **Trends** | 최신 기술/트렌드 기록 | `_posts/trends/` |

### 3-5. 코드 블록 (문법 강조 + 파일명 + 복사 버튼)

```python
def greet(name: str) -> str:
    return f"Welcome to {name}'s Log!"

print(greet("Projohn"))
```
{: file="hello.py" }

### 3-6. 수식 (MathJax / LaTeX)
머리말에 `math: true`를 켜면 인라인 수식 $E = mc^2$ 와 블록 수식을 모두 렌더링합니다.

$$
\sum_{i=1}^{n} x_i = x_1 + x_2 + \dots + x_n
$$

### 3-7. 다이어그램 (Mermaid)
머리말에 `mermaid: true`를 켜면 코드만으로 순서도를 그릴 수 있습니다.

```mermaid
flowchart LR
  A[GitHub 웹/앱 글쓰기] --> B[Commit]
  B --> C[GitHub Actions 자동 빌드]
  C --> D[proj0hn.github.io 반영]
```

### 3-8. 접기/펼치기 (HTML `<details>` 태그)
<details>
<summary>클릭해서 숨겨진 내용 보기</summary>
<p>긴 로그, 부가 설명, 정답 코드 등을 깔끔하게 접어둘 수 있습니다.</p>
</details>
