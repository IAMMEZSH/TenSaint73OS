#!/data/data/com.termux/files/usr/bin/bash
# TenSaint73OS · 启动本机服务
# 重要: 全球隧道没有命令行开启方式。只有唯一最高管理员登录后,
# 在 网络矩阵 → 隧道控制 中再次输入最高管理员密码, 才能在本进程内开启 cloudflared。
set -e
cd "$(dirname "$0")"

PORT="${TS_PORT:-7373}"

# 最高管理员只能来自 .tsowner 导入; 公开包不含任何管理员凭据或引导口令。
if [ ! -f ./data/auth.json ]; then
  echo "[!] 尚未导入最高管理员身份: 请先完全退出程序, 运行 sh owner/import-owner-key.sh 导入 .tsowner。"
  exit 1
fi

command -v node >/dev/null 2>&1 || { echo "[!] 缺少 node: pkg install nodejs-lts"; exit 1; }
termux-wake-lock 2>/dev/null || echo "[!] 拿不到 wakelock (非 Termux 环境?), 请手动关闭 Termux 的电池优化。"

echo "[i] 正在启动 TenSaint73OS 本机服务 (端口 ${PORT})。"
echo "[i] 全球隧道仅限唯一最高管理员在网页内开启: 登录 → 网络矩阵 → 隧道控制 → 输入最高管理员密码。"
echo "[i] 本脚本不会启动 cloudflared, 也不接受任何环境变量或文件伪造的隧道地址。"

TS_PORT="$PORT" node server.js
