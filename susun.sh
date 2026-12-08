#!/usr/bin/env bash
# Jalankan sekali dari root repo: susun file ke struktur proyek Android.
set -euo pipefail
[ -f settings.gradle.kts ] && [ ! -e app ] || { echo "Jalankan di root repo yang belum disusun."; exit 1; }

pindah() { local d=$1; shift; mkdir -p "$d"; mv -- "$@" "$d/"; }
M=app/src/main
J=$M/java/moe/nnka/nethunter

pindah app build.gradle.kts
mv "build.gradle (4).kts" build.gradle.kts
pindah gradle libs.versions.toml gradle-daemon-jvm.properties
pindah gradle/wrapper gradle-wrapper.jar gradle-wrapper.properties
pindah $M AndroidManifest.xml
pindah $J MainActivity.kt DynamicLoader.kt NnkaConstant.kt
pindah $J/fragment HomeFragment.kt TerminalFragment.kt
pindah $J/viewmodel HomeViewModel.kt TerminalViewModel.kt
pindah $J/runtime SingletonKaliDownloader.kt
pindah app/src/test/java/moe/nnka/nethunter ExampleUnitTest.kt
pindah app/src/androidTest/java/moe/nnka/nethunter ExampleInstrumentedTest.kt
pindah $M/res/layout activity_main.xml fragment_home.xml fragment_terminal.xml
pindah $M/res/values colors.xml strings.xml themes.xml
pindah $M/res/drawable ic_home.xml ic_terminal.xml bg_nav_bar.xml ic_launcher.jpg
pindah $M/res/color nav_item_color.xml
pindah $M/res/menu bottom_nav_menu.xml
pindah $M/res/xml backup_rules.xml data_extraction_rules.xml
pindah $M/keepRules rules.keep
pindah $M/jniLibs/arm64-v8a libloader.so libnethunter.so libpruntime.so libtar.so libxz.so
pindah $M/rust Cargo.toml Cargo.lock
pindah $M/rust/src lib.rs

# libnethunter.so sudah jadi, jadi task Rust (path NDK milik pembuat asli) dibuang.
sed -i.bak '/^tasks.register<Exec>("buildRust")/,/^dependencies {/{/^dependencies {/!d;}' app/build.gradle.kts
rm app/build.gradle.kts.bak
chmod +x gradlew
echo "Selesai. Build: ./gradlew assembleDebug"
