---
name: ai-fashion-daily-brief
description: >
  AI穿搭管家每日情报 — 自动搜索、编撰并通过飞书邮件发送每日AI穿搭行业情报。
  当用户要求"生成穿搭情报"、"发送每日情报"、"穿搭管家日报"、"fashion daily brief"时触发。
  也可由定时任务自动触发。
version: 1.0.0
metadata:
  requires:
    bins: ["gws"]
---

# AI穿搭管家 · 每日情报

每日自动搜索AI穿搭/时尚科技领域最新动态，编撰为结构化HTML邮件情报，发送至指定邮箱。

## 收件配置

- **收件人**: `<YOUR_EMAIL>`（在此替换为实际收件邮箱）
- **邮件主题格式**: `AI穿搭管家 · 每日情报 · {YYYY-MM-DD}`

## 执行流程

### Phase 1: 信息搜索（使用 Perplexity Search）

通过 Perplexity sonar-pro-search（OpenRouter 代理）执行深度搜索。搜索脚本位于 `scripts/perplexity-search.sh`。

**调用方式：**
```bash
bash ~/.claude/skills/ai-fashion-daily-brief/scripts/perplexity-search.sh "搜索查询"
```

返回 JSON，从 `.choices[0].message.content` 提取正文，从 `.choices[0].message.annotations` 提取引用链接。

**搜索计划：** 执行 3-5 次搜索，覆盖以下维度：

| 搜索序号 | 查询示例 |
|---|---|
| 1 | `{当前年月} AI虚拟试衣 最新产品动态和技术进展` |
| 2 | `{当前年月} AI穿搭推荐 智能衣橱 国内外最新案例` |
| 3 | `{当前年月} fashion AI market funding virtual try-on latest news` |
| 4 | `{当前年月} AI fashion retail personalization compliance regulation` |
| 5 | （可选，按需补充特定方向）如 `Stitch Fix AI 2026` 或 `ASOS virtual try-on` |

**搜索要求：**
- Perplexity 返回的引用链接（annotations 中的 url_citation）即为一手来源，直接使用
- 每条信息必须附原文链接
- 过滤掉无法验证或纯营销软文的内容
- 中英文搜索各至少一次，确保国内外动态均覆盖

### Phase 2: 内容编撰

将搜索结果整理为 **5 个 Section**，每个 Section 的内容要求：

#### SECTION 01 - 今日要闻 TOP 5
- 精选当日/近日最重要的 5 条新闻
- 每条包含：**标题**（一句话概括核心信息）、**正文**（2-4 句话展开，说清"是什么、为什么重要、对AI穿搭管家意味着什么"）、**来源链接**
- 聚焦"可用于AI穿搭管家"的信息，而非泛泛的AI新闻

#### SECTION 02 - 案例追踪
- 按 **A. 智能衣橱** / **B. AI造型** / **C. 国内动态** 三个子板块分组
- 每个子板块 1-3 条要点，以"可复用到产品设计"的案例要点呈现
- 如某子板块当日无高置信新增，如实说明并给出建议监测方向

#### SECTION 03 - 技术前沿
- 聚焦计算机视觉、生成式AI、多模态交互等面向"可落地到产品架构"的趋势
- 2-3 条技术卡片，每条说清技术方向 + 对穿搭管家产品的直接意义

#### SECTION 04 - 市场洞察
- 2-3 个**数据大卡**（大字号数字 + 一句话解释 + 来源链接）
- 关键趋势列表：可直接转成产品/商业假设的洞察

#### SECTION 05 - 启发与建议
- 3-4 条**可执行建议**，每条对应当日情报中的具体发现
- 格式：建议标题 + 展开说明 + 参考来源

### Phase 3: HTML 生成

使用 `references/html-template.md` 中的模板生成邮件兼容 HTML。关键版式规范：

- **整体**: 640px 宽邮件表格布局，`#f4f4f7` 背景，圆角 12px 白色主容器
- **Header**: 深色渐变 `linear-gradient(90deg, #1a1a2e, #0f3460)`，白色标题 + 日期
- **Section 标题**: 左侧 4px 色条 — 红/蓝/紫/绿/橙分别对应 5 个 Section
- **新闻卡片**: 1px `#eee` 边框，8px 圆角，内含标题(14px/800) + 正文(12.5px) + 来源链接
- **案例子板块**: 浅蓝背景标题栏 `#f5f9ff` / `#eef6ff`
- **技术卡片**: 左侧 4-6px 紫色边条
- **数据大卡**: 浅绿背景 `#f1fbf6` / `#f3fcf7`，大号数字(22-28px/900/绿色)
- **建议卡片**: 浅橙背景 `#fff6ed` / `#fff7ed`，橙色粗体标题
- **Footer**: 深色 `#111827`，浅灰文字，含生成时间戳
- 所有样式必须内联（inline style），不使用 `<style>` 标签或外部 CSS
- 使用 `role="presentation"` 的 table 布局，确保邮件客户端兼容性

### Phase 4: 邮件发送

使用 Google Workspace CLI (`gws`) 通过 Gmail 发送：

```bash
gws gmail +send \
  --to <YOUR_EMAIL> \
  --subject 'AI穿搭管家 · 每日情报 · {YYYY-MM-DD}' \
  --body '<HTML内容>' \
  --html
```

- 发件人：<YOUR_GMAIL>（已通过 OAuth2 认证）
- `--html` 标志表示 body 为 HTML 格式
- 发送成功后会返回 `id` 和 `threadId`
- 如 HTML 内容过长，先写入临时文件再用 `$(cat /tmp/brief.html)` 传入

## 质量标准

1. **信源可信度**: 每条信息必须附可点击的原文链接，优先一手信源
2. **与主题相关性**: 所有内容必须围绕"AI穿搭管家"产品视角，不收录泛泛的AI新闻
3. **可操作性**: SECTION 05 的建议必须具体到可执行动作，而非空泛口号
4. **诚实性**: 如某方向当日无高质量新增，如实说明，不编造或注水
5. **时效性**: 优先近 1-3 天的信息，标注信息日期

## 注意事项

- 当作为定时任务执行时，全程自动完成，无需人工确认
- HTML 中的链接必须使用完整 URL（`https://...`），不使用相对路径
- 邮件主题中的日期使用当天日期（CST 时区）
- 生成时间戳格式：`YYYY-MM-DD HH:MM（CST）`
