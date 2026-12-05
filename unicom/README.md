# 中国联通

入口：[联通.py](联通.py)。原文件注明作者 `YaoHuo8648`，包含首页签到、阅读、云盘、沃云手机及区域活动等模块。高级配置与模块开关见脚本头部和配置区域。

## 安装与定时

Python 3.10+，通知使用青龙面板提供的 `notify.py`。

```sh
python3 -m pip install -r unicom/requirements.txt
task qinglong-scripts/unicom/联通.py
```

命令中的 `qinglong-scripts` 替换为实际仓库目录名。Cron：`0 7,20 * * *`，北京时间每天 07:00、20:00。

整理时原面板任务停用，尚未配置有效联通账号。收录源码不代表各项活动已经实测可用。

## Token 与变量

环境变量名：`chinaUnicomCookie`。推荐值为：

```text
YOUR_TOKEN#YOUR_APP_ID
```

多账号用 `&` 或换行分隔。Token 和 AppId 需从本人已登录的联通客户端请求中获取，不能填成普通网页登录 Cookie；账号密码登录方式已失效。已有未过期本地 Token 缓存时也兼容脚本说明中的其他输入格式。

初次配置可设置 `UNICOM_TEST_MODE=query`，仅查询资产。`UNICOM_PROXY_API` 直连时留空。

## 活动与本地数据

当前版本包含会修改云盘内容的活动，例如上传临时图片、生成内容与清理临时照片；按自己的需要检查业务配置再启用完整任务。

`unicom_token_cache.json`、`unicom_prize_cache.json` 和 `face_images/` 为个人运行数据，已在仓库忽略规则中排除。

网络、通知配置见 [仓库总览](../README.md#网络与通知)，原作者和许可证情况见 [SOURCES.md](../SOURCES.md)。
