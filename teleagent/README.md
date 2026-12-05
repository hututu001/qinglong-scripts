# TeleAgent 云电脑状态看护

入口：[teleagent-keepalive.js](teleagent-keepalive.js)。来源为已有独立项目 [teleagent-qinglong-keepalive](https://github.com/hututu001/teleagent-qinglong-keepalive) 的部署版本。

## 安装与定时

需要 Node.js 18+ 和青龙通知模块，没有额外 npm 依赖。

```sh
task qinglong-scripts/teleagent/teleagent-keepalive.js
```

命令中的 `qinglong-scripts` 替换为实际仓库目录名。Cron：`*/5 * * * *`。

整理时原面板任务停用；此脚本会查询状态，并按原逻辑启动实例，需要时再启用。

## 登录资料与变量

| 变量 | 用途 |
| --- | --- |
| `TELEAGENT_TOKEN` | 本人会话的 `operationToken` |
| `TELEAGENT_INSTANCE_ID` | 目标云电脑实例 ID |

Token 可从本人已登录的 TeleAgent 网页请求中取得；原脚本说明也支持使用“TeleAgent CK 抓取助手”获取。实例 ID 使用该账号自己的目标实例，不填显示名称。

单账号格式：

```text
备注#YOUR_OPERATION_TOKEN
```

`TELEAGENT_TOKEN` 支持多条用换行或 `&` 分隔；具体实例匹配行为沿用原脚本。

## 合集适配

原服务器的固定通知模块路径改为优先使用 `QLAPI.notify`；旧版本青龙从 `QL_DATA_DIR/scripts/sendNotify.js` 加载，默认数据目录为 `/ql/data`。

合集不携带原服务器的 `credentials.json` 或私有凭据加载入口。保留原项目的 [MIT 许可证](LICENSE) 与版权声明。通知和网络配置见 [仓库总览](../README.md#网络与通知)。
