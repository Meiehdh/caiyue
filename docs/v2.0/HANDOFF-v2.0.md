# 彩阅 v2.0 实现 / 维护交接

- 最终包：`caiyue/dist/CaiYue-2.0.apk`
- 构建来源：`caiyue/_work/v2/build/CaiYue-2.0-stageJ.apk`
- 包名：`com.moran.reader`；versionCode `20`；versionName `2.0`
- minSdk `26`，targetSdk `34`，测试机 Redmi 23049RAD8C / Android 17
- 签名：与 v1.9 相同的 debug 证书
  - DN：`CN=Android Debug, O=Android, C=US`
  - SHA-256：`de9faa18109b9414bf6170d34cdc2f839f24eadcee900c1a269ebf06aabd4eb6`
- APK SHA-256：`86a9ea4b0f8c410733a6f63ca3ef6d8db65780788f00448c246488a86000ec55`
- 字体：霞鹜文楷 Regular v1.530，SHA-256 `2d73eea94ad808999d90c0000c239a84a33b09d4bc6ab6c5b8bbf1eda8a7fc8b`

## 路线

APK patch，不重编原工程：

1. 用 apktool 2.11.1 解码 v1.9 APK，保留原签名和数据键。
2. 重写首页 / 收藏 / 设置 / 文件夹为新 Java Activity，放到 `classes5.dex`。
3. 继续使用 `classes4.dex` 的字体与主题补丁（FontStore / FontPickerActivity / ThemeManager / V2Palette / PaperTexture）。
4. 用 smali 小补丁处理阅读器：保留原分页/滚动/进度逻辑，只换页面装饰和长按入口。
5. 删除被替换的旧 smali 类，避免 classes3 先加载旧类。
6. d8 → apktool build → 合并 dex → zipalign → apksigner。

## 构建

需要：

- Android Studio 的 JBR（`JAVA_HOME`）
- Android SDK build-tools 36.0.0
- apktool 2.11.1（工程目录已放好）

构建命令：

```powershell
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
powershell.exe -NoProfile -ExecutionPolicy Bypass `
  -File 'caiyue\_work\v2\build.ps1' -stage final
```

流程会输出 `CaiYue-2.0-<stage>.apk`。已知坑：

- `build.ps1` 里 d8 的输入要传 jar，不要传 class 目录或长 class 列表。
- `d8 --classpath` 也要 jar（`stubs.jar`、`classes4.jar`），不能传目录。
- stub 只参与编译，不打包进 APK。
- 需要先 `JAVA_HOME` 再跑构建和 `apksigner`。

## DEX 布局

最终 APK 含 5 个 dex：

| dex | 内容 |
|---|---|
| `classes.dex`–`classes3.dex` | 原 v1.9 代码 + 阅读器 smali 小补丁 |
| `classes4.dex` | 字体/主题/纸纹底层：FontStore、FontPickerActivity、ThemeManager、V2Palette、PaperTexture |
| `classes5.dex` | v2 新 UI：MainActivity、FavoritesActivity、SettingsActivity、FolderActivity、BookCards、BookInfo、RulesUi、BottomNav、V2App、V2Select、PageSelectionOverlay 等 |

`AndroidManifest.xml` 的 application 已换成 `com.moran.reader.V2App`，并新增 `SettingsActivity`。

## 源码位置

完整工作树：`caiyue/_work/v2/`。发布边另有自包含的补丁快照：`caiyue/dist/CaiYue-2.0-patch-source.zip`（新增/修改文件、基线 APK、字体、资源、构建脚本、同一 debug 证书、文档；不含完整 apktool 解码树和临时 build 输出）。

```
caiyue/_work/v2/
  src/         classes5 源码
  src4/        classes4 源码
  stubs/       编译期占位类（Book / Folder / Favorite / Rule / Store / ReaderActivity / Function0 / Unit）
  apktool/     解码后的资源、manifest、smali
  build.ps1    构建脚本
  build/       输出
```

关键新类：

- **V2App**：Application；应用主题、安装非交互纸纹层、系统栏颜色。
- **ThemeManager**：深色模式、纸张/阅读纸纹值和有效透明度的换算。
- **PaperTexture**：读 `assets/textures/paper_light.png` / `paper_dark.png`，做平铺和阅读页 LayerDrawable。
- **TextureOverlayView**：界面顶层纸纹。
- **MainActivity**：3 tab 入口的首页；继续阅读、书架、文件夹、导入。
- **FolderActivity**：文件夹页，复用 BookCards。
- **FavoritesActivity**：收藏摘录和详情。
- **SettingsActivity**：设置中心。
- **BookInfo**：从标题里解析干净书名和真实作者。
- **BookCards / BookCoverView**：首页和文件夹共用的纸质书卡。
- **RulesUi**：替换旧 Kotlin 类，实现同样的 `show(Activity, String, Function0)` 入口；色块编辑 + 随机取色。
- **V2ReaderFix**：阅读器纸纹、页面裁剪、滚动背景、深色页面背景、最近阅读记录。
- **V2Select**：选句入口、滚动模式原生选择接入、收藏回调。
- **PageSelectionOverlay**：翻页模式的选句高亮、把手和操作条。

## 阅读器补丁

### 已有改动（保持）

- `ReaderActivity`：`setIncludePad` 改 true（两处布局/分页），修上下边裁切。
- `PageView`：
  - `onDraw` 后调用 `V2ReaderFix.drawPageTexture`。
  - `clipRect` 改成 `V2ReaderFix.clipPage`（加 3dp 容差）。
  - 背景/文字色深色替换。
- `ScrollAdapter`：
  - `setBackgroundColor` 改成 `V2ReaderFix.setScrollBackground`（带纸纹）。
  - `setTextIsSelectable(false)` 改成 `V2Select.installScroll(textView, activity)`。
- `ReaderActivity.onPause`：通知 `V2ReaderFix.noteLastBookFromActivity`。

### 直接选句相关

- `ReaderActivity.longPressAt(float,float)` 整个方法体被替换为：

  ```smali
  invoke-static {p0, p1, p2}, Lcom/moran/reader/V2Select;->onLongPress(
      Lcom/moran/reader/ReaderActivity;FF)V
  return-void
  ```

- `ReaderActivity.onCreate$lambda$2`（PageView 的 OnTouchListener）在普通触摸处理前插入：

  ```smali
  invoke-static {p0, p4}, Lcom/moran/reader/V2Select;->onPageTouch(
      Landroid/app/Activity;Landroid/view/MotionEvent;)Z
  move-result p3
  if-eqz p3, :cond_v2_touch_normal
  return true
  ```

  作用：长按触发选句后，紧接的 ACTION_UP 不再进入页面点击/翻页检测。

- 旧的 `showTextActionsFor` 逻辑保留在 smali 里但不再被调用；滚动模式现在走系统选择。
- `V2Select.onLongPress` 用反射读 `mode` / `pageView`；在 `PageSelectionOverlay` 里通过 `ReaderActivity.access$getMarginPx` / `access$getMarginTopPx` 取边距。
  - **重要**：`getMarginPx` / `getMarginTopPx` 是 private；直接 `invokevirtual` 调 private 方法在设备上取到了错误值（表现为选句跑到页首、操作条跳到底部）。改用合成 accessor 后才与 `PageView.onDraw` 完全一致。后续维护请保持 accessor 调用。
- 页面选区只取当前页。初始选句逻辑在 `PageSelectionOverlay.initialSelection`：从按下字符向两边扩到句末标点（。！？；.!?;…换行），再裁掉首尾空白。
- 把手命中半径 24dp；起/终点可以交叉，交叉时自动交换。
- 操作条 `复制 / 收藏 / 取消` 是 overlay 的子 View，不是独立窗口。
- 滚动模式通过 `TextView.setCustomSelectionActionModeCallback` 加「收藏」；点击后从 `getSelectionStart/End` 取文字，调用原 `chooseFavorite`。
- 收藏最终仍调用 `ReaderActivity.chooseFavorite(String)`（反射），所以「收藏 / 收藏并点评」流程与原版一致。

### 分页布局

- 纸纹：`V2ReaderFix.drawPageTexture` 在正文下；`PageView` 的 canvas 平移仍按 `marginPx` 与 `-lineTop(startLine)`。
- 重新分页、字体变化、滚动/翻页切换后，选区会在下一次绘制/触摸时检测 startLine/endLine 并自动清掉。

## 纸纹

- 资源：`assets/textures/paper_light.png`、`paper_dark.png`，512×512、无缝、RGB。
- 生成方法：PIL + NumPy。细白噪声 + 高斯云纹 + 水平/垂直纤维频率场，叠加后归一化并加均值。
  - 光照：基色 `(246,239,223)`，标准差约 18.8。
  - 深色：基色 `(27,23,19)`，标准差约 12.8。
- 界面叠加：`TextureOverlayView`。`alpha = uiTexturePercent * 1.28`，即 100% 时最多 50% 不透明度；否则会盖住整个界面。深色下 100 以下会按 0.85 降低。
- 阅读页：`PaperTexture.readerBackground` / `PaperTexture.draw`，在文字下面，100% 时为完整强度。深色下 100 以下按 0.90 降低。
- `ThemeManager.readerRawTexturePercent`：没有显式 `reader_texture` 时跟随 `paper_texture`；首次拖动阅读页滑杆后才独立覆盖。
- 设置页预览：`TexturePreviewView` 用完整强度样本；它本身还叠在界面纸纹之上，因此预览会偏强，这是有意的。

## 主题与颜色

- `Theme.MoRan` 现在是 `Theme.Material3.DayNight.NoActionBar`，固定纸色。
- `v2_colors.xml` / `values-night/v2_colors.xml`：纸白、墨色、珊瑚、赭黄、青绿、藤紫、天蓝、玫瑰。
- 系统栏颜色由 `V2App.applySystemBars` 设置，浅色/深色自动切。
- 阅读器 `ReaderActivity` 仍自行处理系统栏透明和页面边距。
- 深色模式：`AppCompatDelegate.setDefaultNightMode`，prefs key `dark_mode`，值为 `system` / `on` / `off`。
- 设置页切换后会 recreate；纸纹的 `TextureOverlayView` 在 activity resume 时补挂。

## 数据与偏好

- `files/data/books.json`、`folders.json`、`favorites.json`、`rules.json`、`bookmarks.json`。
- `shared_prefs/reader.xml`：`font_mode`、每本书 `cfg_<bookId>`、`last_book`。
- `shared_prefs/v2.xml`：`dark_mode`、`paper_texture`、`reader_texture`、`reader_paper_texture`。
- 新书备份格式仍是 `format: 1`，但 v2 导出的 zip 会多一个 `data/favorites.json`。
- 旧版备份导入是合并：已有 id 的文件夹/书/收藏不覆盖，缺的才补；`prefs.json` 只做合并式恢复。
- 字体模式：`builtin`（默认，霞鹜文楷）、`default`、`serif`、`file`。旧用户原本的 `font_mode` 如果是 `serif`，升级后可手动切换；本次最终状态已设为 `builtin`。

## 最终设备数据状态

- 22 本书 / 1 个文件夹；`books.json` 与 v1.9 原始备份语义一致（已比对，逐字段相等）。
- 测试时添加的示例收藏、示例规则已删除；`favorites.json` 已移除。
- `last_book` 已移除，首页继续阅读按最高进度选择（当前是《她是鬼》）。
- `font_mode=builtin`；`dark_mode=system`；`paper_texture=100`；没有显式 `reader_texture`（阅读页跟随 100%）。
- 原有书签保留。
- 旧版备份 zip 仍在手机 `Download/CaiYue-backup-20261203-1941.zip`。

## 设备验证清单

已在真机完成：

- 覆盖安装、首页、文件夹、三 tab。
- 收藏空状态；保存一条摘录再清理。
- 阅读器打开、页码、纸纹、深色/浅色。
- 翻页模式直接选句、拖动终点把手、保存收藏、清理。
- 滚动模式自动切到系统选词；OCR 确认菜单出现「复制 / 收藏 / 分享 / 全选」。
- 阅读设置四组色块；100% 纸张质感下界面仍可见（OCR 校验）。
- 染色规则新增、保存、编辑、删除；随机取色点击填入；「换一批」。
- 备份导出；旧版备份导入；无新增崩溃。
- 文本字段可输入（注意：设备中文 IME 下 adb `input text` 需要回车提交，属于 IME 行为）。

未自动化的部分：

- 跨页选区 / 自动翻页续选。
- 字体导入文件选取（此前阶段验证过，本次未重新走）。
- 私有文件夹密码弹层全流程（代码沿用旧逻辑，UI 仅补了文件夹页入口）。

## 已知限制与后续建议

- 选句范围限当前页；若要做 Kindle 式跨页，需要在把手越界时自动翻页并在新页继续 selection。
- 长按 1.5 秒是旧行为，可直接调 `scheduleLongPress` 的 `postDelayed` 值。
- 界面纸纹 100% 上限 50% alpha；如果用户要求更强，可通过“纸张质感”映射调 `TextureOverlayView` 里的 `1.28f`，但需要回归文字对比度。
- 阅读设置面板里的旧随机色板仍由原 Kotlin `fillPalette` 生成；规则抽屉里是新 Java 实现。
- 建议在真机重做一次字体导入和私有文件夹密码流程的回归。
- 如果未来可以重编工程，优先清理 smali 补丁和编译期 stub，而不是继续叠补丁。
