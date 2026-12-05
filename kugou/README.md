# 酷狗签到与扫码登录

收录本地 API、登录、任务和工具模块。日常入口为 [run-daily.sh](run-daily.sh)，扫码入口为 [run-login.sh](run-login.sh)。来源见 [SOURCES.md](../SOURCES.md)。

## 安装与定时

需要 Linux、Node.js 18+、npm；每日任务推送需要 Python 3 和青龙通知模块。以下安装命令从仓库根目录执行：

```sh
npm --prefix kugou/api ci --omit=dev --no-audit --no-fund
```

每日任务：

```sh
task qinglong-scripts/kugou/run-daily.sh
```

Cron：`15 7 * * *`，北京时间每天 07:15。整理时原面板任务启用。

扫码任务：

```sh
task qinglong-scripts/kugou/run-login.sh
```

扫码登录只在需要时手动运行，不设置日常定时。命令中的 `qinglong-scripts` 替换为实际仓库目录名。

## 配置账号

1. 在青龙环境变量中设置 `APPEND_USER=是`、`NUMBER=1`。
2. 手动运行扫码任务，根据日志里的二维码图片数据，用酷狗 App 扫码并确认。
3. 登录资料自动写到 `kugou/data/userinfo.json`，之后运行每日任务即可。增加账号时再次运行扫码登录。

本地文件示例为 [data/userinfo.example.json](data/userinfo.example.json)，其中只有占位值，不能直接用于登录。实际账号文件不会提交到仓库。

| 变量 | 用途 |
| --- | --- |
| `APPEND_USER` | `是` 表示追加账号；已有账号则更新登录信息 |
| `NUMBER` | 每次扫码账号数，默认 `1` |
| `USERINFO_FILE` | 可选，指定账号文件绝对路径 |
| `USERINFO` | 可选，直接提供账号 JSON；青龙推荐使用本地文件 |
| `KUGOU_HTTP_PROXY` | 可选出网代理；留空使用直连 |

如果设置了 `USERINFO`，脚本优先读取它；扫码或轮换不会覆盖青龙中原来的同名环境变量，后续仍可能读到旧值。因此青龙默认使用本地文件，无需配置 GitHub PAT。

## 运行行为

- 每日任务临时启动本地 `127.0.0.1:3000` API，扫码和签到避免同时运行。
- 保留原脚本周日刷新酷狗 Token 的逻辑，这与 WPS Cookie 续期不同。
- `KUGOU_HTTP_PROXY` 留空时，Shell 入口清除常见代理变量后直接连接；显式填写时使用该代理，本地 API 始终绕过代理。
- 通知沿用青龙面板配置，不携带个人通知密钥。
- 收录时语法检查通过，本地 API 可启动；奖励是否可领以活动实时结果为准。

API 原有 [MIT 许可证](api/LICENSE) 与版权声明保留。
