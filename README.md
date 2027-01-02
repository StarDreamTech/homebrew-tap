# 星空系列 · Homebrew Tap

星空系列应用维护的 Homebrew 安装源。下方保留星笺的独立安装说明，星镜截图工具见「星镜 Starshot」一节。星笺提供本地剪贴历史与代码收藏，软件源码：[StarDreamTech/starclip](https://github.com/StarDreamTech/starclip)。

## 安装

需要已安装 [Homebrew](https://brew.sh/)，目前仅支持 **Apple Silicon Mac（M 系列芯片），macOS 11 或以上**。

```sh
brew install --cask stardreamtech/tap/starclip
```

Homebrew 如提示信任此第三方安装源，请先核对仓库为 `StarDreamTech/homebrew-tap` 和 Cask 内容。

当前提供 [v0.1.0-alpha.2 开发预览版](https://github.com/StarDreamTech/starclip/releases/tag/v0.1.0-alpha.2)，应用内版本号为 0.1.0。它只修复 alpha.1 的应用打包签名结构，功能保持早期版本，不包含仍在开发中的 0.2.0 新功能。下载文件固定 SHA-256 校验；这是星笺维护的自有 Tap，不代表 Homebrew 官方主仓收录。

该预览包的本地 ad-hoc 签名完整性已经验证，但没有 Apple Developer 签名与公证，macOS 可能阻止首次打开；Homebrew 安装不会绕过系统安全检查。请在确认来源后按 macOS 提示处理，或等待后续正式签名版本。

如果 `/Applications/Starclip.app` 已经存在，请不要用 `--force` 覆盖正在使用的版本，尤其不要用预览包降级打开新版数据。已有应用可继续使用，待更高版本发布后再迁移到 Homebrew 管理。

## 更新与卸载

维护者发布并更新此 Tap 后，退出星笺再执行：

```sh
brew update
brew upgrade --cask stardreamtech/tap/starclip
```

卸载程序：

```sh
brew uninstall --cask stardreamtech/tap/starclip
```

此 Cask 不设置删除数据的 `zap` 或卸载脚本。普通升级、卸载只管理应用文件；不会主动删除剪贴历史、偏好、自定义数据目录或备份。数据迁移能力取决于所安装的应用版本，勿跨版本降级。

## 维护安装描述

1. 先在软件仓库发布可公开下载、已核验的安装包，保留原有 Release 附件。
2. 更新 `Casks/starclip.rb` 的版本、固定下载地址、SHA-256 和预览说明；有新 CPU 架构时再加入对应产物。
3. 运行 `brew style --cask stardreamtech/tap/starclip`、`brew audit --cask --strict --online stardreamtech/tap/starclip` 和 `brew fetch --cask stardreamtech/tap/starclip`，核对实际安装内容。当前 alpha 发布会触发 online audit 的 GitHub prerelease 提示；如实记录，不把它改标为稳定版。
4. 提交并推送此仓库，用户执行 `brew update` 后获得新版本定义。

Tap 使用 MIT 许可证。软件本身的许可和功能范围以源代码仓库及对应版本发布说明为准。

## 星镜 Starshot

星镜是独立的本地截图、标注、敏感信息遮盖、置顶贴图和图片美化工具，不提供长期剪贴历史。源码：[StarDreamTech/starshot](https://github.com/StarDreamTech/starshot)。

提供 [v0.3.2](https://github.com/StarDreamTech/starshot/releases/tag/v0.3.2)，支持 **Apple Silicon Mac、macOS 12 Monterey 及以上**：

```sh
brew install --cask stardreamtech/tap/starshot
```

该包为 ad-hoc 签名，尚未 Apple 公证，首次启动可能受系统拦截；Cask 不绕过 quarantine 或系统安全检查。安装前请查看发布说明；已有手动安装的 `Starshot.app` 时，不要用 `--force` 覆盖，尤其不要降级打开较新版恢复点。

星镜支持应用内手动检查更新，因此 Cask 标记 `auto_updates true`。0.3.2 提供竖向/横向长截图、主动自动滚动、累计预览，以及托盘、快捷键设置与分享预览改进；长截图复杂页面和双平台完整原生采集仍待验收，具体限制见发布说明。截图后可在选区下方直接标注、复制、保存和贴图，需要时再打开完整编辑页。通过 Homebrew 升级时需包含 `--greedy`：

```sh
brew update
brew upgrade --cask --greedy stardreamtech/tap/starshot
brew uninstall --cask stardreamtech/tap/starshot
```

升级前保存或备份当前编辑并退出星镜。Cask 仅管理应用，没有卸载脚本或 `zap`，不主动删除本机恢复点。应用使用 MIT 许可，OCR模型保留自身许可与来源。当前Cask只含macOS包；Windows安装包见星镜Release。

## 星匣 StarVault

星匣保存和检索 AI 聊天记录，支持增量备份、按需复制图片/文件与 Skill 迁移，提供桌面端、CLI 和 MCP。软件源码：[StarDreamTech/starvault](https://github.com/StarDreamTech/starvault)。

```sh
brew install stardreamtech/tap/starvault          # CLI、MCP、Skill：macOS / Linux
brew install --cask stardreamtech/tap/starvault   # 桌面端：Apple Silicon macOS
```

如新版 Homebrew 提示未信任包，请先检查 Formula / Cask，再仅信任对应产品：

```sh
brew trust --formula stardreamtech/tap/starvault
brew trust --cask stardreamtech/tap/starvault
```

桌面 Cask 同时依赖 CLI 和 Python，应用内置后端代码与星匣图标。应用为 ad-hoc 签名，尚未 Apple 公证；安装说明以 [v0.1.3 Release](https://github.com/StarDreamTech/starvault/releases/tag/v0.1.3) 为准。卸载不删除聊天备份、图片或 Skill；软件代码仓库与用户的私有聊天备份仓库独立。已有手动安装的 `StarVault.app` 时，先保留副本并移出安装位置，再交给 Homebrew 管理。

星匣 0.1.3 将设置分类移到左侧，右侧内容独立滚动；“分享软件”提供中英文文案与六张产品介绍图，可复制文案/图片或保存 PNG。素材为固定原创示例，与本地聊天档案独立。

## 星盘 StarDash

[星盘 0.7.2](https://github.com/StarDreamTech/StarDash/releases/tag/v0.7.2) 在灵动岛收起时显示 CPU 和磁盘占用进度条、实时上下行网速。宽度足够时还显示 20 秒走势。展开后可查看最近一分钟的网速曲线、内存、存储和电池状态，使用定时防休眠，或一键新开终端运行命令。支持菜单栏收纳，可从面板图标旁打开标准菜单。0.7.2 修复收纳图标反复闪动。点击星盘临时展开，移开鼠标自动收起，点图钉可固定。需辅助功能授权。收起原图标仅在兼容的 macOS 27.0 至 27.3 上提供，可能影响通知中心，可单独关闭。安装包含应用和 `stardash` CLI，适用于 **Apple Silicon Mac，macOS 13 及以上**。

> 本版使用临时签名（ad-hoc），没有 Developer ID 签名，未经 Apple 公证。macOS 可能阻止首次启动。若已手动安装，请先退出星盘并保留旧版备份，避免强制覆盖。

```sh
brew install --cask stardreamtech/tap/stardash
open -a StarDash
```

若提示未信任，请先核对 [Cask](Casks/stardash.rb)，确认后运行 `brew trust --cask stardreamtech/tap/stardash` 再安装。首次运行快捷命令时，macOS 可能请求允许星盘控制“终端”。

星盘默认在启动时和运行期间每 24 小时检查一次更新，发现新版时灵动岛显示红点，点击面板里的更新按钮即可升级。仅在安装更高版本后自动重启，已是最新版时防休眠计时会继续。可在“更多”中关闭自动检查。

星盘支持系统、浅色和深色三档外观，灵动岛、悬浮窗和快捷命令编辑器同步切换。也可先退出星盘，运行 `brew update` 和 `brew upgrade --cask stardreamtech/tap/stardash` 升级。运行 `brew uninstall --cask stardreamtech/tap/stardash` 卸载，保留偏好设置和快捷命令。更多用法见[项目说明](https://github.com/StarDreamTech/StarDash)。

## 星藏 StarFolio

[星藏 0.10.1](https://github.com/StarDreamTech/StarFolio/releases/tag/v0.10.1) 在本机归档文章、论坛讨论、X 博主的公开帖子与可见回复。粘贴 X 主页、@账号、单帖或文章链接即可加入同一队列。支持收藏链接、导入本地媒体封面，按 X、公众号、抖音、知乎、B 站图标与文件夹组合筛选。书架可切换图文列表、紧凑列表和卡片网格，队列可按状态筛选和搜索。支持 Apple Silicon Mac 和 macOS 12 及以上。安装包含星藏桌面端和 `folio` 命令行。使用 ad-hoc 签名，未经 Apple 公证，首次启动可能受系统拦截。

```sh
brew install --cask stardreamtech/tap/starfolio
open -a StarFolio
```

若提示未信任，核对 [Cask](Casks/starfolio.rb) 后可运行 `brew trust --cask stardreamtech/tap/starfolio` 再安装。已有手动安装时请先退出并备份旧应用及书架，将旧应用移出安装位置。

在设置中可检查更新，发现新版后点击「更新并重启」。自动检查默认关闭。也可退出星藏后运行 `brew update` 和 `brew upgrade --cask stardreamtech/tap/starfolio`。普通卸载 `brew uninstall --cask stardreamtech/tap/starfolio` 保留书架。

## 星使 StarEnvoy

[星使](https://github.com/StarDreamTech/StarEnvoy) 用于筛选 BOSS 直聘和鱼泡直聘的岗位、管理沟通记录。两个平台可独立开关，BOSS 支持关键词搜索和网页推荐。支持 Apple Silicon Mac，应用采用临时签名，未经 Apple 公证，系统可能拦截首次启动。请先核对[发行说明](https://github.com/StarDreamTech/StarEnvoy/releases/latest)和 [Cask](Casks/starenvoy.rb)。下方命令仅信任并安装星使。

```sh
brew trust --cask stardreamtech/tap/starenvoy && brew install --cask stardreamtech/tap/starenvoy
open -a StarEnvoy
```

旧版 Homebrew 若不支持 `trust`，可单独执行 `brew install --cask stardreamtech/tap/starenvoy`。退出星使后可运行 `brew update` 和 `brew upgrade --cask stardreamtech/tap/starenvoy`。使用日常 Chrome 的用户可在星使里点「安装扩展」找到内置扩展，升级后打开新版并在 Chrome 重新加载扩展。卸载 `brew uninstall --cask stardreamtech/tap/starenvoy` 会保留用户数据。

Windows 用户可直接[下载最新版 x64 安装程序](https://github.com/StarDreamTech/StarEnvoy/releases/latest/download/StarEnvoy-Windows-x64-setup.exe)。

从 2.6 起，安装后可运行 `starenvoy guide` 查看指南，`starenvoy mcp config` 生成 AI 客户端配置，`starenvoy data paths` 定位日志和岗位。在星使底部的「AI 助手」可以复制投递复盘和简历定制提示词，也可以在「连接与数据」里安装 Skill。详见[使用说明](https://github.com/StarDreamTech/StarEnvoy#让-ai-帮你填条件和复盘)。

## 星相 Pro

`stardreamtech/tap/starpersona-pro` 管理 Apple Silicon Mac 上的 `StarPersona Pro.app`。安装和升级需要本机已安装 GitHub CLI，并登录可访问 Pro 私有发行包的账号。Cask 通过 GitHub CLI 下载并由 Homebrew 验证 SHA-256。

```sh
brew install --cask stardreamtech/tap/starpersona-pro
```

更新前关闭浏览器环境，在星相 Pro 的系统设置中点击「通过 Homebrew 更新星相 Pro」，完成后退出并重新打开应用。也可使用 `brew upgrade --cask stardreamtech/tap/starpersona-pro`。0.2.8 使用本地临时签名，未经 Apple 公证。

## 星梦启航新标签页

适用于 macOS 上的 Chrome 和 Edge。[GitHub 下载及发行说明](https://github.com/StarDreamTech/stardream-newtab-releases/releases/latest)

```sh
brew trust --cask stardreamtech/tap/stardream-newtab
brew install --cask stardreamtech/tap/stardream-newtab
```

旧版 Homebrew 如无 `trust` 命令，直接执行第二行即可。

在浏览器打开 `chrome://extensions` 或 `edge://extensions`，启用开发者模式，选择「加载已解压的扩展程序」。按 Command + Shift + G，输入 `~/Library/Application Support/StarDream NewTab` 并选中该文件夹。

```sh
brew update
brew upgrade --cask stardreamtech/tap/stardream-newtab
```

升级后在浏览器扩展管理页点击「重新加载」。已使用手动解压版的用户若要保留本地收藏，建议仍在原路径覆盖更新。

## 星跃 StarJump

悬停 Dock 图标预览应用窗口，点击卡片切换，支持快捷键选窗与分屏。支持 Steam Helper 窗口，悬停期间会定时刷新画面。[项目主页](https://github.com/StarDreamTech/StarJump) · [v0.2.3 发布说明](https://github.com/StarDreamTech/StarJump/releases/tag/v0.2.3)

支持 macOS 14 及以上，安装包包含 Apple 芯片与 Intel 双架构。首次使用需要辅助功能权限，选择开启屏幕录制后才显示窗口缩略图。此版本使用 ad-hoc 签名，未经 Apple 公证，首次启动可能受到系统拦截。

```sh
brew install --cask stardreamtech/tap/starjump
brew upgrade --cask stardreamtech/tap/starjump
brew uninstall --cask stardreamtech/tap/starjump
```

从 0.2.3 起可直接在星跃设置或菜单栏点「检查并更新」，安装更高版本后自动重启。自动检查只查询公开版本。手动执行升级或卸载命令前请退出星跃。Cask 只管理 StarJump.app，保留用户偏好。若更新后两项系统开关都已打开却仍未生效，可在星跃设置中点「一起修复…」并按系统提示分别允许。
