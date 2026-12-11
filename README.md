# agent-kit

Personal AI agent rules, skills, and workflows (compatible with Antigravity, Claude Code, Cursor, Codex, etc.).

## 目录结构

- `rules/AGENTS.md`：全局通用个人规则（纯 Markdown，跨工具通用）
- `skills/<skill-name>/SKILL.md`：个人自定义 Skills（遵循 Agent Skills 开放标准）
- `plugin.json`：让 Antigravity 原生识别为全局插件

## 新电脑快速同步

### Antigravity

- **Windows (PowerShell)**：
  ```powershell
  git clone https://github.com/lesionmc/agent-kit.git "$HOME\.gemini\config\plugins\agent-kit"
  ```
- **macOS / Linux**：
  ```bash
  git clone https://github.com/lesionmc/agent-kit.git ~/.gemini/config/plugins/agent-kit
  ```

### 其他工具（Claude Code / Cursor / Codex 等）

将本仓库克隆到本地任意位置后，可直接引用或复制 `rules/AGENTS.md` 作为全局规则，并将 `skills/` 下的技能目录链接或复制到对应工具的 skills 目录。

## 日常更新同步

```bash
# 提交并推送修改
git add .
git commit -m "update rules/skills"
git push

# 在另一台电脑拉取最新内容
git pull
```
