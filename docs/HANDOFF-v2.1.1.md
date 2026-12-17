# 彩阅 v2.1.1 实现交接（增量）

v2.1.1 是在 v2.1 基础上的小修正，完整架构仍看 `HANDOFF-v2.1.md`。

- 包：`CaiYue-2.1.1.apk`
- versionCode 22 / versionName 2.1.1
- APK SHA-256：`5f4fcf28a5b9539baf7e94d32c8219cfe0b0d87fbd308c5b656cd301d7cb113b`
- 签名：与 v1.9 / v2.0 / v2.1 相同
  `de9faa18109b9414bf6170d34cdc2f839f24eadcee900c1a269ebf06aabd4eb6`

## 改动 1：设置页删除「内容 / 我的收藏」

`SettingsActivity.java`：

- 不再调用 `Store.INSTANCE.loadFavorites(this)`。
- 删除「内容」分组、`我的收藏` 行，以及标题统计中的收藏条数。
- 设置页现在的顺序：阅读 → 数据 → 外观 → 关于。
- 底部三栏的「收藏」Tab 未动，仍然是收藏入口。

## 改动 2：目录 / 设置 / 书签面板不允许拖动关闭

`V2ReaderMenu.java`：

```java
private static void disableDrag(BottomSheetDialog sheet) {
    Object behavior = sheet.getClass().getMethod("getBehavior").invoke(sheet);
    behavior.getClass().getMethod("setDraggable", boolean.class)
            .invoke(behavior, Boolean.FALSE);
    behavior.getClass().getMethod("setHideable", boolean.class)
            .invoke(behavior, Boolean.FALSE);
}
```

- `installSettings(...)` 里调用 `disableDrag(sheet)`，目录/设置面板也走这条路径。
- `showSheet(...)` 里调用 `disableDrag(sheet)`，书签和目录的底部面板也禁用拖动关闭。
- 面板内部的 ListView / ScrollView 仍可上下滚动；不会再把整个 sheet 拖走。
- 关闭方式保留：面板顶部「关闭」、返回键、点击外部。
- 设置面板标题行新增 `settingsClose`；在 `installSettings` 中绑定 `sheet.dismiss()`。
- 注意：设置面板的标题和关闭按钮在 ScrollView 里，会随内容滚走；需要时也可以改成固定表头。

## 验证

- 目录面板内向下翻章节、再向上翻，面板保留。
- 设置面板内上下滚动，面板保留。
- 设置面板顶部「关闭」实测可关闭。
- 设置页「内容 / 我的收藏」消失；顶部仍有“22 本书 · 1 个文件夹”。
- 数据与 v2.1 一致：22 本书、1 个文件夹、1 个书签、83% 进度；无 `last_book`。
- 偏好：`font_mode=builtin`、`dark_mode=system`、`paper_texture=49`（用户当前值）。
- 无新增 crash。
- 原生系统文件选择器未改；文件夹命名/密码弹窗仍是旧 AlertDialog；书签无单条删除；夜间仍切全局。
