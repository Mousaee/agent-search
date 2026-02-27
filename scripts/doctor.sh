#!/bin/zsh
# agent-search doctor — 检测所有搜索和平台访问能力
# Usage: zsh doctor.sh [--json]

JSON_MODE=false
[[ "${1:-}" == "--json" ]] && JSON_MODE=true

# 加载 nvm（如果存在）
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

typeset -A RES_STATUS RES_MSG
PLATFORMS=(web youtube github twitter reddit linkedin rss xiaohongshu douyin)
ok_count=0
warn_count=0
off_count=0
total=0

record() {
    local name=$1 st=$2 msg=$3
    RES_STATUS[$name]=$st
    RES_MSG[$name]=$msg
    ((total++))
    case $st in
        ok)   ((ok_count++)) ;;
        warn) ((warn_count++)) ;;
        *)    ((off_count++)) ;;
    esac
}

# ── Web (Jina Reader) ──
jina_ok=false
code=$(curl -s -o /dev/null -w "%{http_code}" -m 5 "https://r.jina.ai/" 2>/dev/null || echo "000")
if [[ "$code" =~ ^(200|301|302)$ ]]; then
    record web ok "Jina Reader 可用"
    jina_ok=true
else
    record web warn "Jina Reader 不可达（HTTP $code）"
fi

# ── YouTube / B站 (yt-dlp) ──
if command -v yt-dlp &>/dev/null; then
    ver=$(yt-dlp --version 2>/dev/null)
    record youtube ok "yt-dlp $ver"
else
    record youtube off "yt-dlp 未安装（pip install yt-dlp）"
fi

# ── GitHub (gh CLI) ──
if command -v gh &>/dev/null; then
    if gh auth status &>/dev/null; then
        record github ok "gh CLI 已认证"
    else
        record github warn "gh CLI 已装但未登录（gh auth login）"
    fi
else
    record github off "gh CLI 未安装（brew install gh）"
fi

# ── Twitter (bird CLI) ──
if command -v bird &>/dev/null; then
    ver=$(bird --version 2>/dev/null | head -1)
    if [[ -n "${AUTH_TOKEN:-}" && -n "${CT0:-}" ]]; then
        record twitter ok "bird $ver + Cookie 已配置"
    else
        record twitter warn "bird $ver 已装，未配置 Cookie（export AUTH_TOKEN / CT0）"
    fi
else
    record twitter off "bird CLI 未安装（npm install -g @steipete/bird）"
fi

# ── Reddit (curl JSON API) ──
code=$(curl -s -o /dev/null -w "%{http_code}" -m 5 \
    "https://www.reddit.com/r/test.json?limit=1" \
    -H "User-Agent: agent-search/1.0" 2>/dev/null || echo "000")
if [[ "$code" == "200" ]]; then
    record reddit ok "JSON API 可直接访问"
elif [[ "$code" == "403" || "$code" == "429" ]]; then
    record reddit warn "被封锁（HTTP $code），需要代理"
else
    record reddit warn "连接异常（HTTP $code），可能需要代理"
fi

# ── LinkedIn (Jina Reader) ──
if $jina_ok; then
    record linkedin ok "Jina Reader 可用"
else
    record linkedin warn "Jina Reader 不可达"
fi

# ── RSS (feedparser) ──
if python3 -c "import feedparser" 2>/dev/null; then
    record rss ok "feedparser 可用"
else
    record rss off "feedparser 未安装（pip install feedparser）"
fi

# ── 小红书 (mcporter + xiaohongshu-mcp) ──
if ! command -v mcporter &>/dev/null; then
    record xiaohongshu off "未安装（需要 mcporter + Docker）"
elif mcporter config list 2>/dev/null | grep -qi "xiaohongshu"; then
    record xiaohongshu ok "MCP 已配置"
else
    record xiaohongshu off "mcporter 已装但 MCP 未配置"
fi

# ── 抖音 (mcporter + douyin-mcp) ──
if ! command -v mcporter &>/dev/null; then
    record douyin off "未安装（需要 mcporter + MCP server）"
elif mcporter config list 2>/dev/null | grep -qi "douyin"; then
    record douyin ok "MCP 已配置"
else
    record douyin off "mcporter 已装但 MCP 未配置"
fi

# ── 输出 ──
if $JSON_MODE; then
    echo "{"
    first=true
    for name in $PLATFORMS; do
        $first || echo ","
        first=false
        printf '  "%s": {"status": "%s", "message": "%s"}' "$name" "${RES_STATUS[$name]}" "${RES_MSG[$name]}"
    done
    echo ""
    echo "}"
else
    echo "🔍 Agent Search 状态"
    echo "========================================"
    echo ""
    for name in $PLATFORMS; do
        local st=${RES_STATUS[$name]}
        local msg=${RES_MSG[$name]}
        case $st in
            ok)   printf "  ✅ %-14s — %s\n" "$name" "$msg" ;;
            warn) printf "  ⚠️  %-14s — %s\n" "$name" "$msg" ;;
            *)    printf "  ⬜ %-14s — %s\n" "$name" "$msg" ;;
        esac
    done
    echo ""
    echo "状态：$ok_count/$total 可用，$warn_count 警告，$off_count 未启用"
    echo ""
    echo "详细配置见 skills/ 目录下各 SKILL.md"
fi
