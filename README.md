# 彩阅 CaiYue · Android 本地小说阅读器

> v2.1.1 · M3 纸感彩铅界面 · 本地 TXT / EPUB 阅读 · 纯色纸底 + 同色细磨砂

彩阅是一个本地小说阅读器。这个仓库发布 **v2.1.1 安装包、解码后的完整补丁源码、文档和截图**，
不包含任何个人书库或手机数据。

![阅读菜单](screenshots/05-阅读菜单-深色.png)
![设置](screenshots/03-设置-深色.png)

## 当前版本

- **v2.1.1**
- versionCode **22** / versionName **2.1.1**
- 包名 `com.moran.reader`
- minSdk **26** / targetSdk **34**
- 真机验证：Redmi 23049RAD8C / Android 17
- debug 签名，与 v1.9 / v2.0 / v2.1 相同；可直接覆盖安装并保留数据

### 安装

```powershell
adb install -r app/CaiYue-2.1.1.apk
```

或把 `app/CaiYue-2.1.1.apk` 传到手机后点开安装。

SHA-256：

```text
5f4fcf28a5b9539baf7e94d32c8219cfe0b0d87fbd308c5b656cd301d7cb113b
```

## v2.1.1 改了什么

- 设置页删除「内容」分组和「我的收藏」入口；底部「收藏」Tab 仍保留。
- 阅读时的「目录」「设置」「书签」底部面板不再拖动关闭，面板内上下滚动不会误关。
- 设置面板顶部新增「关闭」；仍可点外部或按返回关闭。

更早的 v2.1 功能见 [docs/v2.1/README-v2.1.md](docs/v2.1/README-v2.1.md)：
M3 三栏书架、文件夹、收藏、设置中心、深色模式、纯色磨砂、霞鹜文楷、
阅读菜单（顶部书签 / 底部目录 / 夜间 / 设置）、增强后的染色规则和随机取色、
直接选句子、旧备份合并导入等。

## 功能

- **书架 / 收藏 / 设置** 三栏 M3 界面，固定纸感彩铅色板。
- **阅读器**：TXT / EPUB，上下分页 / 滚动，章节、字号、行距、边距、背景色、对话上色。
- **纸张质感**：页面底色和阅读页是同色系细磨砂，卡片 / 按钮保持纯色。
- **字体**：内置霞鹜文楷 Regular v1.530，可切换系统字体、系统衬线或导入字体。
- **直接选句**：翻页模式长按在原位置选句，拖动把手、复制、收藏；滚动模式用系统选词并把「收藏」加入菜单。
- **阅读菜单**：顶部返回 + 书签；底部上一章 / 下一章、目录、夜间、设置。
- **书签 / 目录**：M3 底部面板，可添加当前页书签、跳转章节。
- **染色规则**：关键词颜色规则，支持只对对话、随机取色。
- **备份**：导出 zip；兼容 v1.9 的旧备份格式，合并导入不覆盖现有进度和收藏。
- **深色模式**：跟随系统 / 开 / 关（全局）。
- **数据**：真实的书名、作者、进度、文件夹归属；不生成假统计。

## 仓库结构

```text
app/
  CaiYue-2.1.1.apk
  CaiYue-2.1.1.apk.sha256
SHA256SUMS.txt
docs/
  release-notes-v2.1.1.md / CHANGELOG-v2.1.1.md / HANDOFF-v2.1.1.md
  README-v2.1.md / CHANGELOG-v2.1.md / HANDOFF-v2.1.md / release-notes-v2.1.md
  v2.0 历史文档
screenshots/               v2.1.1 最终截图
source/                    v2.1.1 完整解码源码 + 构建脚本 + 基线 APK + 补丁包
  apktool/                 完整解码 APK 树（不含临时 build 输出）
  src/ classes5 源码  src4/ classes4 源码  stubs/ 编译 stub
  build.ps1  tools/apktool.jar  baseline/CaiYue-1.9-font.apk
  CaiYue-2.1.1-patch-source.zip
licenses/
  LXGW-WenKai-OFL.txt
```

## 源码与构建

这是一个 **APK 补丁工程**，不是 Gradle 工程：在 v1.9 的 APK 上做 apktool 解码、
smali 小补丁和新增 Java 类（classes4 / classes5），再 d8、apktool 重打包、zipalign、apksigner。

- 完整源码说明：[source/README.md](source/README.md)
- 增量补丁源码包：[source/CaiYue-2.1.1-patch-source.zip](source/CaiYue-2.1.1-patch-source.zip)
- 关键实现交接：[docs/HANDOFF-v2.1.1.md](docs/HANDOFF-v2.1.1.md) 与 [docs/v2.1/HANDOFF-v2.1.md](docs/v2.1/HANDOFF-v2.1.md)
- 构建需要 JDK 17（Android Studio JBR）、Android SDK build-tools 36.0.0、
  `android-37.0` 平台 jar、Python、apktool 2.11.1；`source/tools/apktool.jar` 已附。

## 数据兼容

- 覆盖安装不会清空书库、进度、书签、收藏或规则。
- v1.9 的旧备份 zip 可导入；采用合并方式，不覆盖已有书籍进度。
- 这个仓库只包含发布文件，**不包含**设备上的个人书库和备份。

## 字体与许可

- 内文使用 **LXGW WenKai Regular v1.530**，SIL Open Font License 1.1：
  [licenses/LXGW-WenKai-OFL.txt](licenses/LXGW-WenKai-OFL.txt)
- 应用本身的许可未在原始工程中给出；本仓库按发布文件原样提供，未额外声明 App 级开源许可。
- 字体文件也随源码保留在 `source/apktool/assets/fonts/`。

## 已知边界

- APK 使用 debug 签名，方便直接覆盖 v1.9；不是手机厂商 / 商店发布签名。
- 阅读页顶部默认不显示书名。
- 夜间按钮切换的是全局深色模式，不是每本书独立夜间。
- 书签面板无单条删除。
- 系统文件选择器仍为系统 UI；新建文件夹 / 私密文件夹的输入弹窗仍为旧对话框。
- 没有快进章节滑条。
- 源码是解码后的补丁工程；要长期维护，建议后续迁移到可重编的 Gradle 工程。
