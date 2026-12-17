# 给上传者 / 其他 AI 的说明

这个文件夹已经整理成一个可以直接成为 GitHub 仓库的目录。请把它完整上传到彩阅作者的 GitHub。

## 建议

- 仓库名：`caiyue-reader`（若作者已有仓库，则用现有仓库）
- 描述：`彩阅 v2.1.1：M3 纸感彩铅 Android 本地小说阅读器，APK + 完整补丁源码 + 文档 + 截图`
- 可见性：公开（除非作者另有要求）
- 默认分支：`main`
- 发布标签：`v2.1.1`
- 发布标题：`彩阅 v2.1.1`

不要另建一个空的 GitHub Release 后就结束；至少把 APK 和校验文件作为 Release 附件上传。

## 方式 A：使用 GitHub CLI（推荐）

```powershell
gh auth status
cd <这个文件夹>
git init
git add -A
git commit -m "CaiYue 2.1.1: APK, source, docs and screenshots"
git branch -M main
gh repo create caiyue-reader --public --source . --remote origin --push
gh release create v2.1.1 `
  app/CaiYue-2.1.1.apk `
  app/CaiYue-2.1.1.apk.sha256 `
  SHA256SUMS.txt `
  source/CaiYue-2.1.1-patch-source.zip `
  source/CaiYue-2.1.1-patch-source.zip.sha256 `
  --title "彩阅 v2.1.1" `
  --notes-file docs/release-notes-v2.1.1.md
```

如果作者已有仓库，不要 `gh repo create`；先添加 remote 或 clone 后覆盖/合并，再 commit + push。

## 方式 B：已有远端

```powershell
cd <这个文件夹>
git init
git add -A
git commit -m "CaiYue 2.1.1: APK, source, docs and screenshots"
git branch -M main
git remote add origin https://github.com/<作者账号>/caiyue-reader.git
git push -u origin main
```

作者已有仓库时先同步远端，避免 force push 覆盖已有历史。

## 上传后检查

- `README.md` 在仓库首页能正常显示，截图可见。
- `app/CaiYue-2.1.1.apk` 在仓库中；Release 里也挂了 APK。
- `source/CaiYue-2.1.1-patch-source.zip` 可下载，校验和与 `.sha256` 一致。
- Release 标题、tag、附件正确。
- 不要把手机里的书库、`shared_prefs`、备份 zip 或任何个人数据提交进去（本文件夹没有）。
- 这个仓库没有预先选择 App 级开源许可证；字体是 OFL。不要擅自替作者选 MIT/GPL 等许可证。

## 注意

- `source/apktool` 有约 7,600 个文件，请用 git CLI 上传；GitHub 网页拖拽可能不方便。
- 单个文件最大是 `source/apktool/assets/fonts/LXGWWenKai-Regular.ttf`（约 25 MB）和
  `source/tools/apktool.jar`（约 24 MB），都低于 GitHub 的 100 MB 限制，不需要 Git LFS。
- APK 是 debug 签名，APK 校验值以 `app/CaiYue-2.1.1.apk.sha256` 为准：
  `5f4fcf28a5b9539baf7e94d32c8219cfe0b0d87fbd308c5b656cd301d7cb113b`
- 源码的构建脚本里有原机器绝对路径（`C:\Users\...`、Android SDK、JBR、Python），
  重新构建前按 `source/README.md` 修改。
- `source/apktool/build` 是临时构建输出，未放进本文件夹；`.gitignore` 也排除了它。
