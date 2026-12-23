# skill-stack

개인 Claude Code 스킬 모음입니다.

| 스킬 | 하는 일 |
| --- | --- |
| [`backlog`](skills/backlog/SKILL.md) | 대화 중 나온 개선점을 목록에 쌓아 두었다가 한 번에 구현·시험·커밋한다 |

## 설치

```bash
git clone https://github.com/wlgns5376/skill-stack.git
cd skill-stack
./install.sh            # 전부
./install.sh backlog    # 하나만
```

`~/.claude/skills`에 링크를 만듭니다. 같은 이름의 폴더가 이미 있으면 덮어쓰지 않고 건너뜁니다. 새 버전은 `git pull`만 하면 반영되고, 저장소 폴더를 옮기면 `./install.sh`를 다시 실행합니다.

## 스킬 추가

`skills/<이름>/SKILL.md`를 만들고 위 표에 한 줄을 더한 뒤 `./install.sh <이름>`을 실행합니다. 토큰, 웹훅 주소 같은 비밀값은 넣지 않습니다.

## 라이선스

[MIT](LICENSE)
