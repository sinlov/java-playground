# AGENTS.md

## Toolchain

- Single Gradle module `:playground` (see `settings.gradle`). It is a cookbook of Java demos, not an application: there is no main entrypoint.
- Always use the committed wrapper `./gradlew` (Gradle 9.9.4).
- Gradle 9 requires JDK 17+ to run. The default `JAVA_HOME` on this machine is JDK 17. To select it explicitly: `JAVA_HOME=$(/usr/libexec/java_home -v 17) ./gradlew ...`.
- Java sources target 1.8 with UTF-8 encoding (`build.gradle`). Keep code Java 8 compatible even though builds run on JDK 17+.

## Build, test, coverage

- Full test suite: `./gradlew :playground:test` (or `make playgroundTest`).
- Single test class: `./gradlew :playground:test --tests "com.sinlov.java.playground.utils.HexUtilsTest"`.
- `playground/build.gradle` sets `failFast = true`: the first failing test aborts the run.
- `playground/build.gradle` passes `--add-opens=java.base/java.lang=ALL-UNNAMED` to test JVMs; cglib 3.3.0 needs it on JDK 17+ (`SayHiCGLibProxyTest`).
- Coverage report: `./gradlew :playground:jacocoTestReport` (task depends on `test`); HTML output is at `playground/build/reports/jacocoHtml/index.html`, XML at `playground/build/reports/jacoco/test/jacocoTestReport.xml`.
  Config is `gradle/jacoco/jacoco-simple.gradle` (JaCoCo 0.8.16), applied in `playground/build.gradle`. `gradle/jacoco/jacoco-anroid.gradle` is an unused Android template.
- CI (`.github/workflows/gradle-codecov.yml`, on push/PR to `main`) uses JDK 17 and runs `./gradlew playground:clean playground:test --info`, then `./gradlew playground:jacocoTestReport`, then uploads `playground/build/reports/jacoco/test/jacocoTestReport.xml` to Codecov.
- Make targets (`make help`): `make init` runs `./gradlew buildEnvironment`; also `make playgroundTest`, `make playgroundJacocoTestReport`, `make playgroundClean`, `make cleanAll`.

## Test conventions and quirks

- Tests use JUnit 4 (`org.junit.Test`, `org.junit.Assert`), executed on the JUnit Platform through `junit-vintage-engine` 5.14.5 (`test { useJUnitPlatform() }`) with `junit-platform-launcher` declared as a `testRuntimeOnly` dependency; Gradle 9 requires an explicit launcher on the test runtime classpath. Keep both; without the vintage engine existing tests silently stop running. TestNG is declared but unused.
- Tests live in `playground/src/test/java/com/sinlov/java/playground/<topic>/` mirroring `playground/src/main/java/...`. Shared test base helpers live in `playground/src/test/java/test/` (`TempTest`, `Temp`, `TempJob`, `RandomString`); many tests `extend TempTest`.
- The package `com.sinlov.java.playground.theadmode` and helper `TheadTestTemp` keep their (misspelled) names; don't "fix" them casually.
- Many demos are explanatory: tests often print to stdout, have commented-out assertions, or start background threads. Don't assume every test validates behavior.

## Dependencies

- Shared dependency versions are centralized in `package.gradle` under `test_implement`, `base_depend`, and `security_depend`; root `build.gradle` applies it to all subprojects. Add new libraries there and wire them in `playground/build.gradle`.
- Repositories use `mavenCentral()` in `build.gradle`; `jcenter()` was removed because Gradle 9 no longer provides it. No lint or formatter task is configured.
