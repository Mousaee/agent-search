# Cookie 配置指南

需要 Cookie 的平台（Twitter、小红书等），统一使用 Chrome 插件导出。

## 通用流程

1. 在浏览器登录对应平台
2. 安装 [Cookie-Editor](https://chromewebstore.google.com/detail/cookie-editor/hlkenndednhfkekhgcdicdfddnkalmdm) Chrome 插件
3. 点击插件图标 → Export → Header String
4. 把导出的字符串配置到对应工具

## Twitter/X

需要两个值：`auth_token` 和 `ct0`

```bash
# 从 Cookie-Editor 导出的 Header String 中找到这两个值
# 设置环境变量
export AUTH_TOKEN="你的auth_token值"
export CT0="你的ct0值"

# 测试
bird search "test" --json -n 1
```

建议写入 shell 配置文件（`~/.zshrc` 或 `~/.bashrc`）持久化。

## 小红书

小红书通过 Docker MCP 服务访问，Cookie 在 MCP 服务内管理：

```bash
# 启动服务后扫码登录
docker run -d --name xiaohongshu-mcp -p 18060:18060 xpzouying/xiaohongshu-mcp
```

## ⚠️ 安全提醒

- **务必使用专用小号**，不要用主账号
- Cookie 等同于完整登录权限，泄露 = 账号被盗
- 不要把 Cookie 提交到 Git 仓库
- 定期更换 Cookie（平台可能会过期）
