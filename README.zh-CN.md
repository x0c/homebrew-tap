**语言：** [English](README.md) | 简体中文

# x0c/homebrew-tap

面向 [subswap](https://github.com/x0c/subswap)、[corral](https://github.com/corral-dev/corral-tui)、[agentsync](https://github.com/x0c/agentsync)、[disksweep](https://github.com/x0c/disksweep) 以及 [NeatMacApps](https://github.com/NeatMacApps) 原生 Mac 工具集的共用 Homebrew tap。

```bash
brew install x0c/tap/subswap
brew install x0c/tap/corral
brew install x0c/tap/standup-reminder
brew install x0c/tap/disksweep
```

也可先添加 tap：

```bash
brew tap x0c/tap
brew install subswap
brew install x0c/tap/corral
brew install standup-reminder
brew install disksweep
```

Corral 开发机 CLI 必须使用完整名称 `x0c/tap/corral`。不要运行 `brew install corral`：homebrew-core 中另有同名的 Pony 工具。

旧 `pickup` 配方已弃用，只保留为兼容入口，使 `brew upgrade pickup` 仍能更新 Corral。

安装 `standup-reminder` 后，可将其启动为 `launchd` 后台服务：

```bash
brew services start standup-reminder
```

## 原生 macOS 工具（[NeatMacApps](https://github.com/NeatMacApps)）

以下应用均已完成 Apple 签名与公证，请按各应用支持的 macOS 版本安装：

```bash
brew install --cask x0c/tap/neateditor
brew install --cask x0c/tap/neatpaste
brew install --cask x0c/tap/neatmonitor
brew install --cask x0c/tap/neatswitch
brew install --cask x0c/tap/neatwebapp
```

- **[NeatEditor](https://github.com/NeatMacApps/NeatEditor)**（macOS 26+）：轻量迅速的 Mac 原生纯文本与 Markdown 记事本，支持多标签、目录侧边栏与自动保存。
- **[NeatPaste](https://github.com/NeatMacApps/NeatPaste)**（macOS 26+）：菜单栏中的本地剪贴板历史管理器。
- **[NeatMonitor](https://github.com/NeatMacApps/NeatMonitor)**（macOS 26+）：菜单栏 CPU 与内存监控列表，一眼查看并结束高占用进程。
- **[NeatSwitch](https://github.com/NeatMacApps/NeatSwitch)**（macOS 14+）：集齐深色模式、防止睡眠、清洁锁屏与外接鼠标滚轮优化的五个常用菜单栏开关。
- **[NeatWebApp](https://github.com/NeatMacApps/NeatWebApp)**（macOS 15+）：从刘海启动独立网站应用，并用贴边悬浮活动 Dock 收起窗口。

## Corral Mac 客户端

安装已签名的原生客户端（macOS 26+）：

```bash
brew install --cask x0c/tap/corral-mac
```

从「应用程序」打开 Corral，与开发机配对。已有官方 DMG 安装先运行 `brew install --cask --adopt x0c/tap/corral-mac`，登记到 Homebrew。登记后运行 `brew update`，再运行 `brew upgrade --cask x0c/tap/corral-mac` 更新。内置更新仍然可用，当前 Homebrew 能识别比安装记录更新的应用。安装时报已有应用，不能单凭这一点判断两套更新方式冲突。不要把 `--force` 当作常规修复，它可能用 tap 的旧版本覆盖较新的应用。配对、设置和 Keychain 数据保留。详见 [Homebrew 对应用内更新的处理](https://docs.brew.sh/FAQ#how-does-brew-upgrade-handle-apps-that-update-themselves)。

客户端 Cask `corral-mac` 与开发机配方 `corral` 是两个独立软件包。[客户端配对指南](https://github.com/corral-dev/corral-apple/blob/main/README.zh-CN.md#与开发机配对)。
