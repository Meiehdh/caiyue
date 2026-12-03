# 彩阅 v1.9 字体功能补丁说明

仓库里只有 README / CHANGELOG 和 Release APK，没有 Android 工程源码，所以 v1.9 是在
`CaiYue-1.8-debug.apk` 上做的 **APK 补丁**：反编译 smali + 新增少量 Java 类，不改原有业务逻辑。

## 产物

- `CaiYue-1.9-font.apk`：已签名、可直接安装的 v1.9（versionCode 19 / versionName 1.9）
- `debug.keystore`：本次签名用的 debug keystore，口令/别名见下，后续升级请继续用它签名

```
keystore: debug.keystore
storePassword: android
keyAlias: androiddebugkey
keyPassword: android
```

## 新增文件

| 文件 | 作用 |
|---|---|
| `com/moran/reader/FontStore.java` | 字体选择的读写、缓存、系统字体枚举、导入字体枚举 |
| `com/moran/reader/FontPickerActivity.java` | 「字体」界面：预览、跟随系统/衬线/系统字体、导入文件、应用 |

编译成 `classes4.dex` 后放进 APK 根目录（原 APK 已有 classes.dex / 2 / 3）。

## AndroidManifest.xml

```xml
<activity
    android:exported="false"
    android:name="com.moran.reader.FontPickerActivity"
    android:theme="@android:style/Theme.Material.Light.NoActionBar"/>
```

普通 `Activity` + Material 主题，不依赖 AppCompat，避免改动原有依赖。

## smali 钩子

### 1. 阅读菜单加「字体」

`ReaderActivity.smali` → `onCreateOptionsMenu`，在 `return v2` 前：

```smali
const-string v0, "字体"
check-cast v0, Ljava/lang/CharSequence;
const/4 v3, 0x6
const/4 v4, 0x5
invoke-interface {p1, v1, v3, v4, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;
```

### 2. 点击菜单打开 FontPickerActivity

`ReaderActivity.smali` → `onOptionsItemSelected`，在 `sparse-switch` 前插入：

```smali
const/4 v1, 0x6
if-ne v0, v1, :cond_font_item
new-instance v0, Landroid/content/Intent;
const-class v1, Lcom/moran/reader/FontPickerActivity;
invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
invoke-virtual {p0, v0}, Lcom/moran/reader/ReaderActivity;->startActivity(Landroid/content/Intent;)V
const/4 v0, 0x1
return v0
:cond_font_item
sparse-switch v0, :sswitch_data_0
```

### 3. 翻页模式的 TextPaint 应用字体

`ReaderActivity.smali` → `makeLayout`，`setColor` 之后：

```smali
invoke-static {p0}, Lcom/moran/reader/FontStore;->getTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
move-result-object v5
invoke-static {v3, v5}, Lcom/moran/reader/FontStore;->applyTypeface(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V
```

### 4. 全书页码统计也应用字体

`ReaderActivity.smali` → `startCounting$lambda$36`，`TextPaint->setTextSize` 之后：

```smali
invoke-static {v0}, Lcom/moran/reader/FontStore;->getTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
move-result-object v11
invoke-static {v9, v11}, Lcom/moran/reader/FontStore;->applyTypeface(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V
```

分页统计和实际绘制必须用同一字体，否则页码会不准。

### 5. 滚动模式的 TextView 应用字体

`ReaderActivity$ScrollAdapter.smali` → `onBindViewHolder`，`TextView->setTextSize` 之后：

```smali
iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;
invoke-static {v2}, Lcom/moran/reader/FontStore;->getTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
move-result-object v3
invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
```

### 6. 应用字体后刷新阅读页

新增 `onResume`，在 picker 返回后检测到字体变化就 `recreate()`（`onPause` 已保存进度）：

```smali
.method protected onResume()V
    .locals 1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V
    invoke-static {}, Lcom/moran/reader/FontStore;->consumeChanged()Z
    move-result v0
    if-eqz v0, :cond_font_resume
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->recreate()V
    :cond_font_resume
    return-void
.end method
```

## 为什么用反射设置 Typeface

Android 17（API 37）的 `Paint.setTypeface(Typeface)` 返回类型是 `Typeface`，而旧版本返回 `void`。
如果 smali 里写死 `->setTypeface(...)V`，在 API 37 上会：

```
NoSuchMethodError: No virtual method setTypeface(Typeface;)V in class Landroid/text/TextPaint;
```

所以 `FontStore.applyTypeface(Paint, Typeface)` 用 `Paint.class.getMethod("setTypeface", Typeface.class)`
反射调用，两种签名都能用。

## 构建步骤

环境：Android SDK build-tools 36.0.0、平台 android-37、JDK 17+（Android Studio JBR 即可）。

```powershell
# 1. 反编译
java -jar apktool.jar d -f -o apktool CaiYue-1.8-debug.apk

# 2. 修改 AndroidManifest.xml / apktool.yml（版本号 19 / 1.9）/ 上面 6 处 smali

# 3. 编译新增 Java 类
javac --release 17 -encoding UTF-8 -cp android.jar -d classes `
  patches/font-support/src/com/moran/reader/FontStore.java `
  patches/font-support/src/com/moran/reader/FontPickerActivity.java
d8.bat --lib android.jar --min-api 26 --output dex classes/**/*.class

# 4. 回编 APK
java -jar apktool.jar b -f -o CaiYue-1.9-unsigned.apk apktool

# 5. 加 classes4.dex（不要覆盖原 classes.dex）
python -c "import zipfile,shutil; shutil.copyfile('CaiYue-1.9-unsigned.apk','CaiYue-1.9-py.apk'); zipfile.ZipFile('CaiYue-1.9-py.apk','a',zipfile.ZIP_DEFLATED).write('dex/classes.dex','classes4.dex')"

# 6. 对齐 + 签名
zipalign.exe -f -p 4 CaiYue-1.9-py.apk CaiYue-1.9-aligned.apk
apksigner.bat sign --ks debug.keystore --ks-pass pass:android --key-pass pass:android `
  --out CaiYue-1.9-font.apk CaiYue-1.9-aligned.apk
```

## 数据迁移说明

原 APK 的 debug 签名与本次不同，`adb install -r` 会报 `INSTALL_FAILED_UPDATE_INCOMPATIBLE`。
本次在真机上按下面步骤保留数据：

```bash
# 1. 备份（应用是 debuggable，可直接 run-as）
adb exec-out run-as com.moran.reader tar cf - -C /data/data/com.moran.reader . > caiyue-data.tar

# 2. 完整卸载（-k 仍会因签名不同无法覆盖安装）
adb uninstall com.moran.reader
adb install CaiYue-1.9-font.apk

# 3. 恢复
adb push caiyue-data.tar /data/local/tmp/caiyue-data.tar
adb shell run-as com.moran.reader tar xf /data/local/tmp/caiyue-data.tar -C /data/data/com.moran.reader
```

实测恢复 22 本书、阅读进度、染色规则、收藏、书签、每本书设置均正常。

## 已知限制

- 系统「字体样式」选择的字体如果没有注册进系统字体配置（例如本机的 `HuayingMinchoOld`），第三方应用无法通过
  `Typeface` / `SystemFonts` 读到，只能导入字体文件。
- 导入的字体只对彩阅生效，不改系统字体。
- 导入的 `.ttc` 使用第 0 个字面（`Typeface.createFromFile` 的行为）。
- 字体文件保存在应用私有目录，卸载应用会删除。
