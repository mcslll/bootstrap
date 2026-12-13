# mcslll 的 Mac 初始化配置

适用于 Apple Silicon。`install.sh` 会将当前仓库目录传给 `preferences.sh`。单独运行 `preferences.sh` 时默认从 `~/git/bootstrap` 读取配置，也可用第一个参数指定仓库目录。

```bash
cd ~/git/bootstrap
./install.sh
```

## 运行前

- 先检查 `install.sh` 和 `Brewfile`。运行后会安装系统更新、设置主机名、升级 Homebrew 软件并执行清理。
- 脚本保留临时管理员免密规则和 SSH 远程登录。Homebrew 环境准备完成后会移除免密规则，提前退出时也会尝试清理。远程登录将保持启用。若进程被强制终止，请检查 `/etc/sudoers.d/bootstrap-nopasswd` 是否残留。
- 使用 GitHub 账号 `mcslll` 完成浏览器授权。仅当 Git 未设置全局邮箱时，脚本才写入用户名 `mcslll` 和 GitHub 隐私邮箱 `114303595+mcslll@users.noreply.github.com`。脚本保留默认分支设置，并配置 SSH 提交签名。公开提交会显示提交邮箱。缺少密钥时会生成无口令的 Ed25519 密钥。只上传公钥。不要将私钥或登录凭据放进仓库。
- Homebrew Bundle 安装失败后，脚本仍会执行清理、系统偏好和 Dock 重置，最后提示补装命令并返回退出码 `1`。Homebrew Bundle 按需安装 `mas`。微信需要安装或更新时，脚本会提示登录 App Store。

## 个人配置

- 仓库只保存 kitty 和 Fish 的个人配置。kitty 使用 15 点 JetBrainsMono Nerd Font Mono，开启光标拖尾（`cursor_trail 3`），标签栏、光标闪烁和 Option 键沿用默认设置。首次运行 `preferences.sh` 时，用 Starship 的 Catppuccin Powerline 预设和 kitty 的 Catppuccin Mocha 主题生成缺失的主题文件。kitty 首次下载主题需要联网。已有文件不会被覆盖。
- `Brewfile` 管理软件。保留 GitHub CLI、终端环境、AeroSpace、Dock 应用和 skhd。仅对第三方包 `nikitabobko/tap/aerospace` 和 `asmvik/formulae/skhd` 声明信任。skhd 只安装，不启动服务。使用 `brew bundle list --all --file=Brewfile` 查看本机适用的清单。

## 系统偏好

单独运行 `./preferences.sh` 和 `./dock-setup.sh` 可以应用下面的偏好，无需运行完整安装器。请先保存工作并关闭系统设置，偏好脚本会刷新设置并重启 Finder、SystemUIServer 和 WindowManager。未生效的设置可在注销再登录后检查。**每次运行 Dock 脚本都会清空当前用户的整个 Dock 偏好域并重启 Dock。** 未在脚本中重新设置的固定项目、触发角等偏好会恢复默认值。此操作不会删除应用或文件。脚本只补齐缺失的 kitty、Fish、Starship 配置，保留系统登录 Shell。

| 选择 | 运行后的目标 |
| --- | --- |
| 键盘 | 保留物理键位，长按触发延迟 25（约 417 毫秒）、连发间隔 3（50 毫秒），长按连续输入。开启 Tab 键盘导航，关闭智能引号、自动句号、首字母大写和拼写纠正。确认 Caps Lock 可切换中英文后才禁用 Control + 空格及 Control + Option + 空格。 |
| 触控板 | 轻点、轻力度、指针速度 1.0、三指拖移、四指切换空间、关闭自然滚动、开启通知中心手势和用力点按。 |
| Finder | 主目录、列表视图、文件夹优先、扩展名可见、路径栏和状态栏开启。搜索当前目录，关闭改扩展名警告，废纸篓项目满 30 天后自动清理。展开保存面板，尽量避免向网络和 USB 卷写入 .DS_Store。 |
| Dock | 自动隐藏，延迟 0.05 秒、动画 0.4 秒。锁定图标大小，隐藏的应用半透明，关闭桌面自动重排。位置、图标大小数值和最小化方式沿用重置后的默认设置。 |
| 固定项目 | VS Code 固定在 kitty 右侧。在仓库根目录运行 `./dock-setup.sh`。运行前请确认 `dock-items.txt` 中的应用路径有效。 |
| 桌面 | 隐藏小组件，仅在台前调度下点按壁纸显示桌面。首次生成 AeroSpace 配置时仅开启登录启动，保留自定义配置。安装后首次打开 AeroSpace，按提示授予辅助功能权限。 |
| 外观与截图 | 自动切换深浅外观。截图和录屏保存到下载，窗口截图去除阴影。文本编辑默认纯文本。 |
| 菜单栏与文档 | 显示电池百分比、日期、星期和 24 小时时间，隐藏秒数。支持该选项的应用优先保存到本机。 |
| 系统更新 | 仅完整安装器执行 `sudo softwareupdate -ia --verbose`。 |

脚本沿用现有的隐藏文件、窗口标题、桌面图标、台前调度、强调色、动画、截图格式、缩略图和菜单栏隐藏设置。

部分设置依赖 macOS 版本和权限。登录后请核对 Caps Lock、三指拖移、指针速度、电池百分比和时钟。若未添加 ABC 和简体拼音，请先在键盘设置中添加，再运行偏好脚本。废纸篓自动清理会影响现有项目，运行前请检查需要保留的文件。

原项目 [vanderoost/bootstrap](https://github.com/vanderoost/bootstrap) 采用 MIT 许可，版权声明见 LICENSE。
