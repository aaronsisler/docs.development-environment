# Java

| Installed By | .zshrc Needed | Version Manager | Alias Needed | Install & Build Tool |
| ------------ | ------------- | --------------- | ------------ | -------------------- |
| SDKMAN       | Yes           | SDKMAN          | No           | Maven                |

## SDKMAN

SDKMAN installs and switches between versions of Java, Maven and other JVM tools. Its lines must
stay at the very end of `~/.zshrc`.

We use **Amazon Corretto** (`-amzn` identifiers) everywhere: locally, in pipelines and in
production, so every environment runs the same JDK.

### Versions in use and installed

- Show the versions currently in use, for every tool

```bash
sdk current
```

- Show the Java version currently in use

```bash
sdk current java
```

- List all Java versions available, with installed ones marked `installed` and the one in use
  marked `>>>`. Corretto versions are listed under "Amazon"

```bash
sdk list java
```

- Find which Corretto releases are LTS by checking the [Amazon Corretto support calendar](https://aws.amazon.com/corretto/faqs/),
  where releases are marked `LTS`. Then use `sdk list java` to find that major version under
  "Amazon"; install its `-amzn` identifier.

- List all tools SDKMAN can install

```bash
sdk list
```

### Installing and switching

- Install a specific Corretto version. The identifier is `version-amzn`, as shown in
  `sdk list java`

```bash
sdk install java 25.0.1-amzn
```

- Use an installed version in the current shell session only

```bash
sdk use java 25.0.1-amzn
```

- Set the default version for new shell sessions

```bash
sdk default java 25.0.1-amzn
```

- Remove a version you no longer need

```bash
sdk uninstall java 21.0.5-amzn
```

- Patch releases: install the new patch explicitly, make it the default, then remove the old one.
  Avoid `sdk upgrade java`: it moves to SDKMAN's default Java, which is a different vendor
  (Temurin) and possibly a newer major version.

### Project versions

- Projects declare the Java and build tool versions they support in their build files, not in
  tool-specific files, so they build the same however Java was installed.
- Maven projects check the versions with the Maven Enforcer plugin (`requireMavenVersion`,
  `requireJavaVersion`). Building with an unsupported version fails immediately with a clear
  message; switch with `sdk use` or `sdk default` and build again.
- Gradle projects use the Gradle Wrapper (`./gradlew`) for the Gradle version, and a Java toolchain
  in the build file for the JDK, including the vendor (`JvmVendorSpec.AMAZON`).
- Install a global Maven through SDKMAN

```bash
sdk install maven
```

### Housekeeping

- Refresh the list of available versions

```bash
sdk update
```

- Update SDKMAN itself

```bash
sdk selfupdate
```

- Clear SDKMAN's download caches

```bash
sdk flush
```

### IntelliJ

- IntelliJ detects SDKMAN's JDKs. To add one by hand, point it to
  `~/.sdkman/candidates/java/<identifier>`.
