# HTML 邮件模板参考

本文件提供 AI穿搭管家每日情报 的 HTML 结构模板。生成时替换 `{{...}}` 占位符为实际内容。

## 完整模板结构

```html
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>AI穿搭管家 · 每日情报</title>
</head>
<body style="margin:0;padding:0;background:#f4f4f7;font-family:'Helvetica Neue',Arial,'PingFang SC','Microsoft YaHei',sans-serif;color:#222;">
  <table role="presentation" cellpadding="0" cellspacing="0" border="0" width="100%" style="background:#f4f4f7;padding:24px 0;">
    <tr>
      <td align="center">
        <table role="presentation" cellpadding="0" cellspacing="0" border="0" width="640" style="width:640px;max-width:640px;background:#ffffff;border-radius:12px;overflow:hidden;box-shadow:0 6px 24px rgba(16,24,40,0.10);">

          <!-- ========== Header ========== -->
          <tr>
            <td style="padding:22px 26px;background:linear-gradient(90deg,#1a1a2e 0%,#0f3460 100%);color:#fff;">
              <div style="font-size:20px;font-weight:700;letter-spacing:0.5px;">AI穿搭管家 · 每日情报</div>
              <div style="margin-top:6px;font-size:12px;opacity:0.9;">{{DATE}}（CST）</div>
            </td>
          </tr>

          <!-- ========== SECTION 01 - 今日要闻 TOP 5 ========== -->
          <tr>
            <td style="padding:18px 26px 8px 26px;">
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-left:4px solid #e74c3c;padding-left:14px;">
                <tr>
                  <td>
                    <div style="font-size:16px;font-weight:800;color:#1f2a37;">SECTION 01 - 今日要闻 TOP 5</div>
                    <div style="font-size:12px;color:#6b7280;margin-top:4px;">产品动态、技术落地、合规与市场信号（聚焦"可用于AI穿搭管家"的信息）</div>
                  </td>
                </tr>
              </table>
            </td>
          </tr>
          <tr>
            <td style="padding:0 26px 18px 26px;">

              <!-- 新闻卡片 ×5，每张结构如下 -->
              <!-- {{NEWS_CARD_START}} -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border:1px solid #eee;border-radius:8px;">
                <tr>
                  <td style="padding:14px 14px 12px 14px;">
                    <div style="font-size:14px;font-weight:800;color:#111;">{{NEWS_INDEX}}) {{NEWS_TITLE}}</div>
                    <div style="margin-top:8px;font-size:12.5px;line-height:1.75;color:#333;">{{NEWS_BODY}}</div>
                    <div style="margin-top:10px;font-size:12px;">
                      <a href="{{NEWS_URL}}" style="color:#1d4ed8;text-decoration:none;">来源：{{NEWS_SOURCE}}</a>
                    </div>
                  </td>
                </tr>
              </table>
              <!-- {{NEWS_CARD_END}} -->

            </td>
          </tr>

          <!-- ========== SECTION 02 - 案例追踪 ========== -->
          <tr>
            <td style="padding:0 26px 18px 26px;">
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-left:4px solid #3498db;padding-left:14px;">
                <tr>
                  <td>
                    <div style="font-size:16px;font-weight:800;color:#1f2a37;">SECTION 02 - 案例追踪</div>
                    <div style="font-size:12px;color:#6b7280;margin-top:4px;">智能衣橱 / AI造型 / 国内动态</div>
                  </td>
                </tr>
              </table>

              <!-- 子板块 A: 智能衣橱 -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border:1px solid #eef2ff;border-radius:8px;overflow:hidden;">
                <tr>
                  <td style="background:#f5f9ff;padding:10px 12px;font-weight:800;font-size:13px;color:#0f3460;">A) 智能衣橱（Digital Wardrobe）</td>
                </tr>
                <tr>
                  <td style="padding:12px 12px 10px 12px;font-size:12.5px;line-height:1.75;color:#333;">
                    <ul style="margin:0;padding-left:18px;">
                      <!-- {{WARDROBE_ITEMS}} -->
                      <li>{{ITEM_TEXT}} <a href="{{ITEM_URL}}" style="color:#1d4ed8;text-decoration:none;">{{ITEM_SOURCE}}</a></li>
                    </ul>
                  </td>
                </tr>
              </table>

              <!-- 子板块 B: AI造型 -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border:1px solid #eef2ff;border-radius:8px;overflow:hidden;">
                <tr>
                  <td style="background:#f5f9ff;padding:10px 12px;font-weight:800;font-size:13px;color:#0f3460;">B) AI造型（Styling & Visualization）</td>
                </tr>
                <tr>
                  <td style="padding:12px 12px 10px 12px;font-size:12.5px;line-height:1.75;color:#333;">
                    <ul style="margin:0;padding-left:18px;">
                      <!-- {{STYLING_ITEMS}} -->
                      <li>{{ITEM_TEXT}} <a href="{{ITEM_URL}}" style="color:#1d4ed8;text-decoration:none;">{{ITEM_SOURCE}}</a></li>
                    </ul>
                  </td>
                </tr>
              </table>

              <!-- 子板块 C: 国内动态 -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border:1px solid #eef2ff;border-radius:8px;overflow:hidden;">
                <tr>
                  <td style="background:#f5f9ff;padding:10px 12px;font-weight:800;font-size:13px;color:#0f3460;">C) 国内动态</td>
                </tr>
                <tr>
                  <td style="padding:12px 12px 10px 12px;font-size:12.5px;line-height:1.75;color:#333;">
                    <!-- {{CHINA_CONTENT}} -->
                    <ul style="margin:0;padding-left:18px;">
                      <li>{{ITEM_TEXT}}</li>
                    </ul>
                  </td>
                </tr>
              </table>
            </td>
          </tr>

          <!-- ========== SECTION 03 - 技术前沿 ========== -->
          <tr>
            <td style="padding:0 26px 18px 26px;">
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-left:4px solid #9b59b6;padding-left:14px;">
                <tr>
                  <td>
                    <div style="font-size:16px;font-weight:800;color:#1f2a37;">SECTION 03 - 技术前沿</div>
                    <div style="font-size:12px;color:#6b7280;margin-top:4px;">计算机视觉 / 生成式AI / 多模态交互</div>
                  </td>
                </tr>
              </table>

              <!-- 技术卡片，每张结构如下 -->
              <!-- {{TECH_CARD_START}} -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border:1px solid #eee;border-radius:8px;">
                <tr>
                  <td style="padding:12px 14px;border-left:4px solid #9b59b6;">
                    <div style="font-size:13px;font-weight:800;color:#111;">{{TECH_TITLE}}</div>
                    <div style="margin-top:6px;font-size:12.5px;line-height:1.75;color:#333;">{{TECH_BODY}}</div>
                    <div style="margin-top:8px;font-size:12px;color:#555;">对产品的意义：{{TECH_IMPLICATION}}</div>
                    <div style="margin-top:8px;font-size:12px;">
                      <a href="{{TECH_URL}}" style="color:#1d4ed8;text-decoration:none;">{{TECH_SOURCE}}</a>
                    </div>
                  </td>
                </tr>
              </table>
              <!-- {{TECH_CARD_END}} -->

            </td>
          </tr>

          <!-- ========== SECTION 04 - 市场洞察 ========== -->
          <tr>
            <td style="padding:0 26px 18px 26px;">
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-left:4px solid #27ae60;padding-left:14px;">
                <tr>
                  <td>
                    <div style="font-size:16px;font-weight:800;color:#1f2a37;">SECTION 04 - 市场洞察</div>
                    <div style="font-size:12px;color:#6b7280;margin-top:4px;">采用数据、付费结构、增长信号与合规成本</div>
                  </td>
                </tr>
              </table>

              <!-- 数据大卡（并排两列） -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;">
                <tr>
                  <!-- {{DATA_CARD_START}} -->
                  <td style="width:50%;padding-right:8px;vertical-align:top;">
                    <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border:1px solid #e9f7ef;border-radius:8px;background:#f3fcf7;">
                      <tr>
                        <td style="padding:14px 12px;">
                          <div style="font-size:26px;font-weight:900;color:#14532d;line-height:30px;">{{DATA_NUMBER}}</div>
                          <div style="font-size:12.5px;line-height:1.6;color:#166534;margin-top:6px;">{{DATA_DESCRIPTION}}</div>
                          <div style="margin-top:8px;font-size:12px;">
                            <a href="{{DATA_URL}}" style="color:#1d4ed8;text-decoration:none;">{{DATA_SOURCE}}</a>
                          </div>
                        </td>
                      </tr>
                    </table>
                  </td>
                  <!-- {{DATA_CARD_END}} -->
                  <td style="width:50%;padding-left:8px;vertical-align:top;">
                    <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border:1px solid #e9f7ef;border-radius:8px;background:#f3fcf7;">
                      <tr>
                        <td style="padding:14px 12px;">
                          <div style="font-size:26px;font-weight:900;color:#14532d;line-height:30px;">{{DATA_NUMBER_2}}</div>
                          <div style="font-size:12.5px;line-height:1.6;color:#166534;margin-top:6px;">{{DATA_DESCRIPTION_2}}</div>
                          <div style="margin-top:8px;font-size:12px;">
                            <a href="{{DATA_URL_2}}" style="color:#1d4ed8;text-decoration:none;">{{DATA_SOURCE_2}}</a>
                          </div>
                        </td>
                      </tr>
                    </table>
                  </td>
                </tr>
              </table>

              <!-- 关键趋势 -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border:1px solid #e9f7ef;border-radius:8px;">
                <tr>
                  <td style="padding:12px 14px;">
                    <div style="font-size:13px;font-weight:800;color:#111;">关键趋势（可直接转成产品/商业假设）</div>
                    <ul style="margin:8px 0 0 0;padding-left:18px;font-size:12.5px;line-height:1.85;color:#333;">
                      <!-- {{TREND_ITEMS}} -->
                      <li><b>{{TREND_TITLE}}：</b>{{TREND_TEXT}}（<a href="{{TREND_URL}}" style="color:#1d4ed8;text-decoration:none;">{{TREND_SOURCE}}</a>）</li>
                    </ul>
                  </td>
                </tr>
              </table>
            </td>
          </tr>

          <!-- ========== SECTION 05 - 启发与建议 ========== -->
          <tr>
            <td style="padding:0 26px 22px 26px;">
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="border-left:4px solid #e67e22;padding-left:14px;">
                <tr>
                  <td>
                    <div style="font-size:16px;font-weight:800;color:#1f2a37;">SECTION 05 - 启发与建议</div>
                    <div style="font-size:12px;color:#6b7280;margin-top:4px;">把今天情报转成"可执行"的产品动作与实验</div>
                  </td>
                </tr>
              </table>

              <!-- 建议卡片，每张结构如下 -->
              <!-- {{SUGGESTION_CARD_START}} -->
              <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin-top:12px;border-radius:8px;background:#fff7ed;border:1px solid #ffedd5;">
                <tr>
                  <td style="padding:12px 14px;">
                    <div style="font-size:13px;font-weight:900;color:#9a3412;">建议 {{SUGGESTION_INDEX}}：{{SUGGESTION_TITLE}}</div>
                    <div style="font-size:12.5px;line-height:1.75;color:#7c2d12;margin-top:6px;">{{SUGGESTION_BODY}}</div>
                  </td>
                </tr>
              </table>
              <!-- {{SUGGESTION_CARD_END}} -->

            </td>
          </tr>

          <!-- ========== Footer ========== -->
          <tr>
            <td style="padding:16px 26px;background:#111827;color:#cbd5e1;">
              <div style="font-size:12px;line-height:1.7;">
                本简报聚焦"AI穿搭管家"产品相关动态：造型可视化、虚拟试衣、智能衣橱、个性化推荐与合规要点。
              </div>
              <div style="font-size:11px;line-height:16px;color:#94a3b8;margin-top:8px;">
                生成时间：{{TIMESTAMP}}（CST）
              </div>
            </td>
          </tr>

        </table>
      </td>
    </tr>
  </table>
</body>
</html>
```

## 版式色值速查

| Section | 色条颜色 | 用途 |
|---|---|---|
| 01 今日要闻 | `#e74c3c` 红 | 新闻卡片 |
| 02 案例追踪 | `#3498db` 蓝 | 案例子板块 |
| 03 技术前沿 | `#9b59b6` 紫 | 技术卡片左边条 |
| 04 市场洞察 | `#27ae60` 绿 | 数据大卡背景 |
| 05 启发建议 | `#e67e22` 橙 | 建议卡片背景 |

## 关键样式参数

- 主容器宽度: `640px`
- 外部背景: `#f4f4f7`
- 卡片圆角: `8px`
- 主容器圆角: `12px`
- Header 渐变: `linear-gradient(90deg, #1a1a2e, #0f3460)`
- Footer 背景: `#111827`
- 正文字号: `12.5px`, 行高 `1.75`
- 标题字号: `14px`, 字重 `800`
- Section 标题字号: `16px`, 字重 `800`
- 数据大卡数字: `26px`, 字重 `900`, 颜色 `#14532d`
- 链接颜色: `#1d4ed8`
