# 彩阅 v2.1.1 变更记录

基线：v2.1（versionCode 21）  
产物：`CaiYue-2.1.1.apk`（versionCode 22，versionName 2.1.1）

## 删除

- 设置页的「内容」分组和「我的收藏」入口。
- 设置页标题统计中的“· N 条收藏”（不再读取收藏数量）。
- 底部「收藏」Tab 不受影响。

## 修复

- 阅读时「目录」「设置」「书签」底部面板：
  - 通过 `V2ReaderMenu.disableDrag` 反射取 `BottomSheetDialog.getBehavior()`。
  - 调用 `setDraggable(false)` 和 `setHideable(false)`，不再由整张面板拖拽关闭。
  - 面板内部 ListView / ScrollView 可以正常上下滚动。
- 「设置」面板顶部增加「设置」标题行 + 「关闭」按钮（`settingsClose`），保留点外部/返回关闭。

## 数据 / 构建

- 包名 `com.moran.reader`；versionCode 22；versionName 2.1.1。
- 签名与 v1.9 / v2.0 / v2.1 相同：
  `de9faa18109b9414bf6170d34cdc2f839f24eadcee900c1a269ebf06aabd4eb6`。
- APK 大小：18,837,169 字节。
- APK SHA-256：
  `5f4fcf28a5b9539baf7e94d32c8219cfe0b0d87fbd308c5b656cd301d7cb113b`。
- 保留：22 本书、1 个文件夹、1 个原有书签、83% 进度。
- `font_mode=builtin`、`dark_mode=system`、`paper_texture=49`（沿用用户当前值）。
- 无 `last_book`；无测试用收藏/规则。

## 未改

- 系统文件选择器不自绘。
- 新建文件夹 / 私密文件夹弹窗仍是旧对话框。
- 顶部书签面板没有单条删除。
- 夜间仍切全局深色模式。
- 不加快进章节滑条。
