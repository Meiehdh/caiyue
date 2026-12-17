# 源码与构建

这是 v2.1.1 的完整解码源码，外加构建脚本、基线 APK、补丁包和签名密钥。
它是 **apktool 补丁工程**，不是可 `gradlew assembleRelease` 的 Gradle 工程。

## 目录

```text
apktool/                  v2.1.1 的完整解码 APK 树（含 smali / 资源 / assets）
src/                      classes5 源码（新 UI、V2ReaderMenu 等）
src4/                     classes4 源码（字体、主题、纸纹）
stubs/                    编译期 stub（不打包进 APK）
build.ps1                 编译 stub/classes4/classes5 → d8 → apktool → zipalign → apksigner
PATCH-README.md           增量补丁说明（v1.9 → v2.1.1）
CaiYue-2.1.1-patch-source.zip   同一补丁集合的压缩包（含 v1.9 基线）
baseline/CaiYue-1.9-font.apk    基线安装包
keystore/debug.keystore          与 v1.9/v2.0/v2.1 相同的 debug 签名
tools/apktool.jar                apktool 2.11.1
```

## 依赖

- JDK 17（Android Studio 的 JBR 即可）
- Android SDK build-tools 36.0.0
- Android SDK platform `android-37.0` 的 `android.jar`
- Android 设备/模拟器（可选，用于验证）
- Python 3（脚本里用了本机 bundled Python 的绝对路径）
- `tools/apktool.jar` 已在仓库内

## 构建

`build.ps1` 里有原机器的绝对路径，构建前需要改这几处：

```powershell
$root = "<你的仓库根目录>"
$v2 = Join-Path $root "caiyue\_work\v2"   # 本源码目录的实际路径
$sdk = "<Android SDK 路径>"
$javaHome = "<JDK 17 路径>"
$androidJar = "<android.jar 路径>"
$py = "<Python 3 路径>"
```

脚本还写死了：

```powershell
_tools\apktool.jar
```

如果按本目录构建，把 `apktool.jar` 换成 `source\tools\apktool.jar`（或者放一份到仓库根 `_tools/apktool.jar`）。

运行：

```powershell
$env:JAVA_HOME = '<JDK 17>'
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -stage local
```

输出在 `build/` 下，例如 `CaiYue-2.1.1-local.apk`。`build/` 是临时目录，`.gitignore` 已排除。

## 签名

`keystore/debug.keystore`：

- alias / 密码：`android` / `android`
- SHA-256：`de9faa18109b9414bf6170d34cdc2f839f24eadcee900c1a269ebf06aabd4eb6`

**v1.9、v2.0、v2.1、v2.1.1 都用这一把 debug 证书**，所以能直接覆盖安装并保留数据。  
这不是商店发布签名；如果要上架，需要换成自己的 release keystore。

## 补丁源码包

`CaiYue-2.1.1-patch-source.zip` 是另一个更小的发布件：

- 含 `src/`、`src4/`、`stubs/`、资源、字体、纸纹、三处阅读器 smali、v1.9 基线 APK、构建脚本、文档。
- 适合需要“从 v1.9 重新解码并打补丁”的人。
- 当前目录里的 `apktool/` 是已经解好并打好补丁的 **v2.1.1 完整树**；要改代码直接改这里即可。
- 两个来源的 `src/`、`src4/`、`stubs/` 应保持一致。

## 验证

- 安装：`adb install -r app/CaiYue-2.1.1.apk`（在仓库根目录执行时）。
- 覆盖安装后 22 本测试书、1 个文件夹、书签和进度保留。
- 关键交互：书架、设置、导入弹层、阅读菜单（顶部书签 / 底部目录·夜间·设置）、
  目录滚动、设置滚动、关闭按钮、书签面板、字体、染色规则。
- 版本：versionCode 22 / versionName 2.1.1。

更多实现细节见 `PATCH-README.md` 和仓库 `docs/HANDOFF-v2.1.1.md`、`docs/HANDOFF-v2.1.md`。
