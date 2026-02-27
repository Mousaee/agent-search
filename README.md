# Agent Search 🔍

给你的 AI Agent 装上搜索和信息采集能力。

不是框架，不是 SDK——是一套经过实战验证的 **Skills + 策略 + 检测工具**，让任何能跑命令行的 Agent 立刻获得多平台搜索能力。

## 它解决什么问题

AI Agent 能写代码、改文档，但让它去网上找信息就抓瞎：

- 搜索质量差——只会用一个引擎，结果不够深入
- 网页抓不到——JS 渲染、登录墙、反爬，一层层卡住
- 平台进不去——Twitter 要付费 API、Reddit 封 IP、小红书要登录
- 不知道用什么工具——每个平台都有自己的门槛

Agent Search 把这些问题打包解决：

```
给 Agent 发一句话：帮我安装搜索能力
→ 读 SKILL.md → 知道该调什么工具 → 自动搜索
```

## 三个核心能力

### 1. 🌐 Internet Reach — 多平台访问

12+ 平台的访问方案，每个都选了免费、开源的上游工具：

| 平台 | 工具 | 配置 |
|------|------|------|
| 🌐 任意网页 | Jina Reader / web_fetch | 零配置 |
| 📺 YouTube / B站 | yt-dlp | 零配置 |
| 📦 GitHub | gh CLI | 零配置（登录后） |
| 🐦 Twitter/X | bird CLI | 需要 Cookie |
| 📖 Reddit | curl JSON API | 零配置（服务器需代理） |
| 💼 LinkedIn | Jina Reader | 零配置 |
| 🏢 Boss直聘 | Jina Reader | 零配置 |
| 📕 小红书 | xiaohongshu-mcp | 需要 Docker |
| 🎵 抖音 | douyin-mcp | 需要 MCP |
| 📡 RSS | feedparser | 零配置 |

### 2. 🧠 Smart Fetch — 四层降级抓取

不是所有网页都能一把抓下来。Smart Fetch 自动尝试四种方式，逐层降级：

```
Layer 1: web_fetch（最快，静态页面）
    ↓ 失败
Layer 2: Jina Reader（JS 渲染）
    ↓ 失败
Layer 3: Browser Snapshot（需要登录态）
    ↓ 失败
Layer 4: Browser Full Render（最后手段）
```

内置域名路由表，已知需要登录的站点直接跳到对应层级。

### 3. 🔍 Search Strategy — 多引擎搜索策略

不同类型的问题用不同的搜索引擎：

| 查询类型 | 推荐引擎 |
|----------|---------|
| 中文技术 | 百度 + 掘金 + CSDN |
| 英文技术 | Bing + DuckDuckGo |
| GitHub 项目 | Bing + DuckDuckGo |
| 商业/公司 | 百度 > Google > Bing |
| 口碑舆情 | 百度（site:zhihu.com） |
| 深度分析 | Claude Code / GPT 深度搜索 |

## 快速开始

### 方式一：作为 Agent Skill 安装

把 `skills/` 目录复制到你的 Agent workspace：

```bash
# OpenClaw
cp -r skills/* ~/.openclaw/workspace/skills/

# 或者任何支持 SKILL.md 的 Agent 框架
cp -r skills/* /your/agent/skills/
```

Agent 读了 SKILL.md 后就知道该怎么搜索了。

### 方式二：只用检测脚本

```bash
# 检测你的环境有哪些搜索能力可用
zsh scripts/doctor.sh

# JSON 格式输出（方便 Agent 解析）
zsh scripts/doctor.sh --json
```

### 方式三：手动安装上游工具

```bash
# Twitter 搜索
npm install -g @steipete/bird

# YouTube / B站 字幕
pip install yt-dlp

# GitHub
brew install gh  # macOS
# 或 apt install gh  # Linux

# RSS
pip install feedparser
```

## 目录结构

```
agent-search/
├── README.md
├── LICENSE
├── scripts/
│   └── doctor.sh          # 一键检测所有平台可用性
├── skills/
│   ├── internet-reach/     # 多平台访问能力
│   │   └── SKILL.md
│   ├── smart-fetch/        # 四层降级网页抓取
│   │   └── SKILL.md
│   └── search-strategy/    # 多引擎搜索策略
│       └── SKILL.md
└── docs/
    ├── cookie-setup.md     # Cookie 配置指南
    └── platform-notes.md   # 各平台注意事项
```

## 兼容性

任何能跑命令行的 AI Agent 都能用：
- OpenClaw ✅
- Claude Code ✅
- Cursor ✅
- Windsurf ✅
- Codex CLI ✅

## 设计理念

**脚手架，不是框架。** 装完后 Agent 直接调上游工具，不经过包装层。不满意某个工具？换掉就行。

**实战验证。** 每个策略都是在日常使用中踩坑后沉淀的，不是纸上谈兵。

**渐进式。** 零配置就能用基础能力，按需解锁高级平台。

## 安全提醒

- Cookie 登录的平台（Twitter、小红书）存在封号风险，务必用**专用小号**
- Cookie 只存本地，不上传不外传
- 所有上游工具都是开源项目，代码可审查

## 致谢

灵感来自 [Agent Reach](https://github.com/Panniantong/Agent-Reach)，在其基础上做了精简和实战优化。

## License

MIT
