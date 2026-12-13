# my_skills

로컬 AI 코딩 에이전트 skill·plugin 인벤토리와 직접 작성한 skill 모음.

- [`SKILLS.public.md`](SKILLS.public.md) — 설치된 skill/plugin 인벤토리
- [`EVALUATIONS.md`](EVALUATIONS.md) — 도입 검토했지만 설치하지 않은 후보와 재검토 조건
- [`skills/`](skills/) — 직접 작성한 skill (`hail-mary-rocky`, `hwp`, `harness-calibration`). `claude-config/install.sh`가 `~/.claude/skills/`에 연결
- [`claude-config/`](claude-config/) — 공유용 Claude Code 설정 (`CLAUDE.md`, `settings.json`, `statusline.sh`, `agents/`)

## 다른 컴퓨터에 설정 적용

```bash
git clone https://github.com/KimGrang/my_skills.git
my_skills/claude-config/install.sh --dry-run   # 바뀔 내용 미리 보기
my_skills/claude-config/install.sh
```

- `CLAUDE.md`, `statusline.sh`, `agents/`, `skills/`는 `~/.claude`에 symlink로 연결. 이후 `git pull`만 하면 반영됨. symlink를 못 만드는 환경(Windows Git Bash 등)에서는 복사하므로 pull 후 다시 실행.
- `settings.json`은 덮어쓰지 않고 키 단위로 병합(레포 값 우선). `autoMode`, 권한 allowlist 같은 머신 전용 키는 유지됨. 저장소에는 `autoMode`를 넣지 않음.
- 교체되는 기존 파일은 `~/.claude/install-backups/<시각>/` 아래 같은 경로로 백업. `skills/` 안에 백업을 두면 Claude Code가 같은 skill을 두 번 읽으므로 밖으로 뺌.
- `--dry-run`은 파일 연결과 함께 `settings.json`에서 바뀔 키를 `이전 값 -> 새 값`으로 보여 줌.
- 외부 skill은 재배포하지 않으므로 [`SKILLS.public.md`](SKILLS.public.md)의 출처에서 따로 설치. plugin은 Claude Code `/plugin`에서 설치 여부 확인.
- `python3` 필요 (설정 병합, status line).

## 다른 환경에서 같은 최적화 진행

설치 후 Claude Code에 "하네스 최적화해줘" 또는 `/harness-calibration`. 점검(강조어·강제 프로세스·단계별 리뷰 등) → 보고·선택 → 백업 후 적용 → A/B 측정 → `claude-config/` 동기화 순으로 진행. 기준 결과는 [`skills/harness-calibration/references/known-findings.md`](skills/harness-calibration/references/known-findings.md).
