---
title: "0. 나만의 취업 준비 에이전트 만들기(Project BRIX)"
categories: [프로젝트, BRIX]
tags: []
pin: true
math: true
mermaid: true
---

안녕하세요! 이번 프로젝트에서는 취업 준비 에이전트 BRIX 를 기획해보려고 합니다.

---

## 1. What is BRIX?

BRIX 의 각 알파벳은 **Business**(기업), **Role**(직무), **Industry**(산업), **Experience**(경험) 을 의미합니다.

즉, 채용 공고를 기반으로 기업/직무/산업 분석을 수행한 뒤, 이를 사용자의 경험과 매핑해 취업 준비를 돕는 에이전트입니다.

---

## 2.  구현 방법

처음 해보는 프로젝트이기에 여러 능력자 분들의 도움을 받아 진행해 보기로 했습니다.

아래의 깃 리포 및 출처들을 기반으로 클로드의 도움과 함께 병행합니다.

### 가. [spec-kit](https://github.com/github/spec-kit): BRIX 웹앱 설계 구체화

spec-kit 은 코드를 바로 짜지 않고 무엇을 왜 만드는지부터 문서로 정하게 해 주는 도구입니다.

명령을 하나씩 실행하고 만들어진 문서를 읽어 본 뒤 다음 단계로 넘어갑니다.

1. `/speckit-constitution`: 프로젝트 원칙 정하기 (처음 한 번)
2. `/speckit-specify`: 만들 기능 설명하기 (무엇을, 왜)
3. `/speckit-clarify`: 설명에서 모호한 부분 되묻기 (선택)
4. `/speckit-plan`: 어떤 기술로 만들지 정하기
5. `/speckit-tasks`: 계획을 할 일 목록으로 쪼개기
6. `/speckit-analyze`: 설명, 계획, 할 일이 서로 맞는지 검사하기 (선택)
7. `/speckit-implement`: 할 일 목록대로 코드 만들기
8. `/speckit-converge`: 빠진 일을 찾아 목록에 더하기

BRIX 에서는 웹앱 전체를 한 번에 맡기지 않고 기능을 하나씩 나눠 진행합니다.

### 나. [skillspector](https://github.com/NVIDIA/SkillSpector): 스킬 설치 전 위험성 파악

스킬(skill)은 Claude 에게 주는 작업 설명서입니다. 남이 만든 스킬에는 정보 유출이나 악성 지시가 섞여 있을 수 있어서 설치하기 전에 검사합니다.

skillspector 는 스킬을 실행하지 않고 내용만 검사해 0~100점으로 알려 줍니다. 점수가 높을수록 위험합니다.

| 점수 | 판정 | 대응 |
|---|---|---|
| 0~20 | SAFE | 설치 가능. `HIGH` 항목이 있으면 내용 확인 |
| 21~50 | CAUTION | 지적된 항목을 확인하고 결정 |
| 51 이상 | DO NOT INSTALL | 설치하지 않음 |

점수가 낮아도 `CRITICAL` 이 하나라도 있으면 설치하지 않습니다. 한국어로 쓰인 위험한 지시는 놓칠 수 있다는 점도 주의해야 합니다.

### 다. [archify](https://github.com/tt-a1i/archify): 웹앱 전체 구조도 작성

archify 는 말로 설명한 내용을 구조도로 그려 HTML 파일로 만들어 줍니다. 따로 외울 명령 없이 "archify로 그려줘"라고 부탁하면 됩니다.

그림 종류를 함께 말해 주면 더 정확합니다. 자주 쓸 만한 종류는 네 가지입니다.

- **architecture**: 화면, 서버, 저장소의 연결
- **workflow**: 일이 진행되는 순서
- **dataflow**: 데이터가 들어와서 나가는 길
- **erd**: 데이터베이스 표 사이의 관계

이 글의 3번 작업 지도는 workflow, 4번 구조도는 architecture 로 그렸습니다.

### 라. [diagram-design](https://github.com/cathrynlavery/diagram-design): 프레임워크 시각화

diagram-design 은 문서나 발표에 넣을 도식을 HTML 로 만들어 줍니다. archify 로는 웹앱의 구조를 그리고, diagram-design 으로는 3C 나 SWOT 같은 여러 분석 프레임워크 내용을 그립니다.

| 분석 내용 | 그림 종류 |
|---|---|
| 3C 분석 | venn (겹치는 원) |
| SWOT, STP 포지셔닝 | quadrant (사분면) |
| 밸류체인 | process (단계 흐름) |
| GAP 분석 | radar (여러 항목 비교) |
| 취업 전·입사 후 로드맵 | timeline 또는 gantt |

### 마. [humanizer](https://github.com/blader/humanizer): 영어 문체 교정

humanizer 는 AI 가 쓴 티가 나는 영어 문장을 자연스럽게 고쳐 줍니다. BRIX 에서는 영문 자소서와 영문 소개 글에만 사용합니다.

원문에 없던 내용이 추가될 수 있으므로, 자소서를 고칠 때는 제공한 사실만 쓰라는 조건을 붙입니다.

```text
Humanize this. Use only the facts I supplied.
(영문 자소서 붙여넣기)
```

### 바. [im-not-ai](https://github.com/epoko77-ai/im-not-ai): 한국어 문체 교정

im-not-ai 는 번역투나 상투적인 표현처럼 한국어 글에서 나는 AI 티를 고쳐 줍니다. 사실, 수치, 고유명사는 그대로 두는 것이 원칙입니다.

- `/humanize-scan`: 고칠 필요가 있는지 가볍게 확인
- `/humanize`: 글 전체 교정
- `/humanize-redo`: 마음에 안 드는 부분만 다시 교정

자소서는 초안 작성, 진단, 수정을 마친 뒤 마지막에 교정합니다. 문체를 고치면 글자 수가 달라지므로 제출 전에 다시 세어야 합니다.

### 사. [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill): 디자인 설계

ui-ux-pro-max 는 서비스 성격에 맞는 화면 스타일, 색, 글꼴을 추천하고 그 기준으로 화면을 만들게 해 줍니다.

추천받은 디자인 기준은 파일로 저장할 수 있습니다. 처음에 한 번 만들어 두면 화면마다 색과 글꼴이 달라지는 일을 막을 수 있습니다.

### 아. [crawl4ai](https://github.com/unclecode/crawl4ai): 비정형 데이터 수집(크롤링)

crawl4ai 는 웹페이지를 읽어 마크다운 글로 바꿔 줍니다. BRIX 에서는 채용공고와 기업 소개 페이지를 모을 때 사용합니다.

이 때 자동 수집을 약관으로 금지하는 사이트도 있으므로 이용약관과 `robots.txt` 를 먼저 확인해야 합니다. 

로그인이 필요한 페이지는 직접 복사하는 편이 안전합니다.

### 자. [취업 X-Ray 시리즈](https://x.com/AlexZio00/status/2093879005195952320): 취업 준비 핵심 파이프라인 설계

채용공고 분석부터 경험 추출, 자소서 작성, 면접 방어까지 이어지는 BRIX의 핵심 워크플로우는 로그 Logue(@AlexZio00)님의 취업 X-Ray 4부작 아티클에서 영감을 받아 설계했습니다.

- 01. 채용공고 X-Ray: 공고 문장을 해체해 실제 요구 역량과 증거 도출
- 02. 경험 인터뷰: 심화 STAR 기법으로 막연한 경험을 구체적 데이터로 변환
- 03. 자소서 Forge: 추출된 경험 증거를 기반으로 논리적 초안 구조화
- 04. 자소서 X-Ray & 면접 방어맵: 약점 진단 및 압박 꼬리질문 대비

원문 프롬프트 텍스트를 그대로 복제하지 않고, 위 4단계의 사고 구조와 흐름의 일부를 차용해 BRIX의 웹앱 환경과 데이터 구조에 맞는 프롬프트로 직접 재설계하여 적용합니다.

---

## 3. BRIX 전체 작업 지도

BRIX 에서 할 일을 순서대로 이은 지도입니다. 작업을 시작하기 전의 계획이라 모든 항목이 '예정' 상태입니다.

<iframe src="/assets/html/brix/brix-roadmap-initial.html?embed=1&amp;theme=light" title="BRIX 전체 작업 지도" loading="lazy" style="width: 100%; aspect-ratio: 720 / 645; border: 1px solid #d0d7de; border-radius: 8px;"></iframe>

[작업 지도 크게 보기](/assets/html/brix/brix-roadmap-initial.html){: target="_blank" }

초록색 화살표가 핵심 흐름입니다. 채용공고에서 요구 역량을 뽑아 내 경험과 연결하고 그 결과로 지원전략과 자소서를 준비합니다.

작업은 다섯 영역으로 나눴습니다.

1. **채용공고**: 주소, 사진, 텍스트로 받은 공고를 글자로 정리하고 직무와 요구 역량을 분석합니다.
2. **분석과 전략**: 기업·산업 분석과 요구 역량을 내 경험에 매핑해 지원전략을 세우고 자소서와 면접을 준비합니다.
3. **내 경험**: 직접 입력하거나 엑셀로 가져온 경험을 한곳에 모읍니다.
4. **경험 자동 작성**: 동의한 파일만 읽어 경험 초안을 만들고 확인한 뒤 저장합니다.
5. **대시보드와 사이트**: 모든 화면을 하나로 합치고 로그인과 비공개 저장을 갖춘 다음 웹사이트로 공개합니다.

---

## 4. BRIX 웹앱 전체 구조도

작업 지도가 할 일의 순서라면, 구조도는 화면과 기능, 저장된 자료가 어떻게 연결되는지를 보여줍니다. 이 그림도 작업을 시작하기 전의 계획입니다.

<iframe src="/assets/html/brix/brix-webapp-initial.html?embed=1&amp;theme=light" title="BRIX 웹앱 전체 구조도" loading="lazy" style="width: 100%; aspect-ratio: 720 / 552; border: 1px solid #d0d7de; border-radius: 8px;"></iframe>

[구조도 크게 보기](/assets/html/brix/brix-webapp-initial.html){: target="_blank" }

- **가운데 초록색 흐름**: 채용공고를 수집하고 분석한 뒤, 경험과 연결해 자소서와 면접을 준비합니다. 결과는 통합 대시보드에 모입니다.
- **아래쪽 주황색 영역**: 내 PC 에서 동작할 부분입니다. 경험 모음 화면, 경험 저장소, 분류와 태그의 기준 문서가 들어갑니다.
- **빨간색 점선**: 개인정보를 확인하는 길입니다. 내 경험과 자소서는 동의를 거쳐야 AI 모델로 전달되고 대시보드는 로그인한 본인만 볼 수 있습니다.


---

## 5. 다음 글 예고

다음 글에서는 BRIX 의 첫 기능인 **경험 모음**을 다룹니다. 자소서와 면접에 쓸 소재를 한곳에 모으는 기능입니다.

경험을 C-STAR-T 항목에 맞춰 등록·수정·삭제하고 경험마다 태그를 붙일 수 있게 만들 계획입니다. 

비어 있는 항목은 `[입력 필요]` 로 표시하고 작성하는 중에도 내용이 저장되게 합니다.
