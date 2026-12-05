# 青龙脚本合集

按项目整理的个人青龙脚本合集。源码基线为 2026-12-05 的部署版本，保留原作者注释与现有业务逻辑。每个项目目录都有脚本、配置说明和所需依赖。

## 目录

```text
qinglong-scripts/
├── README.md                 # 总览与安装方法
├── SOURCES.md                # 来源、作者与许可证说明
├── .env.example              # 全部项目的环境变量占位示例
├── requirements.txt          # 三个 Python 项目的依赖入口
├── wps/
│   ├── WPS.py
│   ├── README.md
│   └── requirements.txt
├── tyqh/
│   ├── tyqh.py
│   ├── README.md
│   └── requirements.txt
├── unicom/
│   ├── 联通.py
│   ├── README.md
│   └── requirements.txt
├── kugou/
│   ├── run-daily.sh           # 青龙每日任务入口
│   ├── run-login.sh           # 手动扫码登录入口
│   ├── main.js
│   ├── qrcodeLogin.js
│   ├── api/                   # 本地 API、依赖清单与原许可证
│   ├── utils/
│   ├── data/userinfo.example.json
│   └── README.md
└── teleagent/
    ├── teleagent-keepalive.js
    └── README.md
```

## 项目与定时

共 **5 个项目、6 个任务**。下表为整理时的个人面板状态：3 个任务启用，3 个停用；不会在拉取仓库后自动生效。时间均为北京时间。

| 项目 / 任务 | 说明 | Cron | 整理时状态 |
| --- | --- | --- | --- |
| 酷狗每日签到 | [配置与运行](kugou/README.md) | `15 7 * * *` | 启用 |
| 酷狗扫码登录 | [登录方法](kugou/README.md#配置账号) | 手动运行 | 停用定时，按需登录 |
| WPS 每日任务 | [Cookie 与多账号](wps/README.md) | `30 8 * * *` | 启用 |
| 统一茄皇 | [wid 获取与配置](tyqh/README.md) | `0 7,12,18 * * *` | 启用 |
| 中国联通 | [Token 与任务配置](unicom/README.md) | `0 7,20 * * *` | 停用，未配置有效账号 |
| TeleAgent 状态看护 | [Token 与实例配置](teleagent/README.md) | `*/5 * * * *` | 停用 |

酷狗 `api/` 下的模块是运行依赖，不代表数百个独立签到任务。

## 安装到青龙

环境：Linux、Python 3.10+、Node.js 18+、npm，以及青龙自带通知模块。

### 青龙面板订阅（推荐）

本仓库可直接作为**公开仓库**订阅。青龙面板 → **订阅管理 → 新建订阅**，按下表填写：

| 字段 | 填写内容 |
| --- | --- |
| 名称 | `青龙脚本合集` |
| 类型 | `公开仓库` |
| 链接 | `https://github.com/hututu001/qinglong-scripts.git` |
| 分支 | `main` |
| 定时类型 / 定时规则 | `crontab` / `0 6 * * *`（面板时区每天 06:00 拉取，可自行调整） |
| 白名单 | 复制下方正则，只匹配 6 个任务入口 |
| 黑名单 | 留空 |
| 依赖文件 | `.`（同步所有符合文件后缀的文件，包括酷狗 API 和依赖清单） |
| 文件后缀 | `py js sh json txt md ts`（空格分隔，不带点） |
| 自动添加任务 / 自动删除任务 | 两项均关闭 |
| 代理 | 能直连 GitHub 就留空；否则只在此填青龙服务器能访问的拉取代理 |

白名单（整行复制）：

```text
^(wps/WPS\.py|tyqh/tyqh\.py|unicom/联通\.py|kugou/run-(daily|login)\.sh|teleagent/teleagent-keepalive\.js)$
```

保存后点一次**运行**，在订阅日志确认拉取成功。此配置会保留各项目目录，只更新脚本和配套文件，不自动增删业务任务。订阅的 Cron 只决定**何时拉取仓库**，不决定签到或看护时间。已部署的任务不会自动切换到订阅目录；如果要迁移，修改原任务的命令，不要再建一份同名业务任务。

### 青龙终端拉取命令

也可在青龙运行环境的终端（Docker 部署则在容器内）执行一次。此命令只拉取文件，不会在「订阅管理」里创建定时订阅：

```sh
ql repo 'https://github.com/hututu001/qinglong-scripts.git' \
  '^(wps/WPS\.py|tyqh/tyqh\.py|unicom/联通\.py|kugou/run-(daily|login)\.sh|teleagent/teleagent-keepalive\.js)$' \
  '' '.' 'main' 'py js sh json txt md ts' '' 'false' 'false'
```

### 首次拉取后：安装依赖并配置任务

1. 订阅和 `ql repo` 都会将脚本放在青龙数据目录下的 `scripts/hututu001_qinglong-scripts_main/`。在青龙运行环境中安装所需依赖；「依赖文件」只同步文件，不会执行 `pip` 或 `npm`。

   ```sh
   cd "${QL_DATA_DIR:-/ql/data}/scripts/hututu001_qinglong-scripts_main"
   python3 -m pip install -r requirements.txt
   npm --prefix kugou/api ci --omit=dev --no-audit --no-fund
   ```

   也可只安装对应目录的 `requirements.txt`。酷狗的 npm 命令仅在使用酷狗时需要，TeleAgent 无额外 npm 依赖。

2. 按[项目与定时](#项目与定时)中的说明配置青龙环境变量，然后为需要的项目添加定时任务。下面每行对应一个独立任务，“命令”和 Cron 分开填写。

   ```sh
   task hututu001_qinglong-scripts_main/wps/WPS.py
   task hututu001_qinglong-scripts_main/tyqh/tyqh.py
   task hututu001_qinglong-scripts_main/unicom/联通.py
   task hututu001_qinglong-scripts_main/kugou/run-daily.sh
   task hututu001_qinglong-scripts_main/kugou/run-login.sh
   task hututu001_qinglong-scripts_main/teleagent/teleagent-keepalive.js
   ```

   酷狗扫码登录按需在青龙终端执行，不必创建定时任务。联通和 TeleAgent 配好账号后再启用。仓库里的 `.env.example` 仅供参考，脚本不会自动读取 `.env`。

### 不用订阅：手动克隆

```sh
cd "${QL_DATA_DIR:-/ql/data}/scripts"
git clone https://github.com/hututu001/qinglong-scripts.git
cd qinglong-scripts
```

在克隆目录里用同样的 `pip` / `npm` 命令安装依赖，任务命令中的 `hututu001_qinglong-scripts_main/` 改成 `qinglong-scripts/`。此方式需自行更新仓库，不受面板订阅调度。

## 网络与通知

仓库本身不能把海外服务器变成 CN 出口。需要国内出口的活动，应部署在已有 CN 出口的机器上；可在相关青龙任务的“前置命令”中清除进程代理：

```sh
export HTTP_PROXY="" HTTPS_PROXY="" ALL_PROXY="" http_proxy="" https_proxy="" all_proxy="" WPS_PROXY_API="" UNICOM_PROXY_API="" KUGOU_HTTP_PROXY="" NO_PROXY="*" no_proxy="*"
```

这只控制该任务的代理变量，不改变服务器其他服务的网络设置，也不改变系统路由。订阅页的“代理”只用于拉取仓库；需要 CN 出口的业务任务仍按自己的网络配置运行。

通知使用青龙面板配置的通知渠道。`notify.py` 和 `sendNotify.js` 由青龙提供，本合集不携带个人修改过的通知文件、通知密钥或面板配置。

## 来源与验证

原作者、来源、许可证与合集适配差异见 [SOURCES.md](SOURCES.md)。未为全部文件统一指定新的许可证；保留酷狗 API 原有的 [MIT 许可证](kugou/api/LICENSE)。

仓库不包含实际账号 Cookie、Token、wid、手机号、面板数据库、日志或服务端登录文件。上传前完成实际凭据比对、Python / JavaScript / Shell 语法检查，以及不带账号的酷狗本地 API 启动检查；未运行签到、抽奖、兑换或云实例启动来测试。
