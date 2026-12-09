<p align="center"><img src="docs/brand/app-icon.png" width="112" alt="一瞬"></p>

# 一瞬 · YiShun

一瞬是用 SwiftUI 开发的第三方抖音短视频客户端，支持 iPhone、iPhone Duo 和 iPad。

在设置的「关于」区域手动检查[正式版本](https://github.com/JasonNF/YiShun/releases)。使用未签名 IPA 时需自行签名。遇到问题可在 [GitHub Issues](https://github.com/JasonNF/YiShun/issues) 反馈。

## 功能

**看视频**
- 推荐 / 关注 / 直播，整页上下滑；**秒开**（先播上次缓存的视频）+ 后台**预缓存**后面若干条
- 四种界面，「更多 → 设置 → 界面模式」切换：**默认 / 简洁 / 极简**（极简只剩视频，进度画在右侧圆形入口外圈），以及 iPhone Duo 可选的**经典**布局（iOS 27.1+，[说明](docs/classic-duo-layout.md)）。四种界面共用同一套交互，维护规矩见 [docs/ui-modes.md](docs/ui-modes.md)
- 横滑快进快退（带预览）、双击点赞、长按加速、倍速选档、自动连播、后台播放与锁屏控制
- 实时环境光：视频没铺满时四周跟随画面颜色，黑底，亮 / 中 / 暗 / 很暗 / 关五档
- 折叠屏：半折叠按折痕分屏（视频 / 评论）、横屏搜索左右分栏；自动铺满可关
- `#话题` 点击直接搜索；推荐页可按标签屏蔽不想看的内容

**互动**（需在 App 内登录抖音）
- 点赞、收藏、评论 / 回复（表情、@ 用户、配图）、弹幕显示与发送
- 消息中心与私信、原生「分享给」好友
- 直播：原生播放（VLC 解 HEVC）、直播间聊天与发言、关注主播开播条、画质选档

**我的**
- 搜索（联想词、热搜、历史）、喜欢 / 收藏 / 观看历史 / 稍后再看、作者主页与作品列表
- 保存视频 / 图集到相册

## 首次使用：登录抖音

没登录时点「我的」会自动弹出 App 内登录页（也可以在「我的」点「去登录」）。**只有一台手机请用「验证码登录」**：输入手机号 → 获取验证码 → 登录。「扫码登录」必须拿**另一台**已登录抖音的手机对着屏幕扫，截图后在抖音里从相册选图扫是不认的。登录后推荐流按你的账号个性化，点赞、收藏、评论、弹幕会同步到你的抖音账号。

不登录也能看推荐、搜索、直播。登录信息只保存在手机本地，不经过任何第三方服务器。

## 已知限制

- **搜索只有第一页**：抖音网页接口翻第二页会被安全 SDK 拦下，目前没有办法翻页。
- **图文作品偶尔没有背景音乐**。
- **经典布局**只在 iOS 27.1 及以上显示，仅针对 iPhone Duo 适配；iPad、画中画尚未完整实测。
- 抖音风控时可能要去「网页版」过一下验证；抖音网页接口改版时需要跟着更新。

## 本地构建

使用 Xcode 打开工程。首次构建前在仓库根目录准备依赖，修改工程配置后用 XcodeGen 从 `project.yml` 重新生成工程。

```sh
bash scripts/fetch-vlckit.sh
xcodebuild -project YiShun.xcodeproj -scheme YiShun -configuration Debug -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

## 打包

用 Xcode 构建 Release 真机版本后，指定生成的应用和空输出目录。脚本会检查 arm64 架构，生成未签名 IPA 和本地校验文件。

```sh
python3 scripts/package_unsigned.py /path/to/YiShun.app build/ipa
```

## 隐私与许可

本项目与内容平台无隶属关系，视频和图文版权归相应权利人所有。请遵守平台协议，使用自己的账号访问有权使用的内容。

[隐私说明](PRIVACY.md) · [MIT](LICENSE) · [来源与致谢](NOTICE)
