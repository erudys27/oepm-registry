# oepm-registry

Plain OO ABL packages — no Gradle files of their own — that play the role
of "things you can `oepm install`." This repo *is* a v1-style oepm
registry: a directory containing one subfolder per package, each with its
own `openedge-project.json` (see
[manifest-schema.md](https://github.com/erudys27/oepm/blob/main/docs/spec/manifest-schema.md)
in the tool repo).

Consuming projects point their `oepm { registryRoot.set(...) }` at a
clone of this repo — see the demo repo's `build.gradle.kts` for the
pattern, and its `gradle.properties`' `oepmRegistryRoot` for how to
override the path.

## Packages

- **`calculator-package/`** (`example.calculator`) — declares a dependency
  on `greeter-package` (`example.greeter`) in its own
  `openedge-project.json`, specifically to exercise **transitive**
  dependency resolution: `Calculator.cls`'s `Describe()` method genuinely
  calls `example.greeter.Greeter`, so this isn't just a metadata-only
  dependency declaration.
- **`greeter-package/`** (`example.greeter`) — a second, independent
  package. Nothing here depends on it being installed directly — it's
  reached transitively via `calculator-package` (or `double-calculator-package`,
  below).
- **`calculator-one-package/`** / **`calculator-two-package/`**
  (`example.calculatorone` / `example.calculatortwo`) — a version-conflict
  scenario: both depend on `example.greeter`, but with incompatible
  ranges (`^1.0.0` vs. `^2.0.0`).
- **`double-calculator-package/`** (`example.doubleCalculator`) — depends
  on both of the above, so *it* is what actually collides. From a project
  whose registry includes this repo, run
  `oepm install example.doubleCalculator` and watch `oepmInstall` fail
  loudly (`Version conflict for "example.greeter": ...`) instead of
  silently guessing. Confirm `openedge-project.json`'s `dependencies` is
  unchanged afterward — a failed install (including a failed
  `-PoepmAdd`) leaves the manifest exactly as it was.
- **`closer-package/`** / **`closer-two-package/`** — identical content,
  different folder names, both declaring `package_name: "example.closer"`.
  Installing `example.closer` fails loudly with "Multiple packages named
  ... found under registry root" instead of silently picking one.
- **`counter-package/`** — has no `package_name` in its
  `openedge-project.json` at all; installing it demonstrates `oepm`
  inferring `package_name` from the package's own `.cls` namespace and
  writing it back automatically.
- **`printer-package/`** — depends on `example.greeter ^2.0.0`, a version
  that doesn't exist in this registry (only `1.0.0` does). Installing it
  demonstrates a clean "version not found" failure, independent of any
  other package.

## Who uses these

The `oepm` tool's own functional tests do **not** depend on this repo —
they carry their own small, self-contained fixtures
(`src/functionalTest/resources/fixtures/` in the tool repo). This repo is
for the demo app and for manual/live exploration of `oepm`.
