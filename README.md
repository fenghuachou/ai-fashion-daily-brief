# AI穿搭管家 · 每日情报

Claude Code Skill — 每日自动搜索 AI 穿搭/时尚科技领域最新动态，编撰为结构化 HTML 邮件情报并发送至指定邮箱。

## 功能

- **自动搜索**: 通过 Perplexity sonar-pro-search (OpenRouter) 执行多维度搜索（产品动态、技术进展、市场数据、国内外案例）
- **智能编撰**: 将搜索结果整理为 5 个结构化板块
- **精美排版**: 生成邮件兼容的 HTML 报告（640px 表格布局、内联样式）
- **自动发送**: 通过 Gmail (gws CLI) 定时发送

## 报告结构

| Section | 内容 | 色标 |
|---------|------|------|
| 01 今日要闻 TOP 5 | 精选当日最重要的 5 条新闻 | 红色 |
| 02 案例追踪 | 智能衣橱 / AI造型 / 国内动态 | 蓝色 |
| 03 技术前沿 | 可落地到产品架构的技术趋势 | 紫色 |
| 04 市场洞察 | 数据大卡 + 关键趋势 | 绿色 |
| 05 启发与建议 | 可执行的产品建议 | 橙色 |

## 前置要求

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
- [Google Workspace CLI (gws)](https://github.com/nicwaller/gws) — 用于 Gmail 发送
- [OpenRouter API Key](https://openrouter.ai/keys) — 用于 Perplexity 搜索
- `jq` — JSON 处理

## 安装

1. 将本项目克隆到 Claude Code Skills 目录：

```bash
git clone https://github.com/<YOUR_USERNAME>/ai-fashion-daily-brief.git \
  ~/.claude/skills/ai-fashion-daily-brief
```

2. 设置环境变量：

```bash
export OPENROUTER_API_KEY="sk-or-v1-your-key-here"
```

3. 配置 Gmail 发送（gws CLI）：

```bash
gws auth login --app gmail
```

4. 编辑 `SKILL.md`，将 `<YOUR_EMAIL>` 和 `<YOUR_GMAIL>` 替换为实际邮箱地址。

## 使用

在 Claude Code 中直接说：

- "生成穿搭情报"
- "发送每日情报"
- "穿搭管家日报"
- "fashion daily brief"

或设置定时任务自动执行。

## 目录结构

```
ai-fashion-daily-brief/
├── SKILL.md                    # Skill 定义与执行流程
├── README.md
├── scripts/
│   └── perplexity-search.sh    # Perplexity 搜索脚本
└── references/
    └── html-template.md        # HTML 邮件模板
```

## License

MIT
