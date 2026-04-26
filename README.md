# 章回体记忆系统 · Chinese AI Memory

> 仿中国四大名著之笔法，为 AI 工作流与记忆库立"文言+章回"之骨架。
> A Classical-Chinese chapter-novel framework for AI workflows and memory.

取《三国》之回目对仗、《西游》之历劫结构、《水浒》之人物列传、《红楼》之册子分类。

每完成一回任务，按"话说→正文（探议作验）→脂批→纪事→交接文牒"五节书写，使工作流既可读、可承接，又富文化神韵。

---

## 体例三则

1. **回有轻重三等**
   - **大回**（重要功能/重构）：完整五节
   - **小回**（一般任务）：省脂批
   - **附记**（琐碎修改）：仅书一句纪事

2. **文言唯施于回目、话说、正文、纪事**；脂批必白话；frontmatter 必现代汉语

3. **技术词直书原文**：`git rebase`、`async/await`、文件路径、`path:line` 不译

## 五节骨架

```
┌─────────────────────────────────────────┐
│ 第 N 回  ◯◯◯◯◯◯◯，◯◯◯◯◯◯◯       │ ← 回目（七言对仗）
├─────────────────────────────────────────┤
│ 【话说】 ……（入话，承上启下）              │
│ 【正文】                                 │
│   一曰 探：……（查、搜、读）              │
│   二曰 议：……（判、析、谋）              │
│   三曰 作：……（改、写、施）              │
│   四曰 验：……（测、校、核）              │
│ 【脂批】 ……（一二句白话点要害）           │
│ 【纪事】 当入册者：……                    │
│ 【交接文牒】                             │
│   一、已竟之事                           │
│   二、未了之事                           │
│   三、留与后人者                         │
│   四、可召之援                           │
└─────────────────────────────────────────┘
```

任务彻底完结时，回末改"交接文牒"为**功成表**。

## 记忆四册（仿《红楼梦》册籍）

| 册 | 类 | 所记 |
|---|---|---|
| 正册 | user | 主人之角色、所长、偏好 |
| 副册 | project | 当前项目本末与决策 |
| 又副册 | feedback | 主人所诲，不可复犯 |
| 外传 | reference | 外典索引，外部系统指向 |

---

## 安装

### 装于某项目之记忆

```bash
git clone https://github.com/aistoume/chinese_ai_memory.git
cd chinese_ai_memory
bash 章回体记忆系统/脚本/install.sh /path/to/your/project
```

脚本将于 `~/.claude/projects/<编码路径>/memory/` 处建：四册目录、二模板、一总目。

### 装为 Claude Code 全局技能

```bash
mkdir -p ~/.claude/skills/章回体记忆
cp -r 章回体记忆系统/* ~/.claude/skills/章回体记忆/
```

此后任何项目中皆可云"用章回体记此事"，Claude 自启此技能。

---

## 包之结构

```
章回体记忆系统/
├── SKILL.md              技能清单（可装为 Claude Code Skill）
├── 自述.md               包内自述
├── 模板/
│   ├── 章回模板.md       单回骨架
│   ├── 记忆模板.md       单条记忆骨架
│   └── 总目模板.md       MEMORY.md 之范本
├── 范本/
│   └── 第一回_系统初立.md  自指首回，可作仿照
└── 脚本/
    └── install.sh        装入新项目之初始化脚本
```

## 范本

[范本/第一回_系统初立.md](章回体记忆系统/范本/第一回_系统初立.md) ——
此乃**自指之首回**：记忆系统之第一条记忆，正是关于自己如何诞生的。

---

## English Summary

A workflow and memory framework for Claude Code that records each task as a chapter
in the style of Chinese classical novels (Three Kingdoms, Journey to the West,
Water Margin, Dream of the Red Chamber).

Each chapter has five sections:
1. **話說** (Setup) — context bridging from the previous chapter
2. **正文** (Body) — Inquire → Reason → Act → Verify
3. **脂批** (Margin notes) — vernacular gloss for quick reading
4. **紀事** (Records) — what to commit to long-term memory
5. **交接文牒** (Handoff) — done / pending / for next agent / who to call

Memory is filed under four ledgers (user / project / feedback / reference),
mirroring the catalogs in *Dream of the Red Chamber*.

Run `bash 章回体记忆系统/脚本/install.sh /path/to/project` to bootstrap.

---

## License

MIT
