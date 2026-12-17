# 彩阅 v2.1.1 补丁源码包

这个 zip 不是完整的 apktool 工程，而是 v1.9 → v2.1.1 的补丁集合：新增/改动的 Java 源码、编译期 stub、阅读器 smali 补丁、资源、字体、纸纹和构建脚本。完整工作树仍在 `caiyue/_work/v2`，可直接重跑构建。

## 包内结构

```
apktool/                 需要覆盖到 v1.9 解码树的文件
  AndroidManifest.xml
  apktool.yml
  res/layout/activity_reader.xml
  res/layout/sheet_reader.xml
  res/values/styles.xml
  res/values/v2_colors.xml
  res/values/v2_bools.xml
  res/values-night/v2_colors.xml
  res/values-night/v2_bools.xml
  res/drawable/v2_*.xml
  assets/fonts/LXGWWenKai-Regular.ttf
  assets/fonts/OFL.txt
  assets/textures/paper_light.png
  assets/textures/paper_dark.png
  smali_classes3/com/moran/reader/ReaderActivity.smali
  smali_classes3/com/moran/reader/ReaderActivity$PageView.smali
  smali_classes3/com/moran/reader/ReaderActivity$ScrollAdapter.smali
src/                     classes5 新 Java 源码
src4/                    classes4 字体/主题/纸纹源码
stubs/                   编译期占位类（不打包进 APK）
build.ps1                d8/apktool/zipalign/apksigner 构建脚本
keystore/debug.keystore  v1.9 同一 debug 证书
baseline/CaiYue-1.9-font.apk  基线 APK
docs/                    README / CHANGELOG / HANDOFF / release notes / OFL
REMOVED-SMALI.txt        需要从 v1.9 解码树删除的旧类
```

## 重建

1. 安装 apktool 2.11.1；工作区已有 `_tools/apktool.jar`。
2. 用 apktool 解码 `baseline/CaiYue-1.9-font.apk`，得到一份 v1.9 解码树。
   - 也可以用现有 `caiyue/_work/apktool` 作为基线。
3. 把本包 `apktool/` 下的文件按相同路径覆盖到解码树。
4. 按 `REMOVED-SMALI.txt` 删除 `smali_classes3/com/moran/reader/` 下的旧类（MainActivity*、FavoritesActivity*、FolderActivity*、RulesUi*）。
5. 把 `src/`、`src4/`、`stubs/`、`build.ps1` 放到工程根（脚本里的绝对路径改成你的路径）。
6. 确保 Android SDK `/platforms/android-37.0/android.jar`、build-tools 36.0.0 和 Android Studio JBR 存在。
7. 执行：

   ```powershell
   $env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -stage rebuild
   ```

   `build.ps1` 会编译 stub、classes4、classes5，d8，apktool 重打包，追加 `classes4.dex` / `classes5.dex`，zipalign 并签名。

## 关键实现说明

- 阅读器保持原 v1.9 的分页/滚动/进度逻辑，只小改 smali。
- 直接选句：`ReaderActivity.longPressAt` 改为调用 `V2Select.onLongPress`；PageView 的触摸入口先询问 `V2Select.onPageTouch`。
- 边距必须用 `ReaderActivity.access$getMarginPx` / `access$getMarginTopPx`，不要直接调用 private getter（设备上会出现选取位置错误）。
- 滚动模式不启用自定义覆盖层，使用 `V2Select.installScroll` 接入系统选词。
- `Theme.MoRan` 现在是 Material3 DayNight；固定纸色在 `v2_colors.xml` / `values-night`。
- v2.1：`V2ReaderMenu` 用反射接入阅读菜单、书签/目录底部面板和设置里的「更多」色块；它由 `V2App.onActivityResumed` 调用。需要编译期 `BottomSheetDialog` 和 `Bookmark` stub。
- v2.1：阅读页顶部标题来自 `supportActionBar.setTitle/setSubtitle`，已改动 smali 置空；同时清空 `onCreateOptionsMenu`，旧溢出菜单不再出现。
- v2.1：`sheet_reader` 的 `moreSettingsContainer` 由 `showSettings` 尾部调用 `V2ReaderMenu.installSettings` 填充。该调用使用低寄存器（`v16` 不能直接出现在 35c 的 invoke-static 列表里）。
- v2.1：纸纹只作用于根背景和阅读页背景，`TextureOverlayView` 不再挂载；`PaperTexture.uiBackground` 是新入口，卡片保持纯色。
- v2.1：`build.ps1` 输出 `CaiYue-2.1-<stage>.apk`。
- v2.1.1：设置页移除「内容 / 我的收藏」分组；阅读目录、设置、书签底部面板通过 `V2ReaderMenu.disableDrag` 禁止拖动关闭；设置面板标题行新增 `settingsClose` 关闭按钮；`build.ps1` 输出 `CaiYue-2.1.1-<stage>.apk`。
- 纸纹：`assets/textures/` 下是最终 512×512 贴图；界面叠加在 `TextureOverlayView` 中限制为 50% alpha，阅读页在正文下用满强度。
- `font_mode` 默认 `builtin`；字体文件是 LXGW WenKai v1.530。

## 与发布目录的关系

发布边的 `CaiYue-2.0.apk` 是由本补丁加 v1.9 基线构建后、用 `keystore/debug.keystore` 签名的产物。SHA-256 和签名证书见 `docs/release-notes-v2.0.md`。

> 说明：apktool 的 `build/` 是临时输出，未放入本包；资源以 `apktool/res` 和 `apktool/assets` 为准。
