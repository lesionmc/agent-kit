# agent-kit

Personal AI agent rules, skills, and sync scripts — **Antigravity-first**, with 1-click rule sync for **Claude Code** and **Codex**.

## 目录结构

```text
agent-kit/
├── plugin.json                      # Antigravity 全局插件声明
├── rules/
│   └── AGENTS.md                    # 通用个人规则（唯一真相源，纯 Markdown）
├── skills/
│   ├── sync-agent-kit/SKILL.md      # 三端同步与校验标准 Skill
│   └── code-review-self/SKILL.md    # 复杂代码改前分析 + 10 项审查自检 + 诚实交付单 Skill
├── scripts/
│   ├── sync.ps1                     # Windows 一键同步脚本（Claude Code + Codex）
│   └── sync.sh                      # macOS / Linux 一键同步脚本
├── .gitattributes                   # 统一 LF 换行，避免跨平台 diff 噪音
└── .gitignore
```

---

## 新电脑一键恢复（直接复制发给 Antigravity）

```text
请帮我从我的 GitHub 私有仓库恢复 Antigravity 全局个人配置（规则和 Skills），并同步给 Claude Code 和 Codex，按最优方案自动完成并验证：

1. 仓库地址：https://github.com/lesionmc/agent-kit.git
2. 目标目录：
   - Windows："$HOME\.gemini\config\plugins\agent-kit"
   - macOS / Linux：~/.gemini/config/plugins/agent-kit
3. 执行要求：
   - 先检查本机是否安装了 git；如果没装，告诉我怎么快速安装或帮我装。
   - 如果目标目录不存在，直接 git clone 到该目录；如果已存在且是该仓库，执行 git pull 更新到最新。
   - 如拉取私有仓库需要 GitHub 登录授权，请提示我完成浏览器登录，登录完再继续。
   - 拉取完成后，运行仓库里的 scripts/sync.ps1（Windows）或 scripts/sync.sh（macOS/Linux），将 rules/AGENTS.md 同步到 ~/.claude/CLAUDE.md 和 ~/.codex/AGENTS.md。
4. 验证要求：
   - 确认 plugin.json、rules/AGENTS.md、~/.claude/CLAUDE.md、~/.codex/AGENTS.md 全部校验通过且内容一致。
   - 确认 ~/.gemini/config/rules/ 下没有重复的旧规则文件。
   - 全部验证通过后，汇总告诉我结果。
```

### 已有电脑日常拉取更新（发给 Antigravity）

```text
帮我把全局插件 ~/.gemini/config/plugins/agent-kit 执行 git pull 更新到最新，并运行同步脚本更新 Claude Code 和 Codex，告诉我拉取了哪些新改动。
```

---

## 手动命令行用法

### 首次克隆

- **Windows (PowerShell)**：
  ```powershell
  git clone https://github.com/lesionmc/agent-kit.git "$HOME\.gemini\config\plugins\agent-kit"
  pwsh -NoProfile -File "$HOME\.gemini\config\plugins\agent-kit\scripts\sync.ps1"
  ```
- **macOS / Linux**：
  ```bash
  git clone https://github.com/lesionmc/agent-kit.git ~/.gemini/config/plugins/agent-kit
  bash ~/.gemini/config/plugins/agent-kit/scripts/sync.sh
  ```

### 修改规则后同步并推送

```powershell
# 1. 同步到 Claude Code 与 Codex 并校验
pwsh -NoProfile -File "$HOME\.gemini\config\plugins\agent-kit\scripts\sync.ps1"

# 2. 提交并推送到 GitHub
cd "$HOME\.gemini\config\plugins\agent-kit"
git add .
git commit -m "update rules/skills"
git push origin main
```
