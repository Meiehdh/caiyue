# 彩阅 v2.1 实现 / 维护交接

- 最终包：`caiyue/dist/CaiYue-2.1.apk`
- 构建来源：`caiyue/_work/v2/build/CaiYue-2.1-v21final.apk`
- 包名：`com.moran.reader`；versionCode `21`；versionName `2.1`
- minSdk 26 / targetSdk 34；测试机 Redmi 23049RAD8C / Android 17
- APK 大小：18,837,169 字节
- APK SHA-256：`473ea5424a110a6de226e1de733507d760999c9d82221f5263827de420a51339`
- 签名：与 v1.9 / v2.0 相同
  - `CN=Android Debug, O=Android, C=US`
  - SHA-256 `de9faa18109b9414bf6170d34cdc2f839f24eadcee900c1a269ebf06aabd4eb6`
- 字体：霞鹜文楷 v1.530（OFL），SHA-256 `2d73eea94ad808999d90c0000c239a84a33b09d4bc6ab6c5b8bbf1eda8a7fc8b`

## 这一版做了什么

### 1. 纸纹改为根背景 + 阅读页背景

- `assets/textures/paper_light.png` / `paper_dark.png` 重新生成：
  - 只保留细颗粒，无低频云纹/纤维，无黑白块。
  - 亮色单通道 std 约 6；深色约 3.6，均值仍是纸张底色。
- `PaperTexture`：
  - 新增 `texturedBackground(ctx, color, percent)`（内部）。
  - 新增 `uiBackground(ctx, color)`：Activity 根背景用。
  - `readerBackground(ctx, color)`：阅读页/滚动正文用；不再检查 reader 开关，统一取 `ThemeManager.uiTexturePercent(ctx)`。
- `V2App`：不再挂载 `TextureOverlayView`；`TextureOverlayView` 类仍然存在但没被使用。
- `MainActivity` / `FavoritesActivity` / `FolderActivity` / `SettingsActivity` / `FontPickerActivity` 的 `root.setBackgroundColor(paper)` 改为 `root.setBackground(PaperTexture.uiBackground(this, paper))`。
  - 卡片和按钮保持纯色；paper 背景和空处有磨砂。
- 保留的 `TextureOverlayView` 如果将来恢复使用，需要重新考虑它会把纹理盖在卡片上。

### 2. 磨砂设置

- `SettingsActivity`：
  - 去掉 `readerTextureSwitchRow()` 和 `textureBlock(true)` 的调用。
  - 只保留一个 `textureBlock()`：标题/描述都叫「磨砂强度」，滑杆 + `TexturePreviewView`。
  - 滑杆改变时同时更新预览和 SettingsActivity 根背景（所以当前设置页自身是实时的）。
  - 旧 `readerTextureSwitchRow()` 方法仍留在源码，未调用。
- `ThemeManager`：
  - `readerTexturePercent(ctx)` 改为 `uiTexturePercent(ctx)`。
  - `readerTextureOn(ctx)` 固定返回 true（旧 reader 开关不再控制）。
  - `uiRawTexturePercent`/`readerRawTexturePercent` 仍兼容旧 prefs。
- 当前用户 `v2.xml` 的值是 `paper_texture=32`，另有旧 `reader_texture=0`、`reader_paper_texture=false`，后两者不再生效。
- 没有修“滑杆在别处页面不实时”的旧问题——用户确认不改也行；当前设置页自身背景已经能即时变。

### 3. 阅读菜单（番茄式）

新版 `activity_reader.xml`：

- Toolbar 内新增 `topBookmark`（LinearLayout，居中；图标 + “书签”）。
- 底部 `bottomBar` 改为纵向：
  - 第一行：原有 prev / chapter / next。
  - 分隔线。
  - 第二行：`menuToc` / `menuNight` / `menuSettings` 三个 TextButton。

`onCreateOptionsMenu` 小补丁：

- 在 `checkNotNullParameter` 后直接 `return v2`，不再添加旧 6 项（目录/染色规则/阅读设置/添加书签/书签/字体）。旧的 `onOptionsItemSelected` 分支仍保留，已无旧菜单项可点。

Toolbar 标题：

- 原 Activity 每次 `load` 时 `supportActionBar.setTitle(book.title)`，每次 `openChapter` 时 `setSubtitle("第 n/共 m 章")`。
- 已在 smali 中把这两处 ActionBar 文案改为空字符串；`V2ReaderMenu.install` 里也用反射把 toolbar 和 supportActionBar 的 title/subtitle 置空。
- 因此顶部只显示返回和居中书签，不再显示书名/章节。

`V2ReaderMenu`（classes5）：

- `install(Activity)`：从 `V2App.onActivityResumed` 调用；找到 topBookmark / menuToc / menuNight / menuSettings 后设置监听。
  - 顶部书签：`showBookmarksSheet`。
  - 目录：`showTocSheet`。
  - 夜间：`ThemeManager.setMode(a, dark ? MODE_OFF : MODE_ON)`（全局深色模式切换，Activity 会重建）。
  - 设置：反射调用私有 `ReaderActivity.showSettings()`。
- `showTocSheet`：
  - 反射取 `chaps` 列表和 `index`。
  - 章节标题取 `Chap.getTitle()`；长列表用自定义 `BaseAdapter` + ListView。
  - 点击调用私有 `openChapter(int, boolean, Float)`。
- `showBookmarksSheet`：
  - 反射取 `book`，`Store.INSTANCE.loadBookmarks` 过滤当前书，按 created 倒序。
  - 顶部“添加当前页书签”调用私有 `addBookmark()`。
  - 点击书签调用 `openChapter(chapter, true, frac)`。
  - 没有单条删除。
- `installSettings(Activity, View, BottomSheetDialog)`：
  - 在现有 `sheet_reader` 里找 `moreSettingsContainer`，加一个 sky 色“更多”卡片。
  - 三行：字体（启动 FontPickerActivity）、染色规则（`RulesUi.INSTANCE.show` + `Function0` 回调）、书签（打开书签面板）。
  - 需要 `BottomSheetDialog` 编译 stub。
- `showSheet`：统一的 M3 底部面板外壳（拖拽手柄、标题、关闭、圆角上边、纸色）。
  - `BottomSheetDialog` 窗口背景设透明，内容根用顶部圆角纸色背景。
- `showRules` 回调：反射重新加载当前章节（`currentFrac` / `index` / `countsReady` / `openChapter`），失败则 `recreate()`。
- 旧 `showToc`/`showBookmarks`/`manageBookmarks` 方法保留在 ReaderActivity，但新菜单不再使用。

### 4. 设置扩展

- `sheet_reader.xml`：

  - 标题从“阅读设置”改为“设置”。
  - 末尾新增 `moreSettingsContainer` 空容器。
- `ReaderActivity.showSettings` 末尾、`sheet.show()` 前插入：

  ```smali
  move-object/from16 v0, v8      # this
  move-object v1, v2             # inflated view
  move-object/from16 v3, v16     # BottomSheetDialog
  invoke-static {v0, v1, v3}, Lcom/moran/reader/V2ReaderMenu;->installSettings(Landroid/app/Activity;Landroid/view/View;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
  ```

  注意：`v16` 不能用 35c 形式的 `{v8, v2, v16}`（v16 超过 v15），必须先移到低寄存器。此前这里踩过坑。

### 5. 导入

- `MainActivity.showAddMenu` 从旧 `AlertDialog` 改成 `BottomSheetDialog`：
  - 顶部拖拽手柄、标题“添加”、副标题。
  - 三行：导入小说 / 新建文件夹 / 新建私密文件夹；图标、彩色图标底、文字、右箭头。
  - 点行先 `sheet.dismiss()`，再调原来的 `importBooks()` / `createFolder(false)` / `createFolder(true)`。
- 文件选择器仍是系统 UI；按确认没做自绘。
- `createFolder` 的命名/密码弹窗仍是旧 `AlertDialog`；文件夹页管理弹窗也未改。

## 新增/修改文件

- `src/com/moran/reader/V2ReaderMenu.java`（新）
- `stubs/com/google/android/material/bottomsheet/BottomSheetDialog.java`（新）
- `stubs/com/moran/reader/Bookmark.java`（新）
- `stubs/com/moran/reader/Store.java`（加 loadBookmarks/saveBookmarks）
- `apktool/res/drawable/v2_ic_bookmark.xml`（新）
- `apktool/res/layout/activity_reader.xml`（顶书签、底三按钮）
- `apktool/res/layout/sheet_reader.xml`（标题、more 容器）
- `ReaderActivity.smali`（menu 清空、ActionBar 标题置空、settings 钩子）
- 上述根背景 Activity / `SettingsActivity` / `MainActivity` / `PaperTexture` / `ThemeManager` / `SettingsActivity`
- `apktool.yml`（versionCode 21 / versionName 2.1）
- `build.ps1`（输出名 `CaiYue-2.1-<stage>.apk`）

## 验证

真机完成：

- 覆盖安装 v2.1（versionCode 21），无崩溃。
- 主界面 / 书架、导入弹层、设置页的「磨砂强度」。
- 阅读菜单：顶部书签、底部目录/夜间/设置；旧溢出菜单消失；工具栏不显示书名/章节。
- 目录面板、书签面板、添加当前页书签。
- 设置色块四组仍存在，底部“更多”卡片三行可点；字体页与染色规则页能打开。
- 夜间按钮会切 `dark_mode` 并重载阅读页。
- 浅色 / 深色切换和主界面/设置页显示正常。
- 数据：`books.json` 与 v1.9 基线 hash 一致；`bookmarks.json` 与原有 1 条书签一致；22 本书、1 个文件夹。
- 当前偏好：`font_mode=builtin`、`dark_mode=system`、`paper_texture=32`，无 `last_book`。
- 没有新增 FATAL；测试用示例收藏/规则没有产生。

未在本轮重测：

- 旧版备份导入/导出（v2.0 已验证，v2.1 未改逻辑）。
- 字体导入文件选择（字体入口已能打开，但只看了字体页）。
- 私有文件夹命名/密码流程。
- 书签面板的单条删除（未实现）。

## 已知边界

- 顶部不再显示书名/章节。
- 书签面板只有添加与列表，没有删除。
- 夜间按钮是全局深色模式；不是每本书独立夜间。
- 系统文件选择器不自绘。
- 新建文件夹/私密文件夹输入框和文件夹页管理仍是旧 AlertDialog。
- 不做快进章节滑条。
- 旧 `reader_texture` / `reader_paper_texture` 暂留，不参与绘制。
- 卡片的纯色是设计目标；如果未来要求卡片也有磨砂，需要给卡片单独加 drawable。
