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
exec npm run qrcodeLogin
