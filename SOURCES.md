# 来源与整理范围

整理基线：2026-12-05 个人青龙部署版本。此仓库是现有脚本的合集，不将第三方业务代码标记为原创，也不为全部文件统一指定新的开源许可证。

| 内容 | 来源 | 本次整理 |
| --- | --- | --- |
| `wps/WPS.py` | 用户提供的 WPS 脚本；原文件未注明可确认的上游仓库或许可证 | 与已部署版本一致，包含此前已部署的 Cookie 域限制修正 |
| `tyqh/tyqh.py` | 原文件注明 `From: YaoHuo8648`；未附可确认的上游仓库或许可证 | 与已部署版本一致，保留作者、注释和默认邀请行为 |
| `unicom/联通.py` | 原文件注明 `From: YaoHuo8648`；未附可确认的上游仓库或许可证 | 与已部署版本一致，保留作者与业务配置 |
| `kugou/` | 个人维护的 [kgcheckin-ql-docker](https://github.com/hututu001/kgcheckin-ql-docker) 部署版本 | 收录 API、任务、登录和工具源码；增加可移动目录的青龙 Shell 入口 |
| `kugou/api/` | [MakcRe/KuGouMusicApi](https://github.com/MakcRe/KuGouMusicApi) 及个人部署中的修改 | 保留原 MIT 许可证与版权声明 |
| `teleagent/teleagent-keepalive.js` | [teleagent-qinglong-keepalive](https://github.com/hututu001/teleagent-qinglong-keepalive) 部署版本；MIT，Copyright (c) 2026 mojed123 | 保留 [原许可证](teleagent/LICENSE)，将通知模块绝对路径改为青龙原生通知 API / 数据目录，不收录原服务器凭据加载入口 |
| README、环境变量示例与 Shell 入口 | 本次合集整理 | 说明安装、定时、配置、当前启用状态与已知限制 |

未收录面板自带示例、个人通知配置、实际登录信息、运行缓存、面板导出文件、依赖安装目录和历史测试脚本。

酷狗原项目亦致谢 `itfw` 和 `klaas8` 对二维码显示和自动写入 Secrets 的贡献；现有登录代码保留兼容 Secrets 的实现，青龙默认使用本地账号文件。
