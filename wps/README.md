# WPS 每日任务

入口：[WPS.py](WPS.py)。包含签到、任务、任务赠送次数的抽奖。没有独立的“只抽奖”命令；本合集未增加积分兑换或积分付费抽奖功能。积分和会员奖励取决于活动当天规则。

## 安装与定时

Python 3.10+，通知使用青龙面板提供的 `notify.py`。

```sh
python3 -m pip install -r wps/requirements.txt
```

仓库克隆到青龙脚本目录且目录名为 `qinglong-scripts` 时：

```sh
task qinglong-scripts/wps/WPS.py
```

Cron：`30 8 * * *`，北京时间每天 08:30。整理时原面板任务启用，配置了两个账号。

## 获取与配置 Cookie

登录 [WPS 账号中心](https://account.wps.cn/)，在浏览器开发者工具的 Network 页面刷新，复制发往该域名的已登录请求的 `Cookie` 请求头。保存完整字段，不要只截取 `uid`。

在青龙环境变量中新建 `WPS_TASK_CK`，每行一个账号，备注与完整 Cookie 用 `#` 分开：

```text
账号一#完整Cookie
账号二#完整Cookie
```

| 变量 | 用途 | 默认值 |
| --- | --- | --- |
| `WPS_TASK_CK` | 账号资料，必填 | 空 |
| `WPS_CONCURRENCY` | 账号并发数 | `3` |
| `WPS_DELAY_START` | 启动随机延时设置 | `0` |
| `WPS_PROXY_API` | 可选代理提取接口，直连时留空 | 空 |

## 已知情况

- 保留已部署版本的 Cookie 域限制修正，Cookie 只发送到 HTTPS 的 `.wps.cn` 域。
- 小程序签到的签名参数依赖第三方服务 `py.leishennb.icu`。Cookie 不随该请求发送，但该服务会收到签名业务参数；服务不可用会影响相应模块。
- 未集成可靠的 Cookie 自动续期。官方账号 SDK 的续期接口本次只返回到期提示，未验证出新的签到凭据。
- “完成1次PDF转换”和“完成1次合并文档”属于 `func_exp` 客户端功能任务，需要从 WPS Windows 客户端任务中心进入并完成实际操作。服务器脚本无法代替客户端回传完成结果：未完成时提示“待客户端完成”，不发送无效的普通完成或领奖请求；服务器返回待领奖状态后，脚本只领取奖励。此处理不改变其他任务、签到、抽奖、并发和代理逻辑。
- 脚本未注明可确认的上游仓库或许可证，来源说明见 [SOURCES.md](../SOURCES.md)。

网络直连和通知配置见 [仓库总览](../README.md#网络与通知)。
