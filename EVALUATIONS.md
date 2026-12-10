# 도입 검토 기록

외부 skill·plugin·도구 후보를 검토하고 내린 결정. 다시 조사하지 않도록 판단 근거와 재검토 조건을 함께 남긴다.

- **수요 없음**: 지금 쓸 일이 없음. 재검토 조건이 생기면 다시 본다.
- **보류**: 쓸모는 있으나 비용·위험·성숙도 때문에 미룸.

## 2026-12-10

외부 "GitHub 주간 트렌딩"(12/9 06:00 KST 기준, 1–11위·15위) 목록 검토. README·GitHub API 메타데이터·릴리스 기준, `awesome-design-md`·`last30days-skill`은 shallow clone, 일부는 설정 파일·문서까지 확인. 설치·실행은 안 함. 판단 기준 환경: Windows 호스트 Ryzen 5 5500GT(내장 Radeon, NVIDIA 없음)·RAM 15GB, WSL Ubuntu 24.04(glibc 2.39, RAM 7GB).

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md) | 보류 (UI 작업 때 참고) | 사이트별 디자인 토큰·규칙을 정리한 `DESIGN.md` 모음(★~138k). 설치할 것 없이 파일 하나를 프로젝트에 복사해 씀. 저장소는 MIT이지만 2026-12-03 추가된 50개(`dd50aa8`, #482)는 front matter에 `license: "getdesign.md License"` 줄이 있음(확인: 정확히 50개). 이 라이선스는 개인·사내·상업·고객 프로젝트 사용과 수정은 허용하지만 재판매·재배포, 공개 저장소에 다시 게시, ML 학습, `analyzedBy`·`source`·`license` 줄 삭제(공유본), 브랜드를 혼동될 만큼 흉내 낸 제품은 금지. §3(공개 저장소 재게시 금지)와 §4(공개 저장소 커밋 시 줄 유지)가 서로 어긋나 공개 저장소엔 아예 넣지 않는 쪽이 안전. README 링크는 전부 getdesign.md(유료 Pro 유도)로 감 | 웹 UI 작업 시작 시. 그 프로젝트에만 복사하고 먼저 `license:` 줄 확인. getdesign.md 라이선스 파일은 공개 저장소(이 저장소 포함)에 커밋하지 않음. 특정 브랜드 모방 금지 |
| [anthropics/formal-math](https://github.com/anthropics/formal-math) | 수요 없음 | Anthropic이 공개한 Lean 4 형식화 모음(Apache-2.0). 프로젝트 6개(ζ 영점, 3SUM/APSP, ETH 반박, VP≠VNP, 격자, 불변 부분공간 문제). 도구가 아니라 연구 결과물. 증명 자체는 Lean이 기계 검증하지만, `Challenge.lean` 명제가 논문 주장과 일치하는지는 전문가 검토 영역이라 "결과는 Anthropic 측 주장"으로 봄. 폴더마다 Lean·Mathlib 버전이 달라 빌드 시 툴체인·Mathlib cache 수 GB씩 | Lean·형식 검증 작업이 생길 때. 폴더별 `lake exe cache get` → `lake build` |
| [p-e-w/heretic](https://github.com/p-e-w/heretic) | 수요 없음 (업무 사용 비권장) | open-weight 모델의 거부(안전 정렬)를 학습 없이 제거하는 도구(AGPL-3.0). 2026-11-28 저자가 저장소 보관(#601 "Farewell"), 후임 지정 없음 — 보안 수정·유지보수 없음. GPU 필요한데 이 PC엔 NVIDIA 없음 | 없음 |
| [jesdga95/basalt](https://github.com/jesdga95/basalt) | 해당 없음 | 로컬 LLM 추론 엔진(MIT, 2026-10 생성). NVIDIA Blackwell(sm_120/121, RTX 50·DGX Spark) + CUDA 13 전용. 이 PC는 AMD 내장 GPU | Blackwell GPU 장비가 생길 때. 릴리스 archive를 버전 고정해서 받음 |
| [stablyai/orca](https://github.com/stablyai/orca) | 수요 없음 (유지) | 2026-10-21 검토 후 모바일·원격 실행 추가, 릴리스 하루 여러 개(v1.4.302). README가 익명 사용 통계 수집을 명시(opt-out 방법은 붙여넣은 목록 기준: Settings → Privacy 또는 `ORCA_TELEMETRY_DISABLED=1`, 문서 미확인). 판단 그대로 | 2026-10-21 항목과 같음. 시험 시 통계부터 끔 |
| [andrewyng/openworker](https://github.com/andrewyng/openworker) | 수요 없음 | 업무용 agent 데스크톱 앱(open beta) + TS harness SDK `@openworkerai/harness-sdk`(MIT, npm 0.1.0-beta.6, 2026-11 첫 배포). Windows 빌드는 코드 서명 안 됨(SmartScreen 경고). 모델은 자기 API key 또는 Ollama — Anthropic key는 구독과 별도 과금. Claude Code·Claude 앱·예약 작업과 기능 겹침 | 자체 agent 앱을 만들 때 Claude Agent SDK와 비교. SDK는 정식 버전 후 |
| [magnitudedev/magnitude](https://github.com/magnitudedev/magnitude) | 수요 없음 | MoE 모델을 GPU·RAM·SSD에 나눠 올리는 로컬 추론 엔진(Apache-2.0). AMD·CPU도 지원해 이 PC에서 돌긴 하지만 RAM 15GB·내장 GPU로는 느리고 Claude 대체 품질 아님. 2026-12-06~09에 0.3.19→0.3.24 여섯 번 릴리스, 0.3.21·0.3.22는 앱 내 업데이트 실패(README 공지). 설치는 magnitude.dev 리다이렉트 또는 `curl \| sh` | 오프라인·로컬 모델 수요가 생길 때. GitHub Releases에서 특정 버전 고정해 받음 |
| [bitcoin/bitcoin](https://github.com/bitcoin/bitcoin) | 해당 없음 | 노드 운영 안 함. 참고로 32.1(10-28), 31.3·30.5(11-20) 릴리스 존재 확인 | 노드를 운영하게 되면 그 버전 이상인지 확인 |
| [jundot/omlx](https://github.com/jundot/omlx) | 해당 없음 | Apple Silicon·macOS 15+ 전용 MLX 추론 서버(Apache-2.0) | Mac 장비가 생길 때 |
| [mvanhorn/last30days-skill](https://github.com/mvanhorn/last30days-skill) | 보류 (유지, 트렌드 조사 1순위 후보) | 2026-11-19 검토(v4.3.2) 후 v4.9.0(12-02)까지 소스 추가: Techmeme, DripStack(opt-in), News RSS(Google News·Bing News RSS). News RSS는 first-run setup이 `npx -y @mvanhorn/printing-press-library@0.1.27`로 `news-rss-pp-cli`를 깔면 항상 켜져 검색어가 Google·Bing으로 나감. `EXCLUDE_SOURCES=news_rss`로 끌 수 있음(코드 확인). SKILL.md 31KB로 context 부담 그대로 | 2026-11-19 항목과 같음. 도입 시 `.env`에 `EXCLUDE_SOURCES=news_rss` 등 외부로 나가는 소스부터 정리 |
| [kunkundi/crossdesk](https://github.com/kunkundi/crossdesk) | 수요 없음 | 원격 데스크톱(GPL-3.0) + agent가 원격 PC를 조작하는 MCP(Codex·DSH만). 기본값이 위험: ID 모드는 외부 신호 서버(crossdesk.cn) 사용, 기본 "ID and direct IP"에서 모든 로컬 인터페이스에 포트를 열고 6자 비밀번호만 요구, trusted-device 제한 기본 OFF. Settings → General → Network의 **IP direct only**가 ID 신호를 끄지만 업데이트 확인 등은 계속 외부로 나감(가이드: "not a network firewall"). README에 제3자 Claude API 중계 서비스 광고 있음 — 무관, 쓰지 않음 | 원격 데스크톱이 필요할 때 기존 RDP·VPN 조합과 비교. 쓸 경우 IP direct only + trusted devices ON + VPN 안에서만 |
| [Infisical/infisical](https://github.com/Infisical/infisical) | 보류 | secret 관리 플랫폼(MIT, 단 `ee/` 디렉터리는 상용 라이선스). Agent Vault는 agent 요청을 proxy가 받아 실제 자격 증명을 붙여 보내 agent가 secret을 볼 수 없게 함(Claude Code 가이드 있음). 셀프호스팅은 `docker compose`(WSL docker 있음). 사용 통계는 `TELEMETRY_ENABLED` 기본값 `true`(PostHog)이고 `.env.example`엔 없어 직접 추가해야 함(코드 확인). Agent Vault 요금 미확인. 1인 로컬 개발엔 과함 | agent가 실제 API key를 써서 무인 실행하거나 팀과 secret을 공유해야 할 때. `.env`에 `TELEMETRY_ENABLED=false` 추가 후 시험, 요금은 infisical.com/pricing 확인 |

12–14위는 목록에 없어 검토하지 않았다.

## 2026-11-25

v2.1.0 (`9796bee`) shallow clone 후 README·INSTALL·SECURITY.md·plugin manifest·installer·`engine/` 기준 검토. 설치·실행은 안 함.

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [elementalsouls/Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) | 수요 없음 | bug bounty·외부 red-team용 skill 84개 + slash command 15개 + `cbh` CLI·자율 `/hunt` engine(코드 MIT, 문서 CC-BY 4.0, ★~21k, 2026-05 생성). 승인된 대상 전용을 명시하고, scope는 engine 코드에서 default-deny로 강제. 내 작업은 자기 서비스 개발이지 타 자산 점검이 아님. 단점: (1) skill description 합계 ~50KB(~12k token)가 매 세션 skill 목록에 올라가고, SKILL.md 평균 ~20KB(최대 94KB). (2) "Skills auto-load by topic"이라 `hunt-cors`·`hunt-csrf`·`hunt-file-upload` 등이 웹 개발 중 CORS·CSRF·업로드 질문에도 발동해 공격 관점 지침이 섞임. (3) `install.sh`는 `~/.claude/skills`·`commands`에 복사하고 `.bashrc`/`.zshrc`에 `source` 줄 추가(`--no-shell`로 끔). plugin 설치 시엔 HackerOne MCP(python3)가 함께 등록됨. (4) `engine/agent.py`가 `claude -p --permission-mode bypassPermissions`로 무인 실행, 모델 `claude-sonnet-4-6` 하드코딩. (5) 하루 단위 잦은 변경. 자기 코드 감사는 `cloudflare/security-audit-skill`(2026-10-26 보류)·내장 `security-review`가 더 맞음 | 승인된 bug bounty·pentest 참여, 또는 자기 서비스 외부 공격면 점검이 필요할 때. 전체 설치 대신 그 작업 디렉터리 `.claude/skills/`에 필요한 `hunt-*` 몇 개만 복사. 전역 설치나 `/autopilot`·`cbh` engine은 쓰지 않음 |

## 2026-11-20

`modern-web-guidance-src` main(`949129f`) shallow clone + npm 메타데이터 기준 검토. 설치·실행은 안 함.

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [GoogleChrome/modern-web-guidance-src](https://github.com/GoogleChrome/modern-web-guidance-src) (배포본 [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance)) | 보류 (웹 작업 1순위 후보) | 최신 HTML·CSS·브라우저 API 지침을 agent에 넣는 skill + CLI(코드 Apache-2.0, guide CC-BY 4.0). Chrome·Edge·Firefox·MDN 팀 공동 관리, npm 1.0.0이 2026-11-10 정식 출시(현재 1.0.1). guide 252개(평균 ~7.5KB), 기능마다 Baseline 지원 정보·fallback 포함. 검색은 로컬 embedding+BM25라 API key 없음. hook 없음, plugin은 SKILL.md 1개(~205 token)만 상주. 자체 eval에서 Claude Code(opus-5-5) 통과율 57%→88%(+31pp) — 다만 Google이 만든 과제·grader 기준 자체 측정. `dodaccare_web`·`dodaccare_admin` 등 웹 프로젝트가 있어 수요 있음. 단점: (1) description이 "MANDATORY: Execute FIRST for all HTML/CSS and clientside JS tasks"라 웹 작업마다 자동 발동, 답변 끝에 `### Modern Web Guidance` 공개 섹션 강제. (2) 매 호출 `npx -y modern-web-guidance@latest` — 버전 고정 없이 최신 npm 패키지(16.7MB, 의존성 0, 관리자 Google 측 4명)를 실행. 1.0 전엔 하루 2 release. (3) telemetry 기본 켜짐: agent가 만든 검색어·guide ID·agent 이름·OS·버전을 별도 watchdog 프로세스가 Google Clearcut으로 전송(원문 prompt는 안 보냄). `DISABLE_TELEMETRY=1`로 끄며, 같은 변수로 Claude Code 자체 telemetry도 꺼짐. (4) `claude-plugins-official` marketplace 판은 v0.0.194에서 업데이트 중단 — `googlechrome` marketplace로 설치해야 함 | 웹 프론트엔드 작업을 다시 할 때. 먼저 설치 없이 `DISABLE_TELEMETRY=1 npx modern-web-guidance@latest search "<질문>"` → `retrieve <id>`로 품질 확인. 쓸 만하면 `/plugin marketplace add GoogleChrome/modern-web-guidance` → `/plugin install modern-web-guidance@googlechrome`, 웹 프로젝트에서만 enable. `DISABLE_TELEMETRY=1`은 `~/.claude/settings.json` `env`에 넣고, permission은 `npx -y modern-web-guidance@latest *`만 허용(`npx *` 금지). Origin Trial·volatile 기능은 기본 차단 유지(`.mwgrc` 안 만듦) |

## 2026-11-19

v4.3.2 (`a854f3b`) shallow clone 후 README·SECURITY.md·SKILL.md·setup-wizard 기준 검토, 설치·실행은 안 함.

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [mvanhorn/last30days-skill](https://github.com/mvanhorn/last30days-skill) | 보류 (트렌드 조사 1순위 후보) | 최근 30일 Reddit·X·YouTube·HN·Polymarket·GitHub·웹을 모아 engagement 기준으로 랭킹·요약하는 `/last30days` skill(MIT, ★~70k, 2026-01 생성). hook 없음, telemetry 없음, Python 3.12+ stdlib만(현재 WSL 3.12.3·node 22 충족). Reddit·HN·Polymarket·GitHub는 key 없이 동작 — `deep-research`·WebSearch에 없는 커뮤니티 반응 신호가 차별점. 단점: (1) 일반 조사 1회에 SKILL.md+runtime+research-runbook+synthesis 필독 ≈143KB(~35k token)로 context 큼. (2) first-run setup이 `npx -y @mvanhorn/printing-press-library`(저자 소유 외부 npm)로 CLI 4종을 `~/.local/bin`에 설치하고, 동의 시 브라우저 x.com cookie를 매 run 읽음(WSL은 Windows Firefox fallback). X는 비공식 client(bird)라 계정 제재 위험, Reddit 로그인 세션 옵션은 setup 문서도 약관 위반 가능 명시. (3) jobs lane은 기본값으로 robots.txt 무시(`LAST30DAYS_JOBS_RESPECT_ROBOTS=1`로 끔). (4) Gemini·OpenAI·xAI·OpenRouter key가 어느 config 층에든 있으면 수집물을 그 provider로 보내 rerank. (5) 매 run `~/Documents/Last30Days`·`~/.config/last30days/`·`~/.local/share/last30days/`에 저장, purge 명령 없음. (6) 하루 3 release 수준 변경 빈도 + marketplace 자동 업데이트라 instruction이 수시로 바뀜 | 제품·기술 트렌드나 "사람들이 X를 어떻게 보나" 조사가 반복될 때. `/plugin marketplace add mvanhorn/last30days-skill` → `/plugin install last30days` 후 marketplace 자동 업데이트 끔. 첫 run에서 "Skip for now" 선택(cookie·CLI 설치 없음, Reddit·HN·Polymarket·GitHub·웹만), 필요 시 `.env`에 `LAST30DAYS_JOBS_RESPECT_ROBOTS=1`, 저장 원치 않으면 `LAST30DAYS_MEMORY_DIR=`(빈 값). 실행 전 `scripts/last30days.py --preflight`로 읽기·쓰기 계획 확인. 제거는 `/plugin uninstall` + 위 3개 디렉터리 수동 삭제 |

## 2026-10-27

README·GitHub API 메타데이터 기준, 설치·실행은 안 함.

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [trailhq/Trail-Code](https://github.com/trailhq/Trail-Code) | 보류 | tree-sitter 코드 graph("graft map") + 대화에서 뽑은 learning을 `.trail/`에 커밋해 공유(MIT, npm, 2026-07 생성). `trail init`이 user 전역 `~/.claude/settings.json`에 hook 5종(SessionStart·UserPromptSubmit·PreToolUse·PostToolUse·Stop)과 statusline, `~/.claude/helpers/`에 shim을 씀 — 모든 프로젝트 매 prompt에 context 주입. init 때 Claude Code transcript를 Sonnet으로 읽고(내 사용량 차감) `gh` 로그인 시 최근 PR 50개 리뷰도 읽음. telemetry 기본 ON. 벤치마크(비용 −32%, SWE-bench 33/50 vs 27/50)는 저자 자체 측정. graphify·codebase-memory-mcp와 기능 겹침 | 대형 코드베이스에서 탐색 비용이 실제 병목일 때. 그 저장소에서만 `DO_NOT_TRACK=1`로 시험, 전역 hook은 `trail uninstall --dry-run`류로 쓰는 파일 먼저 확인. 제거 `trail uninstall -y` |
| [DeusData/codebase-memory-mcp](https://github.com/DeusData/codebase-memory-mcp) | 보류 (코드 graph 1순위 후보) | 단일 C 바이너리 코드 knowledge graph MCP(MIT, tool 17개, grammar 162개, 로컬 embedding). telemetry 없음, release마다 SHA-256 `checksums.txt`. 단 권장 설치가 `curl \| bash`이고, 기본 `install`이 감지한 모든 agent에 설정·skill·profile·hook을 씀. 계정당 공유 daemon 상시 기동, `auto_watch` 기본 true로 git 프로젝트 자동 재색인. CBM Lens는 v0.0.1 beta. 작은 저장소엔 `code-explorer`로 충분 | 처음 보는 대형 코드베이스 분석 때. release 바이너리 수동 다운로드 → checksum 확인 → `--skip-config`로 바이너리만 설치 → 해당 프로젝트 `.mcp.json`에만 등록. 제거 `codebase-memory-mcp uninstall --dry-run` 후 `-y` |
| [calesthio/OpenMontage](https://github.com/calesthio/OpenMontage) | 수요 없음 | agent 주도 영상 제작 저장소(AGPL-3.0, pipeline 12개, skill·지식 파일 700+). skill/plugin이 아니라 clone 후 그 안에서 agent를 돌리는 독립 프로젝트라 전역 오염은 없음. Python·Node·FFmpeg 필요, 고품질은 fal·Kling·ElevenLabs 등 유료 key(영상당 ~$1–3). hyperframes와 같은 범주 | 영상 제작이 필요해질 때 (hyperframes와 비교) |
| [msitarzewski/agency-agents](https://github.com/msitarzewski/agency-agents) | 수요 없음 (유지) | 2026-10-21 검토 이후 변경은 agent 추가(Electrical Engineer)뿐. 판단 그대로 | 2026-10-21 항목과 같음 |

`trail-code`는 `trailhq/Trail-Code`로 보고 검토했다.

## 2026-10-26

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [AgriciDaniel/claude-seo](https://github.com/AgriciDaniel/claude-seo) | 보류 (조건부 도입) | SEO 감사 plugin(MIT, skill 26개·agent 19개·`/seo`). Python 3.11–3.14 필요, `/seo setup`이 별도 Python 환경과 headless Chromium 설치. 기본 기능은 API key 불필요(Google 연동은 선택). 감사 대상 페이지 내용이 Claude로 전송되고 Wikipedia·Reddit·Common Crawl·Moz·Bing 등 공개 출처 조회. `hooks.json`의 PostToolUse(`Edit\|Write`, 30초) 훅이 켜져 있으면 모든 프로젝트의 모든 편집 뒤 `validate-schema.py` 실행. skill·agent 설명이 매 세션 context에 실려 CLAUDE.md skill 라우팅과 충돌 가능. 수동 `install.ps1`은 `~\.claude\skills`·`agents`에 묻지 않고 덮어쓰고, 오류 일부 무시, 체크섬 없이 `runtime.py` 실행(git 태그 v2.5.0만 고정) — 비추천 | 운영 중인 웹사이트 SEO 작업 계획이 생길 때. `/plugin marketplace add AgriciDaniel/claude-seo` → `/plugin install claude-seo@agricidaniel-claude-seo`를 해당 웹 프로젝트(예: dodaccare_web)의 project/local 범위로만, user 전역 금지. 설치 전 `scripts/runtime.py`·`requirements.txt` 검토(pip/uv 대상, Chromium 출처). 제거는 `/plugin uninstall`, `/seo setup`이 만든 Python 환경·Chromium은 따로 삭제 |

## 2026-10-21

외부 "GitHub 인기 저장소 Top 10" 목록 검토. README·GitHub API 메타데이터 기준, 설치·실행은 안 함.

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | 보류 (1순위 후보) | 6단계 다중 agent 보안 감사 skill(MIT, `npx skills add`). 내장 `security-review`(diff 단위)와 달리 저장소 전체 대상이고 발견마다 독립 verifier가 반증 시도. 대상 코드 실행엔 네트워크 차단 OS sandbox 필요, 없으면 `needs_validation`에 머묾. subagent 다수라 실행당 토큰 큼 | 공개 배포할 서비스·라이브러리 감사가 필요할 때. 기본 출력 경로 `~/security-audit-skill/<repo>/` 확인 |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | 보류 | "최소 코드" 상시 프롬프트 plugin(MIT). hook·band(UI)·`~/.config/ponytail/` 세션 기록 포함. 매 답변 끝 "생략·미확인 항목" 형식이 Rocky 말투와 겹치고, `/ponytail-review`·`-audit`이 내장 `code-review`와 겹침. 벤치마크는 저자 자체 측정 | 에이전트가 과잉 구현하는 문제가 실제로 보일 때. 한 프로젝트에서 `/ponytail band off`로 시험 |
| [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | 보류 | 코드베이스 → knowledge graph `/graphify` skill(Apache-2.0). 코드는 tree-sitter AST로 로컬 처리, 문서·PDF semantic pass만 모델 호출. README에 Cloud 유료 유도 많음. 작은 저장소엔 `code-explorer`로 충분 | 처음 보는 대형 코드베이스·monorepo 분석 때 `graphify install --project`로 그 저장소에만 |
| [headroomlabs-ai/headroom](https://github.com/headroomlabs-ai/headroom) | 보류 | tool 출력·로그 압축 proxy/MCP(Apache-2.0). `headroom wrap claude`가 모든 API 트래픽을 로컬 proxy로 돌리고 Serena MCP를 `~/.claude.json`에 등록. telemetry beacon 기본 ON. 코딩 agent 절감 주장 ~20% | 토큰 비용이 실제 병목이 될 때. `HEADROOM_TELEMETRY=off`, `--code-memory none`으로 한 프로젝트 측정 |
| [ruvnet/ruflo](https://github.com/ruvnet/ruflo) | 수요 없음 | multi-agent swarm harness. 전체 설치(`npx ruflo init`)는 agent 98개·MCP 도구 314개·hook·daemon·`CLAUDE.md` 생성으로 context hygiene 원칙과 정면 충돌. mods는 sandbox 없이 실행 | 다중 agent 상시 운영 수요 (openrig와 함께 비교) |
| [msitarzewski/agency-agents](https://github.com/msitarzewski/agency-agents) | 수요 없음 | persona subagent 대량 라이브러리(MIT). 일괄 설치 시 agent 목록이 커져 매 세션 context를 차지하고, 개발 작업엔 superpowers·`code-explorer`로 충분 | 특정 역할 agent가 필요할 때 해당 `.md` 하나만 검토 후 복사 |
| [stablyai/orca](https://github.com/stablyai/orca) | 수요 없음 | 여러 coding agent를 worktree별로 병렬 실행하는 데스크톱 앱(MIT). 1인 순차 작업 위주, `using-git-worktrees`로 충분 | 같은 작업을 여러 agent에 동시에 돌려 비교할 일이 잦아질 때 |
| [anomalyco/opencode](https://github.com/anomalyco/opencode) | 수요 없음 | 오픈소스 coding agent(Claude Code 대체재). skill·plugin이 아님 | 다른 모델 공급자를 주력으로 쓸 때 |
| [Comfy-Org/ComfyUI](https://github.com/Comfy-Org/ComfyUI) | 수요 없음 | diffusion 이미지 생성 노드 GUI(GPL-3.0). agent 도구 아님, 로컬 GPU 필요 | 이미지 생성 작업이 생길 때 |
| [MadsLorentzen/ai-job-search](https://github.com/MadsLorentzen/ai-job-search) | 수요 없음 | Claude Code 기반 구직 framework(MIT). fork해서 쓰는 저장소, LaTeX·bun 필요. fork는 공개라 개인정보 주의(README 경고) | 구직 시작 시. fork 대신 clone 후 private 저장소로 |

## 2026-10-19

[mattpocock/skills](https://github.com/mattpocock/skills) v1.3.1 (`49dd158`) 재검토. 설치·갱신분은 SKILLS.claude.md §1.1.

| skill | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| `tdd`, `diagnosing-bugs` | 설치 안 함, 규칙만 반영 | superpowers `test-driven-development`·`systematic-debugging`과 trigger 겹침. 차별점(seam 합의, 독립 기대값, red feedback loop 우선)만 `~/.claude/CLAUDE.md`에 2줄 | superpowers 제거 시 |
| `code-review`, `to-spec`, `to-tickets`, `implement(-spec)`, `wayfinder`, `triage` | 수요 없음 | superpowers 워크플로·`codex-review`와 겹치거나 issue tracker 연동 전제 | 팀 단위 issue 기반 작업 시작 시 |
| `setup-matt-pocock-skills`, `ask-matt`, `research`, `teach` | 수요 없음 | 저자 전용 설정·메타 skill이거나 내장 기능과 겹침 | — |
| `migrate-to-shoehorn`, `scaffold-exercises`, `in-progress/*` | 수요 없음 | 저자 개인 프로젝트용 또는 미완성 | 안정 버전 출시 시 (`in-progress`) |
| `wizard`, `git-guardrails-claude-code`, `retro`, `to-questionnaire` | 보류 | 쓸모 있으나 이번 범위 밖 | 필요 생길 때 개별 검토 |

## 2026-10-08

| 저장소 | 결정 | 이유 | 재검토 조건 |
|---|---|---|---|
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | 수요 없음 | HTML/CSS로 결정적 MP4 렌더링하는 공식 Claude Code plugin(skill 21개). 설치는 쉽지만 영상 제작 수요가 없고, headless browser·ffmpeg 의존성과 skill 목록 증가만 생김 | 제품·PR 소개 영상 제작이 필요해질 때 |
| [VectifyAI/PageIndex](https://github.com/VectifyAI/PageIndex) | 수요 없음 | 벡터 없는 tree 기반 RAG(Python 라이브러리, MIT). 긴 PDF에 강하지만 skill이 아니라 직접 감싸야 하고, quickstart가 OpenAI key 기준 | 긴 금융·법률·매뉴얼 문서 질의 업무가 생길 때 (`hwp` skill과 조합 검토) |
| [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) | 보류 | 세션 간 자동 memory(hook 5종 + Bun worker + SQLite/Chroma). 내장 memory와 겹치고, 관찰마다 AI 압축 호출로 토큰 비용이 늘며, 자동 주입이 context hygiene 원칙과 충돌. 설치 기본값이 hosted(CMEM Pro) 로그인 유도 | 내장 memory로 부족함이 확인될 때. 시험 시 `--provider` 명시 또는 `CLAUDE_MEM_ONLINE_OPTIN=false`로 로컬 전용, 한 프로젝트에서 토큰 사용량 측정 후 결정 |
| [tester-army/e2e](https://github.com/tester-army/e2e) | 보류 | 자연어 e2e 테스트, 기록 후 모델 호출 없이 replay. 전역 skill이 아니라 프로젝트 단위 도구이고 pre-1.0, telemetry 기본 ON. 기존 Playwright plugin과 겹침 | 실제 웹앱 프로젝트에서 e2e가 필요할 때 그 저장소에 `npx e2e init` (`E2E_TELEMETRY_DISABLED=1`) |
| [NVIDIA/OpenShell](https://github.com/NVIDIA/OpenShell) | 보류 | 커널 수준 정책 강제 agent sandbox. Docker/Podman 필요, WSL2 지원 experimental, v0.1.x, telemetry 수집. 1인 로컬 환경에는 과함 | 무인·장시간 자율 agent 운영이 필요하거나 WSL2 지원이 안정화될 때 |
| [mvschwarz/openrig](https://github.com/mvschwarz/openrig) | 보류 | Claude Code + Codex agent 팀을 YAML로 정의해 tmux에서 상시 실행. 2026-04 생성(v0.6.6)으로 초기 단계이고, workshop bundle이 permission prompt를 우회. subagent·`codex-review`와 겹침 | 다중 agent 상시 운영 수요가 생길 때. 격리된 디렉터리에서 permission 우회를 끄고 시험 |

요청 목록의 `mvschwarz/openring`은 존재하지 않아 같은 저자의 `openrig`로 보고 검토했다.
