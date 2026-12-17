param([string]$stage = "stageA")
$ErrorActionPreference = "Stop"
$root = "C:\Users\Administrator\Documents\deepseek-harness\default-workspace"
$v2 = Join-Path $root "caiyue\_work\v2"
$sdk = "C:\Users\Administrator\AppData\Local\Android\Sdk"
$bt = Join-Path $sdk "build-tools\36.0.0"
$javaHome = "C:\Program Files\Android\Android Studio\jbr"
$env:JAVA_HOME = $javaHome
$androidJar = Join-Path $sdk "platforms\android-37.0\android.jar"
$out = Join-Path $v2 "build"
$py = "C:\Users\Administrator\.dsh\dsh-runtimes\dsh-next-primary-runtime\dependencies\python\python.exe"

Remove-Item (Join-Path $out "classes4"), (Join-Path $out "classes5"), (Join-Path $out "dex4"), (Join-Path $out "dex5"), (Join-Path $out "stubs") -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path (Join-Path $out "classes4"), (Join-Path $out "classes5"), (Join-Path $out "dex4"), (Join-Path $out "dex5"), (Join-Path $out "stubs") | Out-Null

# compile stubs for existing app classes used by new code (not packaged)
$stubSources = @(Get-ChildItem (Join-Path $v2 "stubs") -Recurse -Filter *.java -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName })
if ($stubSources.Count -gt 0) {
    & "$javaHome\bin\javac.exe" --release 17 -encoding UTF-8 -cp $androidJar -d (Join-Path $out "stubs") $stubSources
    if ($LASTEXITCODE -ne 0) { throw "javac stubs failed" }
    & "$javaHome\bin\jar.exe" cf (Join-Path $out "stubs.jar") -C (Join-Path $out "stubs") .
    if ($LASTEXITCODE -ne 0) { throw "jar stubs failed" }
}

# v1.9 patch classes live in classes4
$src4 = @(Get-ChildItem (Join-Path $v2 "src4") -Recurse -Filter *.java -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName })
if ($src4.Count -gt 0) {
    & "$javaHome\bin\javac.exe" --release 17 -encoding UTF-8 -cp $androidJar -d (Join-Path $out "classes4") $src4
    if ($LASTEXITCODE -ne 0) { throw "javac classes4 failed" }
    & "$javaHome\bin\jar.exe" cf (Join-Path $out "classes4.jar") -C (Join-Path $out "classes4") .
    if ($LASTEXITCODE -ne 0) { throw "jar classes4 failed" }
    & (Join-Path $bt "d8.bat") --lib $androidJar --min-api 26 --output (Join-Path $out "dex4") (Join-Path $out "classes4.jar")
    if ($LASTEXITCODE -ne 0) { throw "d8 classes4 failed" }
}

# new v2 classes live in classes5
$src5 = @(Get-ChildItem (Join-Path $v2 "src") -Recurse -Filter *.java -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName })
$cp5 = $androidJar + ";" + (Join-Path $out "stubs") + ";" + (Join-Path $out "classes4")
& "$javaHome\bin\javac.exe" --release 17 -encoding UTF-8 -cp $cp5 -d (Join-Path $out "classes5") $src5
if ($LASTEXITCODE -ne 0) { throw "javac classes5 failed" }
& "$javaHome\bin\jar.exe" cf (Join-Path $out "classes5.jar") -C (Join-Path $out "classes5") .
if ($LASTEXITCODE -ne 0) { throw "jar classes5 failed" }
& (Join-Path $bt "d8.bat") --lib $androidJar --classpath ("{0};{1}" -f (Join-Path $out "stubs.jar"), (Join-Path $out "classes4.jar")) --min-api 26 --output (Join-Path $out "dex5") (Join-Path $out "classes5.jar")
if ($LASTEXITCODE -ne 0) { throw "d8 classes5 failed" }

$unsigned = Join-Path $out "base-unsigned.apk"
& "$javaHome\bin\java.exe" -jar (Join-Path $root "_tools\apktool.jar") b -f -o $unsigned (Join-Path $v2 "apktool")
if ($LASTEXITCODE -ne 0) { throw "apktool build failed" }

$withdex = Join-Path $out "withdex.apk"
$zipcode = @"
import zipfile, shutil, os
src = r'$unsigned'
dst = r'$withdex'
shutil.copyfile(src, dst)
z = zipfile.ZipFile(dst, 'a', zipfile.ZIP_DEFLATED)
for name, dex in [('classes4.dex', r'$out\dex4\classes.dex'), ('classes5.dex', r'$out\dex5\classes.dex')]:
    if os.path.exists(dex):
        z.write(dex, name)
z.close()
print('dex entries:', [n for n in zipfile.ZipFile(dst).namelist() if n.endswith('.dex')])
"@
& $py -c $zipcode
if ($LASTEXITCODE -ne 0) { throw "append dex failed" }

$aligned = Join-Path $out "aligned.apk"
& (Join-Path $bt "zipalign.exe") -f -p 4 $withdex $aligned
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }

$final = Join-Path $out ("CaiYue-2.1.1-$stage.apk")
& (Join-Path $bt "apksigner.bat") sign --ks (Join-Path $root "caiyue\_work\debug.keystore") --ks-pass pass:android --key-pass pass:android --out $final $aligned
if ($LASTEXITCODE -ne 0) { throw "sign failed" }

& (Join-Path $bt "apksigner.bat") verify --print-certs $final | Select-Object -First 3
& (Join-Path $bt "aapt2.exe") dump badging $final | Select-Object -First 2
Write-Output ("OK " + $final)
Write-Output ("SIZE " + (Get-Item $final).Length)
