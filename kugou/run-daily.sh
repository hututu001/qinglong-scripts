#!/bin/sh
BASE_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd) || exit 1
cd "$BASE_DIR" || exit 1

unset http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY
export NO_PROXY="*" no_proxy="*"
if [ -n "${KUGOU_HTTP_PROXY:-}" ]; then
  export http_proxy="$KUGOU_HTTP_PROXY" https_proxy="$KUGOU_HTTP_PROXY"
  export HTTP_PROXY="$KUGOU_HTTP_PROXY" HTTPS_PROXY="$KUGOU_HTTP_PROXY"
  export NO_PROXY="localhost,127.0.0.1,::1" no_proxy="localhost,127.0.0.1,::1"
fi

umask 077
TMP_LOG=$(mktemp) || exit 1
trap 'rm -f "$TMP_LOG"' EXIT HUP INT TERM
npm run main > "$TMP_LOG" 2>&1
STATUS=$?
cat "$TMP_LOG"

QL_DATA=${QL_DATA_DIR:-/ql/data}
if [ -f "$QL_DATA/config/config.sh" ]; then
  . "$QL_DATA/config/config.sh"
fi
python3 - "$TMP_LOG" "$STATUS" "$QL_DATA" <<'PY'
from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(sys.argv[3]) / 'scripts'))
try:
    from notify import send
except ImportError:
    print('未找到青龙 notify.py，跳过通知')
else:
    text = Path(sys.argv[1]).read_text(encoding='utf-8', errors='replace')
    text = re.sub(r'\x1b\[[0-9;]*m', '', text)
    lines = [line.rstrip() for line in text.splitlines() if line.strip()]
    keywords = ('账号', '开始', '成功', '失败', '异常', '过期', '今日', '今天', 'VIP到期', '次数已用光', 'Error')
    merged = list(dict.fromkeys([line for line in lines if any(word in line for word in keywords)] + lines[-40:]))
    title = '酷狗每日签到：成功' if sys.argv[2] == '0' and 'Error' not in text and '领取异常' not in text else '酷狗每日签到：异常/需查看'
    send(title, '\n'.join(merged[-80:]) or '未捕获到日志内容')
PY
exit "$STATUS"
