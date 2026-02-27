# 各平台注意事项

## Twitter/X
- bird CLI 已标记 deprecated（v0.8.0），但功能仍可用
- 使用 Cookie 登录，存在封号风险
- 备选方案：Jina Reader 可读单条推文（无需 Cookie）
- bird 使用 Node.js 原生 fetch，不走 HTTP_PROXY 环境变量

## Reddit
- 本地电脑一般可直接访问
- 服务器/数据中心 IP 大概率被封（403）
- 搜索可通过 Exa 替代（免费语义搜索）
- JSON API 需要 User-Agent header，否则 429

## LinkedIn
- Jina Reader 可读公开 Profile 和公司页面
- 完整功能（搜索、详情）需要 linkedin-mcp
- LinkedIn 反爬较严，频繁访问会触发验证

## Boss直聘
- Jina Reader 可读职位详情页
- 完整功能（搜索、打招呼）需要 mcp-bosszp + Playwright + 扫码登录
- 维护成本较高，建议真正需要时再装

## 小红书
- 需要 Docker 运行 MCP 服务
- 首次使用需扫码登录
- 支持：阅读、搜索、发帖、评论、点赞
- 封号风险较高，务必用小号

## 抖音
- 无需登录即可解析视频
- 支持分享链接和直接链接
- 可获取无水印视频下载链接

## YouTube / B站
- yt-dlp 覆盖 1800+ 站点
- B站在服务器上可能需要代理
- 字幕提取支持多语言

## GitHub
- gh CLI 未认证：60 次/小时
- gh CLI 认证后：5000 次/小时
- 支持 repo/code/issue/PR 搜索
