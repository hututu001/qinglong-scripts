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

1. 在青龙终端克隆仓库。标准数据目录通常为 `/ql/data`；原生部署使用自己的 `QL_DATA_DIR`。

   ```sh
   cd "${QL_DATA_DIR:-/ql/data}/scripts"
   git clone https://github.com/hututu001/qinglong-scripts.git
   cd qinglong-scripts
   ```

2. 安装需要的项目依赖。全部 Python 项目可一次安装：

   ```sh
   python3 -m pip install -r requirements.txt
   npm --prefix kugou/api ci --omit=dev --no-audit --no-fund
   ```

   也可只安装对应目录的 `requirements.txt`。酷狗的 npm 命令仅在使用酷狗时需要，TeleAgent 无额外 npm 依赖。

3. 按对应项目 README，在青龙环境变量中填写账号资料、创建任务。`.env.example` 仅作占位示例，脚本不会自动读取 `.env`。

   ```sh
   task qinglong-scripts/wps/WPS.py
   task qinglong-scripts/tyqh/tyqh.py
   task qinglong-scripts/unicom/联通.py
   task qinglong-scripts/kugou/run-daily.sh
   task qinglong-scripts/kugou/run-login.sh
   task qinglong-scripts/teleagent/teleagent-keepalive.js
   ```

   每行对应一个独立任务。命令中的仓库目录名按实际路径替换。扫码任务手动运行，联通与 TeleAgent 配好账号后再启用。

## 网络与通知

仓库本身不能把海外服务器变成 CN 出口。需要国内出口的活动，应部署在已有 CN 出口的机器上；可在相关青龙任务的“前置命令”中清除进程代理：

```sh
export HTTP_PROXY="" HTTPS_PROXY="" ALL_PROXY="" http_proxy="" https_proxy="" all_proxy="" WPS_PROXY_API="" UNICOM_PROXY_API="" KUGOU_HTTP_PROXY="" NO_PROXY="*" no_proxy="*"
```

这只控制该任务的代理变量，不改变服务器其他服务的网络设置，也不改变系统路由。

通知使用青龙面板配置的通知渠道。`notify.py` 和 `sendNotify.js` 由青龙提供，本合集不携带个人修改过的通知文件、通知密钥或面板配置。

## 来源与验证

原作者、来源、许可证与合集适配差异见 [SOURCES.md](SOURCES.md)。未为全部文件统一指定新的许可证；保留酷狗 API 原有的 [MIT 许可证](kugou/api/LICENSE)。

仓库不包含实际账号 Cookie、Token、wid、手机号、面板数据库、日志或服务端登录文件。上传前完成实际凭据比对、Python / JavaScript / Shell 语法检查，以及不带账号的酷狗本地 API 启动检查；未运行签到、抽奖、兑换或云实例启动来测试。
