# The Gradle heap (-Xmx8G) gets builds OOM-killed on the dev machine

- **Noted:** 2026-12-09 — two parallel ship-parallel agents each built the Android app
- **Theme:** tooling
- **Area:** tooling
- **Blocks release:** no

`android/gradle.properties` sets `org.gradle.jvmargs=-Xmx8G -XX:MaxMetaspaceSize=4G`. The
development machine has 10 GB of RAM. On 2026-12-09 the kernel OOM killer killed Gradle twice
(about 3.8 GB RSS each, swap full), which took the whole Claude Code session down with it. A
machine-local `~/.gradle/gradle.properties` now caps Gradle at 3 GB and the Kotlin daemon at
1 GB, but a fresh machine or a CI runner still reads 8 GB.

**Fix:** lower the project's value to what the build really needs (measure a release
`appbundle` under `-Xmx3g`), and add a `kotlin.daemon.jvmargs` cap. Have `ship-parallel` §2
tell agents to run one Gradle build at a time and `./gradlew --stop` after it.

**Acceptance:** `flutter build appbundle --release` succeeds with the lowered value and no
user-level override; two agents building in parallel do not trigger the OOM killer.
