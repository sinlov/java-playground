[![gradle-codecov](https://github.com/sinlov/java-playground/actions/workflows/gradle-codecov.yml/badge.svg)](https://github.com/sinlov/java-playground/actions/workflows/gradle-codecov.yml)
[![codecov](https://codecov.io/gh/sinlov/java-playground/branch/main/graph/badge.svg)](https://codecov.io/gh/sinlov/java-playground)

# java-playground

- [https://github.com/sinlov/java-playground](https://github.com/sinlov/java-playground)

This is java playground

## env

| item | version | can use version |
|:------------|:--------|:------------------------|
| java        | 1.8+ | ![](https://img.shields.io/badge/-Java-007396?logo=Java&logoColor=white&style=) |
| jdk (runtime) | 17+ | Run Gradle 9 with JDK 17 or newer; Java sources target 1.8 |
| gradle      | 9.9.4 (wrapper) | [![](https://img.shields.io/badge/-Gradle-02303A?logo=Gradle&logoColor=white&style=)](https://gradle.org/install/) |
| junit       | 4.13.2 | [![](https://img.shields.io/maven-central/v/junit/junit.svg?label=latest%20release)](https://search.maven.org/search?q=g:junit%20AND%20a:junit) |

more package version see [package.gradle](package.gradle)

## use

```bash
# see base help
make help

# init check
make init

# test
make playgroundTest

# coverage report
make playgroundJacocoTestReport
```

- Tests use JUnit 4 through `junit-vintage-engine` on the JUnit Platform.
- Coverage HTML report: `playground/build/reports/jacocoHtml/index.html`.
- Coverage XML report: `playground/build/reports/jacoco/test/jacocoTestReport.xml`.
- Requires JDK 17+ to run Gradle 9; compiled Java sources remain compatible with Java 1.8.

# Module

## playground

use to same java code test for cook
