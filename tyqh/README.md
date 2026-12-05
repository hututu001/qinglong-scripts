# 统一茄皇

入口：[tyqh.py](tyqh.py)。原文件注明作者 `YaoHuo8648`，包含登录、活动开卡、签到、浏览分享、好友能量和浇水。保留原脚本默认邀请逻辑。

## 安装与定时

Python 3.10+，通知使用青龙面板提供的 `notify.py`。

```sh
python3 -m pip install -r tyqh/requirements.txt
task qinglong-scripts/tyqh/tyqh.py
```

命令中的 `qinglong-scripts` 替换为青龙内实际的仓库目录名。Cron：`0 7,12,18 * * *`，北京时间每天 07:00、12:00、18:00。整理时原面板任务启用。

## 获取 wid

打开微信小程序“统一梦时代”，进入个人信息页，查看“客户编号”，即此脚本使用的 `wid`。不用把手机号、昵称或页面截图当作变量值。

在青龙环境变量中添加 `TYQH`，通常只需填：

```text
YOUR_WID
```

多账号用 `&` 分隔：

```text
YOUR_WID_1&YOUR_WID_2
```

也支持 `wid@手机号` 和 `wid@openId@手机号`。手机号与 openId 可选。

## 可选变量

| 变量 | 用途 |
| --- | --- |
| `TYQH_OPENID_MAP` | 按 wid 指定 openId |
| `TYQH_TOKEN_MAP` | 按 wid 提供预设 Token，通常不必填 |
| `TYQH_UA` | 自定义 User-Agent |

映射格式为 `wid:value` 或 `wid=value`，多条用 `&`、逗号、分号或换行分开。预设 Token 需从本人小程序的已登录请求取得，不能用客户编号代替。

网络和通知配置见 [仓库总览](../README.md#网络与通知)。原作者和许可证情况见 [SOURCES.md](../SOURCES.md)。
