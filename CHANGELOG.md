# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## 2026-12-17

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v1.0.2`](#conventional_commit---v102)
 - [`melos` - `v8.11.1`](#melos---v8111)

---

#### `conventional_commit` - `v1.0.2`

 - **FIX**(conventional_commit): only treat a BREAKING CHANGE footer line as a breaking change ([#1141](https://github.com/invertase/melos/issues/1141)). ([4c4bca21](https://github.com/invertase/melos/commit/4c4bca21f2f8c1960f091fb0c15b2b257241db4f))

#### `melos` - `v8.11.1`

 - **FIX**: remove legacy pubspec_overrides.yaml entries before launching the local Melos ([#1143](https://github.com/invertase/melos/issues/1143)). ([14c2176a](https://github.com/invertase/melos/commit/14c2176af79bd67e1679a8d621797e83af3042fc))


## 2026-12-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v1.0.1`](#conventional_commit---v101)
 - [`melos` - `v8.11.0`](#melos---v8110)

---

#### `conventional_commit` - `v1.0.1`

 - **FIX**(conventional_commit): anchor header regex so free-form messages aren't parsed as conventional commits ([#1134](https://github.com/invertase/melos/issues/1134)). ([2462acfb](https://github.com/invertase/melos/commit/2462acfb754b9060d8e8c835a0cd7cd7d74b93f2))

#### `melos` - `v8.11.0`

 - **REFACTOR**: remove mockito, mustache_template, graphs, pub_updater, platform and prompts dependencies ([#1137](https://github.com/invertase/melos/issues/1137)). ([5431742a](https://github.com/invertase/melos/commit/5431742a25b91b2c46bc27e00c7d9869f5d4545c))
 - **REFACTOR**: replace cli_util with built-in logger and config dir lookup ([#1135](https://github.com/invertase/melos/issues/1135)). ([c69277ed](https://github.com/invertase/melos/commit/c69277edaf51addc389dbda1ffcbd5cfe7fc1345))
 - **FEAT**: add arrow-key mode to menu prompts ([#1138](https://github.com/invertase/melos/issues/1138)). ([7bb46a88](https://github.com/invertase/melos/commit/7bb46a88de70326df31e6760fc1995a7cdb2f570))


## 2026-12-02

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v1.0.0`](#conventional_commit---v100)
 - [`melos` - `v8.10.2`](#melos---v8102)

---

#### `conventional_commit` - `v1.0.0`

 - **FIX**(conventional_commit): preserve body text matching a footer ([#1126](https://github.com/invertase/melos/issues/1126)). ([c654e3a6](https://github.com/invertase/melos/commit/c654e3a6d58175ce04c9fa72fef1c117623e53e4))

#### `melos` - `v8.10.2`

 - **FIX**: suggest dart install for updates when installed with dart install ([#1131](https://github.com/invertase/melos/issues/1131)). ([9ad85897](https://github.com/invertase/melos/commit/9ad85897c23302b6b4f747f41e7ec6bc41490b32))
 - **FIX**(intellij): embed IDE templates to support standalone executables ([#1129](https://github.com/invertase/melos/issues/1129)). ([5b265239](https://github.com/invertase/melos/commit/5b2652391227c156523123237a8d1caf79e4dd94))
 - **FIX**(exec): set MELOS_PARENT_PACKAGE_* for example packages ([#1123](https://github.com/invertase/melos/issues/1123)). ([d11594c9](https://github.com/invertase/melos/commit/d11594c9c6fdf08bc9891abedb12b0453ad35832))
 - **DOCS**: fix drift found after the docs refresh ([#1122](https://github.com/invertase/melos/issues/1122)). ([bc76a6a6](https://github.com/invertase/melos/commit/bc76a6a6f11f683723c5fdeb485e101934b9db37))
 - **DOCS**: point the melos package README at the root contributing guide ([#1120](https://github.com/invertase/melos/issues/1120)). ([81e31c1c](https://github.com/invertase/melos/commit/81e31c1ce1bf6cb263ce3ed645fcbbd9282597cd))
 - **DOCS**: refresh Melos docs ([#1119](https://github.com/invertase/melos/issues/1119)). ([76235978](https://github.com/invertase/melos/commit/76235978fbbbf71edc6d17913ee5a4c75d9e9601))


## 2026-11-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.10.1`](#melos---v8101)

---

#### `melos` - `v8.10.1`

 - **FIX**(version): retain and increment build numbers in continuing prereleases ([#1117](https://github.com/invertase/melos/issues/1117)). ([1e23faf5](https://github.com/invertase/melos/commit/1e23faf519beb9e030c177a6eac1d698797af972))


## 2026-10-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.10.0`](#melos---v8100)

---

#### `melos` - `v8.10.0`

 - **FEAT**: ship agent skills with the melos package ([#1110](https://github.com/invertase/melos/issues/1110)). ([290a11f0](https://github.com/invertase/melos/commit/290a11f02b3fb33719812d8cb6018f0a5d0b282d))
 - **DOCS**: sync the docs with the current code and fix `init --packages` ([#1108](https://github.com/invertase/melos/issues/1108)). ([fb8b35bc](https://github.com/invertase/melos/commit/fb8b35bcc667aaae3ee3d62527a94c7dc97c76d6))


## 2026-09-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.9.0`](#melos---v890)

---

#### `melos` - `v8.9.0`

 - **REFACTOR**: remove the nullsafety package filter ([#1104](https://github.com/invertase/melos/issues/1104)). ([96fce8e8](https://github.com/invertase/melos/commit/96fce8e88ff7d7312c457a547bca5587874a1edc))
 - **PERF**: look up the published state of each package once when filtering ([#1097](https://github.com/invertase/melos/issues/1097)). ([cc270809](https://github.com/invertase/melos/commit/cc2708094d22875524ee74d9eaaefcc0e1393b96))
 - **FIX**: skip generating the IntelliJ IDE files in CI ([#1101](https://github.com/invertase/melos/issues/1101)). ([4993f592](https://github.com/invertase/melos/commit/4993f5920b13238124f1719c7d72c6c2fe0b8449))
 - **FIX**: correct the category and nullsafety keys of packageFilters ([#1096](https://github.com/invertase/melos/issues/1096)). ([5ef2eb29](https://github.com/invertase/melos/commit/5ef2eb29c07ecdf6a80159d54711ce68304fe182))
 - **FIX**: keep colors in the output of nested Melos commands ([#1095](https://github.com/invertase/melos/issues/1095)). ([6424bc2d](https://github.com/invertase/melos/commit/6424bc2d9fbfcb734f2a3f3e8fea9bc1875f3754))
 - **FIX**: expand the package environment variables in exec scripts ([#1094](https://github.com/invertase/melos/issues/1094)). ([c0c21c16](https://github.com/invertase/melos/commit/c0c21c1640af2d22bf8e0b23d742f52f0944bc5d))
 - **FIX**: respect sdkPath when resolving and launching the local Melos installation ([#1081](https://github.com/invertase/melos/issues/1081)). ([00b80d27](https://github.com/invertase/melos/commit/00b80d2744b449aee497273d4a7a56c8e2711d64))
 - **FIX**: detect Flutter packages through the workspace dependency graph ([#1089](https://github.com/invertase/melos/issues/1089)). ([c8f7ed7d](https://github.com/invertase/melos/commit/c8f7ed7db825cd1cc0b74712305c60d4ef118172))
 - **FEAT**: skip packages with unchanged sources in exec ([#1102](https://github.com/invertase/melos/issues/1102)). ([3ffd2900](https://github.com/invertase/melos/commit/3ffd29009dbeb2e56127aa1b755879b918c35030))
 - **FEAT**: add a dependsOn option to declare dependencies between scripts ([#1100](https://github.com/invertase/melos/issues/1100)). ([e216495a](https://github.com/invertase/melos/commit/e216495aca2fa46c8deefdf6ae7e69dc67192c4b))
 - **FEAT**: add a markSharedDependencies option to mark shared dependencies with a comment ([#1099](https://github.com/invertase/melos/issues/1099)). ([5ad49d3b](https://github.com/invertase/melos/commit/5ad49d3b88f36ab1ddb5248c0ca75a8eb619946b))
 - **FEAT**: treat the no tests ran exit code as a success in exec and test ([#1098](https://github.com/invertase/melos/issues/1098)). ([0f3075e0](https://github.com/invertase/melos/commit/0f3075e0a81589f306628053320511989e280f71))
 - **FEAT**: add a --post-filter option to filter included dependents and dependencies ([#1093](https://github.com/invertase/melos/issues/1093)). ([0507f65f](https://github.com/invertase/melos/commit/0507f65fbff5fe648f3892107cf10c107b96db83))
 - **FEAT**: add a cherry-pick command for releasing from hot-fix branches ([#1091](https://github.com/invertase/melos/issues/1091)). ([912374b5](https://github.com/invertase/melos/commit/912374b5f4cdfb097e0c63dedc72d3919fdb39bc))
 - **FEAT**: add a global --quiet option to only print warnings, errors and failed output ([#1092](https://github.com/invertase/melos/issues/1092)). ([f4228490](https://github.com/invertase/melos/commit/f42284901a3da9a538a63626d64d343986e2a157))
 - **FEAT**(intellij): allow configuring Flutter entry points ([#1090](https://github.com/invertase/melos/issues/1090)). ([f7307f3a](https://github.com/invertase/melos/commit/f7307f3a284f8d20edd12b131b6901fa5bee284f))
 - **FEAT**(version): add a --sign-off option for the version commit ([#1088](https://github.com/invertase/melos/issues/1088)). ([e773ac8c](https://github.com/invertase/melos/commit/e773ac8cce51d6611a7faa49ed979d290545d03c))
 - **DOCS**: clarify single package usage and update the migration instructions ([#1103](https://github.com/invertase/melos/issues/1103)). ([51c42c72](https://github.com/invertase/melos/commit/51c42c72bd36c6fbfd68274b3f906951fd7eb8a5))


## 2026-09-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.8.0`](#melos---v880)

---

#### `melos` - `v8.8.0`

 - **FEAT**(config): allow "x-" extension fields so YAML anchors validate ([#1085](https://github.com/invertase/melos/issues/1085)). ([02bfed68](https://github.com/invertase/melos/commit/02bfed681f10983a9e9f37b188efc82c65d12948))
 - **FEAT**(config): allow every command line option to be configured ([#1082](https://github.com/invertase/melos/issues/1082)). ([5fcc9867](https://github.com/invertase/melos/commit/5fcc9867fb8c69aaab1e785ae5fb5f7368bea5cb))
 - **FEAT**(intellij): generate Dart run and test configurations for pure Dart packages ([#1080](https://github.com/invertase/melos/issues/1080)). ([8a4e21b6](https://github.com/invertase/melos/commit/8a4e21b64168ba0d668a54af2deb6b2c66d7eab7))
 - **FEAT**: add --no-pub flag to bootstrap, test and analyze commands ([#1079](https://github.com/invertase/melos/issues/1079)). ([913ecbbe](https://github.com/invertase/melos/commit/913ecbbe258172b2c35d11d529727e74070801e4))


## 2026-09-09

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.7.0`](#melos---v870)

---

#### `melos` - `v8.7.0`

 - **FIX**(deps): Support cli_util 0.6 and pub_updater 0.6 ([#1075](https://github.com/invertase/melos/issues/1075)). ([31e79673](https://github.com/invertase/melos/commit/31e79673d4ef950ff547f73ce94260f17585e3a4))
 - **FEAT**(changed): add a `changed` command that lists the packages changed since a commit or tag ([#1076](https://github.com/invertase/melos/issues/1076)). ([0dfdce7b](https://github.com/invertase/melos/commit/0dfdce7b7b7ff44defa35cc1438dd31cf88800d4))


## 2026-08-29

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.6.0`](#melos---v860)

---

#### `melos` - `v8.6.0`

 - **FIX**: rename dependency toJson extensions to toYaml to avoid being shadowed by pubspec_parse 1.6.0 ([#1071](https://github.com/invertase/melos/issues/1071)). ([16b37cee](https://github.com/invertase/melos/commit/16b37cee96d8162a40d43f8aab6438c1d6679d2c))
 - **FEAT**(version): add workspaceTag option to tag lockstep releases with a single vX.Y.Z tag ([#1073](https://github.com/invertase/melos/issues/1073)). ([98527b43](https://github.com/invertase/melos/commit/98527b43a010934b453238d409d5397dcc941ba9))
 - **FEAT**(version): use plain vX.Y.Z tags for the root package when useRootAsPackage is enabled ([#1072](https://github.com/invertase/melos/issues/1072)). ([fbccd382](https://github.com/invertase/melos/commit/fbccd3826b5da16ceec9eeb5a2e540f6655ac80d))


## 2026-08-25

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.5.0`](#melos---v850)

---

#### `melos` - `v8.5.0`

 - **FEAT**(exec): add `--group-logs` to print per-package output once all packages finish ([#1066](https://github.com/invertase/melos/issues/1066)). ([32bca520](https://github.com/invertase/melos/commit/32bca5204c7def58f44340adddb9dc8227e33a2e))


## 2026-08-25

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.4.0`](#melos---v840)

---

#### `melos` - `v8.4.0`

 - **FIX**(publish): only report success when dart pub exits 0 ([#1061](https://github.com/invertase/melos/issues/1061)). ([995f32bb](https://github.com/invertase/melos/commit/995f32bb3c4318f05beebe2c94e0abfef77da76d))
 - **FEAT**(publish): add --skip-validation flag ([#1064](https://github.com/invertase/melos/issues/1064)). ([c8c1c105](https://github.com/invertase/melos/commit/c8c1c1057e577bff987cf469589822cbf4f686be))
 - **FEAT**(version): avoid cascading releases when dependent constraints allow updated version ([#1063](https://github.com/invertase/melos/issues/1063)). ([bf3c27b7](https://github.com/invertase/melos/commit/bf3c27b7b4b3247df9d684a8621c8121bf496995))


## 2026-08-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.3.0`](#melos---v830)

---

#### `melos` - `v8.3.0`

 - **FIX**(intellij): honor PUB_CACHE when generating IDE files ([#1059](https://github.com/invertase/melos/issues/1059)). ([4c2fa471](https://github.com/invertase/melos/commit/4c2fa471d465a844d4ff920a1134cb6acf70096e))
 - **FIX**(version): honour `--yes` for manual versioning prompts ([#1058](https://github.com/invertase/melos/issues/1058)). ([ad39d0ff](https://github.com/invertase/melos/commit/ad39d0ffd35329863555261611a95f71a122187d))
 - **FEAT**(version): add optional fixed versioning mode ([#1056](https://github.com/invertase/melos/issues/1056)). ([9af2ac1d](https://github.com/invertase/melos/commit/9af2ac1d4c180f2aeb824b957ff105e94fb54d74))


## 2026-07-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.2.2`](#melos---v822)

---

#### `melos` - `v8.2.2`

 - **FIX**(scripts): expand env variables inherited from a parent melos process on Windows ([#1054](https://github.com/invertase/melos/issues/1054)). ([705819d0](https://github.com/invertase/melos/commit/705819d0b66029544e81fac0dd9020ffba97b208))


## 2026-07-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.2.1`](#melos---v821)

---

#### `melos` - `v8.2.1`

 - **FIX**(scripts): expand `env` variables regardless of the platform shell ([#1050](https://github.com/invertase/melos/issues/1050)). ([8188958d](https://github.com/invertase/melos/commit/8188958d46cf5b245badb865103908b39f2be43e))
 - **FIX**(deps): require cli_launcher ^0.3.3+2 for Flutter workspace relaunch fix ([#1047](https://github.com/invertase/melos/issues/1047)). ([396e32dc](https://github.com/invertase/melos/commit/396e32dca009d913153d4a92af64d690c88b4509))


## 2026-07-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.2.0`](#melos---v820)

---

#### `melos` - `v8.2.0`

 - **FIX**(version): handle quoted range constraints in dependent rewrites ([#1041](https://github.com/invertase/melos/issues/1041)). ([feef7e61](https://github.com/invertase/melos/commit/feef7e61235574ab00bd85d342686a3daab3c89f))
 - **FEAT**(analyze): default to --fatal-infos for dart and flutter ([#1043](https://github.com/invertase/melos/issues/1043)). ([adee9d5e](https://github.com/invertase/melos/commit/adee9d5e382035921f6dd23b4634eaffb32402cb))
 - **DOCS**(version): fix comment style in dependency rewrite ([#1044](https://github.com/invertase/melos/issues/1044)). ([334ffd62](https://github.com/invertase/melos/commit/334ffd627cd1dcee210c65eb276ea5da656ebfa4))


## 2026-07-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v8.1.0`](#melos---v810)

---

#### `melos` - `v8.1.0`

 - **FIX**(analyze): restore melos analyze command ([#1037](https://github.com/invertase/melos/issues/1037)). ([541fbd99](https://github.com/invertase/melos/commit/541fbd99d281070509685e0b694d3f269700a837))
 - **FIX**: Exclude docs-only commits from version bumping ([#1035](https://github.com/invertase/melos/issues/1035)). ([3cd4ab69](https://github.com/invertase/melos/commit/3cd4ab69d9f28d071bf357956b0b45920e1277a5))
 - **FEAT**(melos): add melos test command ([#1038](https://github.com/invertase/melos/issues/1038)). ([7e28dde4](https://github.com/invertase/melos/commit/7e28dde4fc61bc36e761a5087d3d2efc4374feaa))
 - **FEAT**(intellij): configure generated script run prefixes ([#1036](https://github.com/invertase/melos/issues/1036)). ([f54c82fd](https://github.com/invertase/melos/commit/f54c82fdebad3edf48fa021feff954969ae4e599))


## 2026-06-23

### Changes

---

Packages with breaking changes:

 - [`melos` - `v8.0.0`](#melos---v800)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v8.0.0`

 - **FIX**(scripts): run nested melos commands without a global installation ([#1031](https://github.com/invertase/melos/issues/1031)). ([efcd5ced](https://github.com/invertase/melos/commit/efcd5cede0155c96e0a13e09c6f8d0939da1abba))
 - **FIX**: include commits in changelog when graduating a pre-release ([#1028](https://github.com/invertase/melos/issues/1028)). ([850d5ca3](https://github.com/invertase/melos/commit/850d5ca3a832ee65ef8716fab1b2d150fd477e20))
 - **FIX**: give a helpful error for unquoted script steps with a colon ([#1029](https://github.com/invertase/melos/issues/1029)). ([648e26d8](https://github.com/invertase/melos/commit/648e26d8f0227368c146a2e20d5fd9dc85d5b9a5))
 - **FIX**: require cli_launcher ^0.3.3+1 for workspace null-check fix ([#1027](https://github.com/invertase/melos/issues/1027)). ([e36402fc](https://github.com/invertase/melos/commit/e36402fc815ed89e801b5a0d3cd2474704842523))
 - **FIX**: only suggest updates compatible with the current Dart SDK ([#1026](https://github.com/invertase/melos/issues/1026)). ([434ce85e](https://github.com/invertase/melos/commit/434ce85ec4b2a52c4fe39625f414acbe24052021))
 - **FEAT**: add option to group changelog commits by type ([#1030](https://github.com/invertase/melos/issues/1030)). ([6eaa2c1d](https://github.com/invertase/melos/commit/6eaa2c1dc59e2df97cdf729ab445e16ae66a4f21))
 - **FEAT**: add pubServer config option to melos publish ([#1024](https://github.com/invertase/melos/issues/1024)). ([7c5fce2f](https://github.com/invertase/melos/commit/7c5fce2fd92797dc60c3df0ab95de9a8f48599e3))
 - **BREAKING** **FIX**: retain and increment build numbers when versioning ([#1018](https://github.com/invertase/melos/issues/1018)). ([1ad65d73](https://github.com/invertase/melos/commit/1ad65d731dcfafd2027761667851d9159ab0a514))
 - **BREAKING** **FEAT**: configure exec command via "exec.command" ([#1025](https://github.com/invertase/melos/issues/1025)). ([03b2ed99](https://github.com/invertase/melos/commit/03b2ed99853afb79a169421b77b7579373d96f73))


## 2026-06-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.8.2`](#melos---v782)

---

#### `melos` - `v7.8.2`

 - **FIX**: replace deprecated applicationConfigHome with BaseDirectories ([#1022](https://github.com/invertase/melos/issues/1022)). ([8faf8acd](https://github.com/invertase/melos/commit/8faf8acd26f3ed153534b06c93b5ff337b142178))
 - **FIX**: Bump cli_util to 0.5.1 ([#1020](https://github.com/invertase/melos/issues/1020)). ([24b1b5a1](https://github.com/invertase/melos/commit/24b1b5a1776a58f2e0bf8b9d40acf34a1d6ff282))


## 2026-06-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.8.1`](#melos---v781)

---

#### `melos` - `v7.8.1`

 - **FIX**(deps): allow xml 7 via widened constraint ([#1016](https://github.com/invertase/melos/issues/1016)). ([5e1066f0](https://github.com/invertase/melos/commit/5e1066f0cc1dd8cbf680ebc0d017c7ce1711b883))


## 2026-05-25

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.8.0`](#melos---v780)

---

#### `melos` - `v7.8.0`

 - **FIX**(windows): strip leading blank lines from first CMD output chunk ([#1012](https://github.com/invertase/melos/issues/1012)). ([95781101](https://github.com/invertase/melos/commit/95781101a6e4eac91e77a02a0e20dc41b0ad994f))
 - **FIX**: resolve remaining Windows CI test failures ([#1013](https://github.com/invertase/melos/issues/1013)). ([47e3cb51](https://github.com/invertase/melos/commit/47e3cb51913f1786dee606ead14b61f70e216a7e))
 - **FIX**: make tests pass on Windows ([#1011](https://github.com/invertase/melos/issues/1011)). ([1c8dbf37](https://github.com/invertase/melos/commit/1c8dbf37fad37c0ecbb631df93068aebbba83044))
 - **FEAT**(scripts): add stdio: inherit for interactive scripts ([#1010](https://github.com/invertase/melos/issues/1010)). ([5a41c649](https://github.com/invertase/melos/commit/5a41c64982b6e279becbe845d61b091a5ea38395))


## 2026-05-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.7.0`](#melos---v770)

---

#### `melos` - `v7.7.0`

 - **FIX**(bootstrap): apply `dependencyOverridePaths` to workspace pubspec_overrides.yaml ([#1008](https://github.com/invertase/melos/issues/1008)). ([f075b271](https://github.com/invertase/melos/commit/f075b271b36b7ea15d679367f965128a8c04e677))
 - **FEAT**: add `pubGetArgs` to `BootstrapCommandConfigs` ([#1007](https://github.com/invertase/melos/issues/1007)). ([1d9dddf5](https://github.com/invertase/melos/commit/1d9dddf54e521779fde9b64fa4a0fa61d8b13a5f))


## 2026-05-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.6.0`](#melos---v760)

---

#### `melos` - `v7.6.0`

 - **FEAT**(intellij): add runArguments support for IntelliJ run configurations ([#1005](https://github.com/invertase/melos/issues/1005)). ([5012a00b](https://github.com/invertase/melos/commit/5012a00bd0b6ce59d03674b65e0fe10f3fa806ff))


## 2026-04-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.5.1`](#melos---v751)

---

#### `melos` - `v7.5.1`

 - **FIX**: Make `melos version --ignore` correctly filter packages ([#1001](https://github.com/invertase/melos/issues/1001)). ([e03d1cba](https://github.com/invertase/melos/commit/e03d1cbaac42f9e4d30d1b46fd44454c225d17df))


## 2026-03-24

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.5.0`](#melos---v750)

---

#### `melos` - `v7.5.0`

 - **FIX**: Resolve workspace root correctly for cli_launcher ([#993](https://github.com/invertase/melos/issues/993)). ([020d90c4](https://github.com/invertase/melos/commit/020d90c4c0ec35ad07e405d763fb7fec8229d746))
 - **FIX**: Bump cli_launher to 0.3.3. ([c44c62f8](https://github.com/invertase/melos/commit/c44c62f8546129d67a773df795276d215d1a2ad0))
 - **FEAT**: Support package filter options for melos run ([#994](https://github.com/invertase/melos/issues/994)). ([b56c95ac](https://github.com/invertase/melos/commit/b56c95ac5b0c83185254986a6e27c1e29396a520))


## 2026-03-16

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.4.1`](#melos---v741)

---

#### `melos` - `v7.4.1`

 - **FIX**: Bump cli_launcher to 0.3.3. ([c44c62f8](https://github.com/invertase/melos/commit/c44c62f8546129d67a773df795276d215d1a2ad0))
 - **FIX**: Cancel running processes when `failFast` is triggered ([#987](https://github.com/invertase/melos/issues/987)). ([8344e7f1](https://github.com/invertase/melos/commit/8344e7f1152d9f098aee08061eff5d6896af9128))
 - **FIX**: Support melos installed via `dart install` ([#989](https://github.com/invertase/melos/issues/989)). ([f4f6423f](https://github.com/invertase/melos/commit/f4f6423fd8a9554279501e6a99edb429e2ca9c56))

## 2026-01-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.4.0`](#melos---v740)

---

#### `melos` - `v7.4.0`

 - **FEAT**: Support tag_pattern based versioning in git dependencies ([#982](https://github.com/invertase/melos/issues/982)). ([649026ef](https://github.com/invertase/melos/commit/649026efb1d76ec607734097d13c8d9222780fac))
 - **FEAT**: Changed execution ordering from relying on strongly related components to layered topologic sort ([#977](https://github.com/invertase/melos/issues/977)). ([9a9dfd9d](https://github.com/invertase/melos/commit/9a9dfd9d5076f1fe5853f2c935d2d8a21161ff80))
 - **FEAT**: Changed from topological sort to layered topologic sort for orderDependents ([#976](https://github.com/invertase/melos/issues/976)). ([6c2e3441](https://github.com/invertase/melos/commit/6c2e3441165be51ec90d592ae294941bf9cd68a1))
 - **FEAT**: Retry (with backoff) when executing commands against repo ([#971](https://github.com/invertase/melos/issues/971)). ([c159a681](https://github.com/invertase/melos/commit/c159a6810d8cbe6d421dbd01bb9e792c7849a9a2))
 - **FEAT**: recursively discover packages in nested workspaces ([#968](https://github.com/invertase/melos/issues/968)). ([d15b553d](https://github.com/invertase/melos/commit/d15b553d5edf2cad2c96153ac35841ba4eb300ef))
 - **DOCS**: add supabase codegen package ([#969](https://github.com/invertase/melos/issues/969)). ([79876a61](https://github.com/invertase/melos/commit/79876a6167fa8442215102bb05ba3e3d76918031))


## 2025-10-23

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.3.0`](#melos---v730)

---

#### `melos` - `v7.3.0`

 - **FEAT**: add groups config for scripts and `--group`option ([#963](https://github.com/invertase/melos/issues/963)). ([47982d9b](https://github.com/invertase/melos/commit/47982d9bb226198f54c697500852c0262aee4230))
 - **FEAT**: add option to opt-out of Intellij `runConfiguration` generation ([#962](https://github.com/invertase/melos/issues/962)). ([6bc8c246](https://github.com/invertase/melos/commit/6bc8c2466ed2f51b9ede214a544b62888b84ee33))


## 2025-10-15

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.2.0`](#melos---v720)

---

#### `melos` - `v7.2.0`

 - **FIX**: Prevent subsequent packages from executing after failure when failFast is enabled ([#957](https://github.com/invertase/melos/issues/957)). ([4af312d6](https://github.com/invertase/melos/commit/4af312d6f0eb7e6b53ed9f148f08183a9aee7ea3))
 - **FIX**: Melos accept relative flag for list column ([#956](https://github.com/invertase/melos/issues/956)). ([c46ef15c](https://github.com/invertase/melos/commit/c46ef15c1447509dfdb3d903c4e37d707313dd20))
 - **FIX**: Support numbers as pre release  ([#943](https://github.com/invertase/melos/issues/943)). ([2591ab7f](https://github.com/invertase/melos/commit/2591ab7f2e227aba3de6c795d8c53480f45da9fa))
 - **FEAT**: add private property for scripts ([#954](https://github.com/invertase/melos/issues/954)). ([120d5e01](https://github.com/invertase/melos/commit/120d5e01cb9adc69ed939f75ca81b6c1eec2c54c))
 - **FEAT**: add --json flag to list scripts in json format ([#953](https://github.com/invertase/melos/issues/953)). ([183e0ef1](https://github.com/invertase/melos/commit/183e0ef130bc315e5c00c53099592d28f7737c72))
 - **FEAT**: Add --list flag to run command ([#947](https://github.com/invertase/melos/issues/947)). ([eb4f325f](https://github.com/invertase/melos/commit/eb4f325f53498ac5876dfe80731673e6b353972b))
 - **FEAT**: add functionality to keep custom intellij modules ([#949](https://github.com/invertase/melos/issues/949)). ([e8f6fc49](https://github.com/invertase/melos/commit/e8f6fc49037ae826c344c8022d69794fc12d8092))
 - **FEAT**(scripts): allow overriding default scripts with custom ones ([#945](https://github.com/invertase/melos/issues/945)). ([1c3045f0](https://github.com/invertase/melos/commit/1c3045f0d556a617cc7138b8fb3379472d778b4b))
 - **FEAT**: mermaid version of melos list --gviz ([#942](https://github.com/invertase/melos/issues/942)). ([ddd19aeb](https://github.com/invertase/melos/commit/ddd19aeb4ac1401620d721b798814d6e95757fd7))
 - **DOCS**: Add maplibre package to README and index ([#946](https://github.com/invertase/melos/issues/946)). ([28374589](https://github.com/invertase/melos/commit/283745898aceaf1d1ebc5a63e60012872ad3c84e))


## 2025-09-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.1.1`](#melos---v711)

---

#### `melos` - `v7.1.1`

 - **FIX**: Allow underscore as packagename ([#936](https://github.com/invertase/melos/issues/936)). ([8cae3163](https://github.com/invertase/melos/commit/8cae3163c886d2baa77750827590989401ea6705))


## 2025-08-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.1.0`](#melos---v710)

---

#### `melos` - `v7.1.0`

 - **FEAT**: Add useRootAsPackage for Melos 7.x root package support ([#927](https://github.com/invertase/melos/issues/927)). ([ade8443d](https://github.com/invertase/melos/commit/ade8443d7194dc3c6caa124467eb6af498364974))


## 2025-08-15

### Changes

---

Packages with breaking changes:

 - [`melos` - `v7.0.0`](#melos---v700)

---

#### `melos` - `v7.0.0`
This version has all the changes from the `7.0.0-dev.x` releases, and is the first stable release
of Melos that uses the Pub workspaces feature.

> Note: This release has breaking changes.

- **FIX**: Update to Dart SDK 3.8.0 and preserve trailing commas ([#908](https://github.com/invertase/melos/issues/908)). ([eecfa4ea](https://github.com/invertase/melos/commit/eecfa4ea7caff55a58ad98d712213320285a0039))
- **FIX**: Tags from origin should be source of truth ([#902](https://github.com/invertase/melos/issues/902)). ([9589803c](https://github.com/invertase/melos/commit/9589803c6bba66a65aa1263c0028d6f66f31c0b2))
- **DOCS**: add flutter_chat_ui ([#903](https://github.com/invertase/melos/issues/903)). ([190caf74](https://github.com/invertase/melos/commit/190caf741280401385fc0a6e309419c1d5e37417))
- **DOCS**: add starknet.dart in projects list ([#896](https://github.com/invertase/melos/issues/896)). ([9faa3152](https://github.com/invertase/melos/commit/9faa3152547235e13225caf97c75b2e27c9d1980))
- **FIX**: Fail early on steps and return error code ([#891](https://github.com/invertase/melos/issues/891)). ([7161ce8f](https://github.com/invertase/melos/commit/7161ce8fd8703b628c798cd17abc933817338110))
- **DOCS**: add jaspr to projects ([#881](https://github.com/invertase/melos/issues/881)). ([926b6215](https://github.com/invertase/melos/commit/926b62158b5d400fdbd2f9c342b379e0545f04f9))
- **DOCS**: Add Stac to the list of projects using Melos. ([#864](https://github.com/invertase/melos/issues/864)). ([8838863e](https://github.com/invertase/melos/commit/8838863ef167af59ab462080b8ff586628e84c8f))
- **FIX**: Remove old pubspec_overrides entries on `clean` ([#861](https://github.com/invertase/melos/issues/861)). ([d5a6ea67](https://github.com/invertase/melos/commit/d5a6ea678f31d38ed19b441ea31ac0d83a8ee789))
- **DOCS**: add ReactiveX/rxdart to README and docs ([#859](https://github.com/invertase/melos/issues/859)). ([303883b6](https://github.com/invertase/melos/commit/303883b6af807ac077b58db3099c704f257e908a))
- **REFACTOR**: optimize clean command by precomputing paths to clean ([#855](https://github.com/invertase/melos/issues/855)). ([daba40d4](https://github.com/invertase/melos/commit/daba40d47a13999a9c5ca389a4a389afea931e91))
- **FIX**: Melos init adding empty string / list in pubspec.yaml ([#856](https://github.com/invertase/melos/issues/856)). ([50b102b3](https://github.com/invertase/melos/commit/50b102b3dd1e1b24e56006bdc9761ebbc94a97d7))
- **FIX**: Fix externally hosted versioning ([#852](https://github.com/invertase/melos/issues/852)). ([40476ed5](https://github.com/invertase/melos/commit/40476ed51dfbc669d83223dd7b067174d2ac0abc))
- **FEAT**: Add support for executeInTerminal for IntelliJ run configs ([#857](https://github.com/invertase/melos/issues/857)). ([b6acf504](https://github.com/invertase/melos/commit/b6acf5040d98405f2c67846d0c55c47dae6b1b02))
- **FEAT**: Rollback on failed shared dependency resolution ([#848](https://github.com/invertase/melos/issues/848)). ([949c2f6c](https://github.com/invertase/melos/commit/949c2f6c77b6bae92e29a03fc452417b558010f0))
- **DOCS**: Rearrange repos using melos ([#845](https://github.com/invertase/melos/issues/845)). ([f744da86](https://github.com/invertase/melos/commit/f744da860c5fde166f16c624f5cf5058c62d4370))
- **FIX**: Version package correctly ([#842](https://github.com/invertase/melos/issues/842)). ([a9fde62b](https://github.com/invertase/melos/commit/a9fde62bb2ae5a8599b72a7d792170995db9d64c))
- **FIX**: Properly format Git and HostedDependency ([#841](https://github.com/invertase/melos/issues/841)). ([a699139a](https://github.com/invertase/melos/commit/a699139aa1d984010b40ae12f2a14bd994df7b7c))
- **FIX**: Run examples from own directory ([#834](https://github.com/invertase/melos/issues/834)). ([e4ade765](https://github.com/invertase/melos/commit/e4ade765dfa4cf5f791cf22993474693230fd3d0))
- **FIX**: fix git dependencies comparison on bootstrap ([#659](https://github.com/invertase/melos/issues/659)). ([c5238cd0](https://github.com/invertase/melos/commit/c5238cd0eed8723e053717c21baa9361ccff7733))
- **FIX**: Fixed versioning for nested version fields ([#831](https://github.com/invertase/melos/issues/831)). ([4def2093](https://github.com/invertase/melos/commit/4def20937be9f50c28630c40a069475da8223a40))
- **BREAKING** **FEAT**: Remove melos.yaml in favor of the root pubspec.yaml ([#832](https://github.com/invertase/melos/issues/832)). ([ade758c2](https://github.com/invertase/melos/commit/ade758c23fee626ae60a275eddfde04fd73187af))
- **FIX**: Relaxing file and platform dependency constraints
- **FIX**: Only run pub get in workspace root ([#822](https://github.com/invertase/melos/issues/822)). ([abb1e539](https://github.com/invertase/melos/commit/abb1e539fc7d036d786a5740317080f5d70f63b9))
- **BREAKING** **FEAT**: Migrate to use the Pub workspaces feature ([#816](https://github.com/invertase/melos/issues/816)). ([3602d904](https://github.com/invertase/melos/commit/3602d904fbde7f3fc7d918ab8413483efef42b20))


## 2025-05-25

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v0.6.1+1`](#conventional_commit---v0611)
 - [`melos` - `v7.0.0-dev.9`](#melos---v700-dev9)

---

#### `conventional_commit` - `v0.6.1+1`

 - **FIX**: Update to Dart SDK 3.8.0 and preserve trailing commas ([#908](https://github.com/invertase/melos/issues/908)). ([eecfa4ea](https://github.com/invertase/melos/commit/eecfa4ea7caff55a58ad98d712213320285a0039))

#### `melos` - `v7.0.0-dev.9`

 - **FIX**: Update to Dart SDK 3.8.0 and preserve trailing commas ([#908](https://github.com/invertase/melos/issues/908)). ([eecfa4ea](https://github.com/invertase/melos/commit/eecfa4ea7caff55a58ad98d712213320285a0039))
 - **FIX**: Tags from origin should be source of truth ([#902](https://github.com/invertase/melos/issues/902)). ([9589803c](https://github.com/invertase/melos/commit/9589803c6bba66a65aa1263c0028d6f66f31c0b2))
 - **DOCS**: add flutter_chat_ui ([#903](https://github.com/invertase/melos/issues/903)). ([190caf74](https://github.com/invertase/melos/commit/190caf741280401385fc0a6e309419c1d5e37417))
 - **DOCS**: add starknet.dart in projects list ([#896](https://github.com/invertase/melos/issues/896)). ([9faa3152](https://github.com/invertase/melos/commit/9faa3152547235e13225caf97c75b2e27c9d1980))


## 2025-04-09

### Changes

---

Packages with breaking changes:

 - [`conventional_commit` - `v0.6.1`](#conventional_commit---v061)

Packages with other changes:

 - [`melos` - `v7.0.0-dev.8`](#melos---v700-dev8)

---

#### `conventional_commit` - `v0.6.1`

 - **BREAKING** **FEAT**: Migrate to use the Pub workspaces feature ([#816](https://github.com/invertase/melos/issues/816)). ([3602d904](https://github.com/invertase/melos/commit/3602d904fbde7f3fc7d918ab8413483efef42b20))

#### `melos` - `v7.0.0-dev.8`

 - **FIX**: Fail early on steps and return error code ([#891](https://github.com/invertase/melos/issues/891)). ([7161ce8f](https://github.com/invertase/melos/commit/7161ce8fd8703b628c798cd17abc933817338110))
 - **DOCS**: add jaspr to projects ([#881](https://github.com/invertase/melos/issues/881)). ([926b6215](https://github.com/invertase/melos/commit/926b62158b5d400fdbd2f9c342b379e0545f04f9))
 - **DOCS**: Add Stac to the list of projects using Melos. ([#864](https://github.com/invertase/melos/issues/864)). ([8838863e](https://github.com/invertase/melos/commit/8838863ef167af59ab462080b8ff586628e84c8f))


## 2025-02-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.0.0-dev.7`](#melos---v700-dev7)

---

#### `melos` - `v7.0.0-dev.7`

 - **FIX**: Remove old pubspec_overrides entries on `clean` ([#861](https://github.com/invertase/melos/issues/861)). ([d5a6ea67](https://github.com/invertase/melos/commit/d5a6ea678f31d38ed19b441ea31ac0d83a8ee789))
 - **DOCS**: add ReactiveX/rxdart to README and docs ([#859](https://github.com/invertase/melos/issues/859)). ([303883b6](https://github.com/invertase/melos/commit/303883b6af807ac077b58db3099c704f257e908a))


## 2025-02-01

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.0.0-dev.6`](#melos---v700-dev6)

---

#### `melos` - `v7.0.0-dev.6`

 - **REFACTOR**: optimize clean command by precomputing paths to clean ([#855](https://github.com/invertase/melos/issues/855)). ([daba40d4](https://github.com/invertase/melos/commit/daba40d47a13999a9c5ca389a4a389afea931e91))
 - **FIX**: Melos init adding empty string / list in pubspec.yaml ([#856](https://github.com/invertase/melos/issues/856)). ([50b102b3](https://github.com/invertase/melos/commit/50b102b3dd1e1b24e56006bdc9761ebbc94a97d7))
 - **FIX**: Fix externally hosted versioning ([#852](https://github.com/invertase/melos/issues/852)). ([40476ed5](https://github.com/invertase/melos/commit/40476ed51dfbc669d83223dd7b067174d2ac0abc))
 - **FEAT**: Add support for executeInTerminal for IntelliJ run configs ([#857](https://github.com/invertase/melos/issues/857)). ([b6acf504](https://github.com/invertase/melos/commit/b6acf5040d98405f2c67846d0c55c47dae6b1b02))


## 2025-01-24

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.0.0-dev.5`](#melos---v700-dev5)

---

#### `melos` - `v7.0.0-dev.5`

 - **FIX**: Fix externally hosted versioning ([#852](https://github.com/invertase/melos/issues/852)). ([40476ed5](https://github.com/invertase/melos/commit/40476ed51dfbc669d83223dd7b067174d2ac0abc))
 - **FEAT**: Rollback on failed shared dependency resolution ([#848](https://github.com/invertase/melos/issues/848)). ([949c2f6c](https://github.com/invertase/melos/commit/949c2f6c77b6bae92e29a03fc452417b558010f0))
 - **DOCS**: Rearrange repos using melos ([#845](https://github.com/invertase/melos/issues/845)). ([f744da86](https://github.com/invertase/melos/commit/f744da860c5fde166f16c624f5cf5058c62d4370))


## 2025-01-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.0.0-dev.4`](#melos---v700-dev4)

---

#### `melos` - `v7.0.0-dev.4`

 - **FIX**: Version package correctly ([#842](https://github.com/invertase/melos/issues/842)). ([a9fde62b](https://github.com/invertase/melos/commit/a9fde62bb2ae5a8599b72a7d792170995db9d64c))
 - **FIX**: Properly format Git and HostedDependency ([#841](https://github.com/invertase/melos/issues/841)). ([a699139a](https://github.com/invertase/melos/commit/a699139aa1d984010b40ae12f2a14bd994df7b7c))


## 2025-01-10

### Changes

---

Packages with breaking changes:

 - [`melos` - `v7.0.0-dev.3`](#melos---v700-dev3)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v7.0.0-dev.3`

 - **FIX**: Run examples from own directory ([#834](https://github.com/invertase/melos/issues/834)). ([e4ade765](https://github.com/invertase/melos/commit/e4ade765dfa4cf5f791cf22993474693230fd3d0))
 - **FIX**: fix git dependencies comparison on bootstrap ([#659](https://github.com/invertase/melos/issues/659)). ([c5238cd0](https://github.com/invertase/melos/commit/c5238cd0eed8723e053717c21baa9361ccff7733))
 - **FIX**: Fixed versioning for nested version fields ([#831](https://github.com/invertase/melos/issues/831)). ([4def2093](https://github.com/invertase/melos/commit/4def20937be9f50c28630c40a069475da8223a40))
 - **BREAKING** **FEAT**: Remove melos.yaml in favor of the root pubspec.yaml ([#832](https://github.com/invertase/melos/issues/832)). ([ade758c2](https://github.com/invertase/melos/commit/ade758c23fee626ae60a275eddfde04fd73187af))


## 2025-01-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.0.0-dev.2`](#melos---v700-dev2)

---

#### `melos` - `v7.0.0-dev.2`

 - Relaxing file and platform dependency constraints


## 2025-01-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v7.0.0-dev.1`](#melos---v700-dev1)

---

#### `melos` - `v7.0.0-dev.1`

 - **FIX**: Only run pub get in workspace root ([#822](https://github.com/invertase/melos/issues/822)). ([abb1e539](https://github.com/invertase/melos/commit/abb1e539fc7d036d786a5740317080f5d70f63b9))


## 2025-01-07

### Changes

---

Packages with breaking changes:

 - [`melos` - `v7.0.0-dev.0`](#melos---v700-dev0)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v7.0.0-dev.0`

 - **BREAKING** **FEAT**: Migrate to use the Pub workspaces feature ([#816](https://github.com/invertase/melos/issues/816)). ([3602d904](https://github.com/invertase/melos/commit/3602d904fbde7f3fc7d918ab8413483efef42b20))


## 2025-01-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v6.3.0`](#melos---v630)

---

#### `melos` - `v6.3.0`

 - **REFACTOR**: Use the pubspec_parse package for parsing ([#794](https://github.com/invertase/melos/issues/794)). ([df0c2940](https://github.com/invertase/melos/commit/df0c29407dfcbc402eb8a2f4fff84b0e4f445e37))
 - **FIX**: too many open files while creating a workspace ([#804](https://github.com/invertase/melos/issues/804)). ([db822814](https://github.com/invertase/melos/commit/db822814294528875f7f388d4a1ad4dec3892b07))
 - **FIX**: failing tests due to Flutter upgrade to version 3.27. ([#812](https://github.com/invertase/melos/issues/812)). ([0d1e044b](https://github.com/invertase/melos/commit/0d1e044bacec6b746941edfc2c6098fe708e2631))
 - **FIX**: Fixed output tests that failed on some terminals ([#799](https://github.com/invertase/melos/issues/799)). ([e074cb04](https://github.com/invertase/melos/commit/e074cb0444445bc76470fd972535f31ee968a9c8))
 - **FIX**: Simple hosted dependencies should be inlined ([#795](https://github.com/invertase/melos/issues/795)). ([83909a7f](https://github.com/invertase/melos/commit/83909a7f6a21690a9de4124e94ea9dabeb2e9208))
 - **FIX**: Use `/` in relative path for Windows ([#788](https://github.com/invertase/melos/issues/788)). ([7f96e02e](https://github.com/invertase/melos/commit/7f96e02ead4c9f04e477c4c4c6e3c7714a98a5df))
 - **FIX**: Run `flutter analyze` for flutter packages ([#793](https://github.com/invertase/melos/issues/793)). ([e804822d](https://github.com/invertase/melos/commit/e804822ded17522b3a185c4f2c037b1d71afbcd5))
 - **FIX**: Use text script rather than fixed script paths ([#789](https://github.com/invertase/melos/issues/789)). ([bc2da5fd](https://github.com/invertase/melos/commit/bc2da5fdf5cd982ecc115bc0dbe0804be1e96a86))
 - **FEAT**: Init command ([#780](https://github.com/invertase/melos/issues/780)). ([399a0164](https://github.com/invertase/melos/commit/399a0164d70820cb372b8b60857e430808e931d7))
 - **DOCS**: Add API Dash to list of projects using Melos ([#786](https://github.com/invertase/melos/issues/786)). ([0572dba1](https://github.com/invertase/melos/commit/0572dba1c7739120c00ceacfd1cd7b3ee421c420))
 - **DOCS**: wrong melos action link ([#772](https://github.com/invertase/melos/issues/772)). ([7e16f26c](https://github.com/invertase/melos/commit/7e16f26c57cc149b960b7ce330672219a14d8c43))
 - **DOCS**: Add link to the Melos GitHub action ([#771](https://github.com/invertase/melos/issues/771)). ([76f2264a](https://github.com/invertase/melos/commit/76f2264a7c8728c923484baea6352b32024e90c1))


## 2024-10-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v6.2.0`](#melos---v620)

---

#### `melos` - `v6.2.0`

 - **FIX**: Propagate error code when fail fast is enabled ([#762](https://github.com/invertase/melos/issues/762)). ([ed6243bd](https://github.com/invertase/melos/commit/ed6243bd0882c61d82a79a35c95e1e1e9e874921))
 - **FIX**: Don't deadlock on cycle exec with order dependents ([#761](https://github.com/invertase/melos/issues/761)). ([cec45d7d](https://github.com/invertase/melos/commit/cec45d7d6f042b7a173ea520a813a94fe445cab7))
 - **FIX**: maintain working directory across script steps ([#711](https://github.com/invertase/melos/issues/711)). ([a3784c16](https://github.com/invertase/melos/commit/a3784c16bd6337b3baba1953b5e52cb33fa25f43))
 - **FIX**: Flaky tests when run in GitHub Actions Workflow ([#733](https://github.com/invertase/melos/issues/733)). ([4a67d098](https://github.com/invertase/melos/commit/4a67d098686b4724cae23d24bdab46be820aa0b3))
 - **FEAT**: Allow overriding `enforceLockfile` with `--no-enforce-lockfile` ([#758](https://github.com/invertase/melos/issues/758)). ([86647f1d](https://github.com/invertase/melos/commit/86647f1d2eea7ce66063fe44b0af70dc633a093e))
 - **FEAT**: Expose `pub get`'s `--offline` flag on the bootstrap command ([#756](https://github.com/invertase/melos/issues/756)). ([b432749c](https://github.com/invertase/melos/commit/b432749c3214bd106b0c67173740d6e23eca9e23))
 - **DOCS**: Add signals to list of projects using Melos ([#754](https://github.com/invertase/melos/issues/754)). ([dc05a52c](https://github.com/invertase/melos/commit/dc05a52c21796dd1c2455d0ddc2f2981b88e8d9c))
 - **DOCS**: Add PowerSync to list of projects using Melos ([#746](https://github.com/invertase/melos/issues/746)). ([24fbcec1](https://github.com/invertase/melos/commit/24fbcec134773d5a61ffaa07a8b84f4daf3bbe41))


## 2024-06-17

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v6.1.0`](#melos---v610)

---

#### `melos` - `v6.1.0`

 - **FIX**: `updateDependentsVersions` disabled with packages still mentioned in changelogs ([#719](https://github.com/invertase/melos/issues/719)). ([0ad8f585](https://github.com/invertase/melos/commit/0ad8f5851333bc5d197132f9e7ec7c0a8b1ca45a))
 - **FIX**: tryParse line-length to int when it's not already an integer ([#708](https://github.com/invertase/melos/issues/708)). ([35ef462d](https://github.com/invertase/melos/commit/35ef462d7e9621bfd05bd3a7825a20acee91a289))
 - **FEAT**: Filter by category ([#727](https://github.com/invertase/melos/issues/727)). ([71bc6104](https://github.com/invertase/melos/commit/71bc61043b74ccd5e7c529d7e7a055ff9be1b517))
 - **FEAT**: added Alice to readme ([#725](https://github.com/invertase/melos/issues/725)). ([7b7a10e0](https://github.com/invertase/melos/commit/7b7a10e0596dad8f6bce3ddf23e9a57c4751daf3))
 - **FEAT**: `changelogFormat` configuration, add `includeDate` boolean ([#720](https://github.com/invertase/melos/issues/720)). ([fed343b2](https://github.com/invertase/melos/commit/fed343b2dd58e9a30b29244c38f8ba815a104082))
 - **FEAT**: add config for the format command ([#709](https://github.com/invertase/melos/issues/709)). ([5a6ec6f7](https://github.com/invertase/melos/commit/5a6ec6f708fe27e2fa608698340d36adf3e854ac))


## 2024-04-24

### Changes

---

Packages with breaking changes:

 - [`melos` - `v6.0.0`](#melos---v600)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v6.0.0`

 - **FIX**: Only enforce lockfile when it exists ([#704](https://github.com/invertase/melos/issues/704)). ([be94adac](https://github.com/invertase/melos/commit/be94adacac71d8263079641229640932b387891a))
 - **FEAT**: option to provide dependencies related filters from yaml ([#698](https://github.com/invertase/melos/issues/698)). ([92be9858](https://github.com/invertase/melos/commit/92be9858cd64f35cce2d3a3ba2f4184cd32d0955))
 - **FEAT**: add `--line-length` option to `melos format` command ([#689](https://github.com/invertase/melos/issues/689)). ([048ab301](https://github.com/invertase/melos/commit/048ab301ca0f01f99d198c3ba6ca0f3c951078cf))
 - **DOCS**: fix misalignment in readme ([#699](https://github.com/invertase/melos/issues/699)). ([5e588ef9](https://github.com/invertase/melos/commit/5e588ef92d5e5ad25bb99be5a279305c4c07e9a9))
 - **BREAKING** **FIX**: Make `melos analyze` always use `dart analyze` ([#695](https://github.com/invertase/melos/issues/695)). ([2b16e360](https://github.com/invertase/melos/commit/2b16e3609bf3e00d15c42968dfbaeac2663a48c9))


## 2024-04-01

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v5.3.0`](#melos---v530)

---

#### `melos` - `v5.3.0`

 - **FIX**: melos analyze concurrency flag log output ([#678](https://github.com/invertase/melos/issues/678)). ([2ee575e4](https://github.com/invertase/melos/commit/2ee575e4f2087717d15600c4ab4228df1a7c1c30))
 - **FEAT**: support for melos command within script steps ([#683](https://github.com/invertase/melos/issues/683)). ([a1da197f](https://github.com/invertase/melos/commit/a1da197fb00dd9b174a30593533ae79e48bcbafe))
 - **FEAT**: add support for `melos bs --skip-linking` ([#684](https://github.com/invertase/melos/issues/684)). ([699fedc0](https://github.com/invertase/melos/commit/699fedc0cc0ba1b8d9b8a39638761f4ab1764b6a))
 - **FEAT**: add support for Azure DevOps repository ([#681](https://github.com/invertase/melos/issues/681)). ([16fc890d](https://github.com/invertase/melos/commit/16fc890d1d5ee40d47be6f9dfd565de927f1b32c))
 - **FEAT**: Change concurrent log to sequential log ([#679](https://github.com/invertase/melos/issues/679)). ([15b1518b](https://github.com/invertase/melos/commit/15b1518b2af185aa1c87fe60f1178844826c5091))


## 2024-03-25

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v5.2.2`](#melos---v522)

---

#### `melos` - `v5.2.2`

 - **FIX**: revisionRange not resolving to correct diff ([#674](https://github.com/invertase/melos/issues/674)). ([289a2f73](https://github.com/invertase/melos/commit/289a2f73101569a802064c758e9b2e4210349272))


## 2024-03-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v5.2.1`](#melos---v521)

---

#### `melos` - `v5.2.1`

 - **FIX**: exec command with failFast should fail immediately ([#665](https://github.com/invertase/melos/issues/665)). ([a5ff6da9](https://github.com/invertase/melos/commit/a5ff6da983130299a2170cb38b6bf1c19ac77cc9))
 - **FIX**: fix diff functionality ([#669](https://github.com/invertase/melos/issues/669)). ([08d6ec2a](https://github.com/invertase/melos/commit/08d6ec2a97df386e69b2fc4baa736f152f1f3ab8))


## 2024-03-19

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v5.2.0`](#melos---v520)

---

#### `melos` - `v5.2.0`

 - **FEAT**: add support for combining scripts ([#664](https://github.com/invertase/melos/issues/664)). ([aabf21c5](https://github.com/invertase/melos/commit/aabf21c5847f68b364098b9458bae053292795c8))


## 2024-03-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v5.1.0`](#melos---v510)

---

#### `melos` - `v5.1.0`

 - **FEAT**: format built in command ([#657](https://github.com/invertase/melos/issues/657)). ([e0491f54](https://github.com/invertase/melos/commit/e0491f5466f79ce56cd010f5970a783c34756480))


## 2024-03-12

### Changes

---

Packages with breaking changes:

 - [`melos` - `v5.0.0`](#melos---v500)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v5.0.0`

 - **REFACTOR**: Move `CommandConfigs` and `LifecycleHooks` to their own directories ([#652](https://github.com/invertase/melos/issues/652)). ([95f23716](https://github.com/invertase/melos/commit/95f23716b33152afb73a1b64a8302138fcbff6f7))
 - **REFACTOR**: move environment variable related strings into one class ([#648](https://github.com/invertase/melos/issues/648)). ([2db32ec5](https://github.com/invertase/melos/commit/2db32ec568e64440ee03a85321f2ba60457d7012))
 - **FIX**: use `git pull --tags` instead of `git fetch --tags` ([#468](https://github.com/invertase/melos/issues/468)). ([109f5f98](https://github.com/invertase/melos/commit/109f5f985dc65172f6392285cd0b239bd0b43fff))
 - **FIX**: typo on help description of bootstrap --enforce-lockfile ([#636](https://github.com/invertase/melos/issues/636)). ([a5247561](https://github.com/invertase/melos/commit/a5247561804a1a030325366bcd05c6a6a7a5c7dd))
 - **FEAT**: Add lifecycle hooks for `publish` ([#656](https://github.com/invertase/melos/issues/656)). ([ed826b39](https://github.com/invertase/melos/commit/ed826b39761039ba545d3ae7b18f491726d7ebe1))
 - **FEAT**: built-in melos command for analyzing projects ([#655](https://github.com/invertase/melos/issues/655)). ([93db45df](https://github.com/invertase/melos/commit/93db45dffc0f8b23d97e11d67a4b9cc7b4818737))
 - **FEAT**: Default to number of processors for exec concurrency ([#654](https://github.com/invertase/melos/issues/654)). ([43c6ddb7](https://github.com/invertase/melos/commit/43c6ddb72a89de1eed08193388996c9f9c15e1c2))
 - **DOCS**: add more projects using melos ([#649](https://github.com/invertase/melos/issues/649)). ([30611f40](https://github.com/invertase/melos/commit/30611f40e14f34fce178fffebd44fff83f10fa50))
 - **BREAKING** **FEAT**: make run script use melos_packages env variable scope ([#640](https://github.com/invertase/melos/issues/640)). ([e12ff57e](https://github.com/invertase/melos/commit/e12ff57efd71baae5eea20252d02894ec8be712e))


## 2024-02-06

### Changes

---

Packages with breaking changes:

 - [`melos` - `v4.1.0`](#melos---v410)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v4.1.0`

 - **FIX**: typo on help description of bootstrap --enforce-lockfile ([#636](https://github.com/invertase/melos/issues/636)). ([a5247561](https://github.com/invertase/melos/commit/a5247561804a1a030325366bcd05c6a6a7a5c7dd))
 - **BREAKING** **FEAT**: make run script use melos_packages env variable scope ([#640](https://github.com/invertase/melos/issues/640)). ([e12ff57e](https://github.com/invertase/melos/commit/e12ff57efd71baae5eea20252d02894ec8be712e))


## 2024-01-11

### Changes

---

Packages with breaking changes:

 - [`melos` - `v4.0.0`](#melos---v400)

---

#### `melos` - `v4.0.0`

 - **FIX**: Compare with correct version when publishing ([#633](https://github.com/invertase/melos/issues/633)). ([9c4cd2eb](https://github.com/invertase/melos/commit/9c4cd2eb470de79eaa026ce8449d559f0a161374))
 - **FIX**: Expose script api ([#573](https://github.com/invertase/melos/issues/573)). ([bb971018](https://github.com/invertase/melos/commit/bb9710185a735e7176646e509433f4c033a2c774))
 - **FEAT**: Add `git-commit-version` flag to control commit creation ([#628](https://github.com/invertase/melos/issues/628)). ([cca71872](https://github.com/invertase/melos/commit/cca7187233727aaf84bd83bf41bca11c5f962372))
 - **FEAT**: support authenticating private pub repository ([#627](https://github.com/invertase/melos/issues/627)). ([dddc7b31](https://github.com/invertase/melos/commit/dddc7b31b2bb2588c23efc6b5a43ce5acfab1329))
 - **FEAT**: Add enforce lockfile bootstrap command config ([#600](https://github.com/invertase/melos/issues/600)). ([b9c6d0cc](https://github.com/invertase/melos/commit/b9c6d0ccd55698d244dd856c26767e5e3a9852ac))
 - **FEAT**: add "--no-example" arg to "pub get " command for melos bootstrap ([#604](https://github.com/invertase/melos/issues/604)). ([8b69f51f](https://github.com/invertase/melos/commit/8b69f51fd71eec01ebeba7bf5e3f0a691feac986))
 - **DOCS**: Add flutter_web_auth_2 to melos project list ([#624](https://github.com/invertase/melos/issues/624)). ([bbede2d2](https://github.com/invertase/melos/commit/bbede2d2a795f37b5db2468c3e130278b09c7bea))
 - **BREAKING** **FIX**: Create commit when `--no-git-tag-version` is used ([#625](https://github.com/invertase/melos/issues/625)). ([b89133dc](https://github.com/invertase/melos/commit/b89133dc79e56920727451e409b3adc1d2e666ee))


## 2023-12-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v3.4.0`](#melos---v340)

---

#### `melos` - `v3.4.0`

 - **FEAT**: add support for bitbucket repository url ([#608](https://github.com/invertase/melos/issues/608)). ([6f3ea624](https://github.com/invertase/melos/commit/6f3ea62466547ecddf309a0a4d387ffdb3168a13))


## 2023-12-01

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v3.3.0`](#melos---v330)

---

#### `melos` - `v3.3.0`

 - **REFACTOR**: Remove unnecessary parenthesis to get analyzer green ([#602](https://github.com/invertase/melos/issues/602)). ([d368b439](https://github.com/invertase/melos/commit/d368b439941cb21a46f5f2681c70c5e438b301bf))
 - **FIX**: `.idea/modules.xml` should always uses `/` instead of `\` ([#582](https://github.com/invertase/melos/issues/582)). ([5d49c4a6](https://github.com/invertase/melos/commit/5d49c4a6c7d227a56935366e9bf1c9aaf5b61122))
 - **FEAT**: add option that allows to include commit bodies in changelog ([#606](https://github.com/invertase/melos/issues/606)). ([524e58a1](https://github.com/invertase/melos/commit/524e58a1d2c72d39b62e355997d06134c9342b53))
 - **DOCS**(melos): add `coverde` to projects using Melos ([#562](https://github.com/invertase/melos/issues/562)). ([6a64b059](https://github.com/invertase/melos/commit/6a64b0595d01003145049125226fa2db2c45c918))


## 2023-10-24

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v3.2.0`](#melos---v320)

---

#### `melos` - `v3.2.0`

 - **REFACTOR**: fix analyzer issues ([#590](https://github.com/invertase/melos/issues/590)). ([2f19770e](https://github.com/invertase/melos/commit/2f19770eee9deff097d26202bece72bd6b2127a1))
 - **FEAT**: support syncing common dependency versions ([#526](https://github.com/invertase/melos/issues/526)). ([39e5e499](https://github.com/invertase/melos/commit/39e5e499d71e95cf7794ae724ab2ccd3bb4e9fd5))
 - **FEAT**: Expose `Changelog` and `ManualVersionChange` ([#538](https://github.com/invertase/melos/issues/538)). ([b049ed89](https://github.com/invertase/melos/commit/b049ed897402921a5b0f3b818e49b47e3b3bf4cf))
 - **DOCS**: added link to `atproto.dart` ([#544](https://github.com/invertase/melos/issues/544)). ([aa891d82](https://github.com/invertase/melos/commit/aa891d8268f0aba7335ca274af747a15c9e72848))
 - **DOCS**: growerp also use melos ([#551](https://github.com/invertase/melos/issues/551)). ([c679622f](https://github.com/invertase/melos/commit/c679622f1279107e31ec1d10d2b21c18877f7771))


## 2023-07-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v3.1.1`](#melos---v311)

---

#### `melos` - `v3.1.1`

 - **FIX**: pass extra args to exec scripts ([#540](https://github.com/invertase/melos/issues/540)). ([27b2275d](https://github.com/invertase/melos/commit/27b2275d5f44cbc3b93e780c88618363afca0b55))
 - **FIX**: generate correct path in `modules.xml` for package at workspace root ([#539](https://github.com/invertase/melos/issues/539)). ([712ae6c3](https://github.com/invertase/melos/commit/712ae6c332d2f50e9b62917f4ffeb9debb1279cc))


## 2023-05-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v3.1.0`](#melos---v310)

---

#### `melos` - `v3.1.0`

 - **REFACTOR**: tidy up workspace name validation and fix docs ([#522](https://github.com/invertase/melos/issues/522)). ([3d76097d](https://github.com/invertase/melos/commit/3d76097db131b760368766ecbf7e133f2e1db23e))
 - **FEAT**: improve output for multi-line scripts ([#524](https://github.com/invertase/melos/issues/524)). ([b4d71300](https://github.com/invertase/melos/commit/b4d7130006d7cdc04967c6b42f41850f56f71229))
 - **FEAT**: set exit code to 1 when detecting cycles in `melos list` ([#523](https://github.com/invertase/melos/issues/523)). ([e2863e6f](https://github.com/invertase/melos/commit/e2863e6f043702da4d1b12d0ac837211beb8977e))
 - **DOCS**: add `NetGlade/auto_mappr` to user of melos ([#508](https://github.com/invertase/melos/issues/508)). ([60c86195](https://github.com/invertase/melos/commit/60c86195c176d1b06f0bd983d903593465a15ce7))


## 2023-03-30

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v0.6.0+1`](#conventional_commit---v0601)
 - [`melos` - `v3.0.1`](#melos---v301)

---

#### `conventional_commit` - `v0.6.0+1`

 - **FIX**: commit scopes that contain "-" should be treated as valid scopes ([#496](https://github.com/invertase/melos/issues/496)). ([615c208e](https://github.com/invertase/melos/commit/615c208e08bb6c7a4c159fe0a06561b0b42edd50))

#### `melos` - `v3.0.1`

 - **DOCS**: pin docs to latest Melos release ([#373](https://github.com/invertase/melos/issues/373)). ([d1fd8d1f](https://github.com/invertase/melos/commit/d1fd8d1ff7f785fb625e34da65b2662bcabfbb60))


## 2023-03-10

### Changes

---

Packages with breaking changes:

 - [`melos` - `v3.0.0`](#melos---v300)

Packages with other changes:

 - [`conventional_commit` - `v0.6.0`](#conventional_commit---v060)

Packages graduated to a stable release:

 - `conventional_commit` - `v0.6.0`
 - `melos` - `v3.0.0`

---

#### `melos` - `v3.0.0`

 - **FIX**: change used API endpoint for querying versions ([#486](https://github.com/invertase/melos/issues/486)). ([1a5c8547](https://github.com/invertase/melos/commit/1a5c8547fd1c41640a1f15ae79fe8303ead40eea))
 - **FEAT**: support listing cycles in dependencies ([#491](https://github.com/invertase/melos/issues/491)). ([6521ce0c](https://github.com/invertase/melos/commit/6521ce0cd3ea296532a782913647cb9e957d9302))
 - **DOCS**: add `mobx.dart` to projects using Melos ([#476](https://github.com/invertase/melos/issues/476)). ([be3fc431](https://github.com/invertase/melos/commit/be3fc4317a01b2b38db5489c8961c868e0ccfec8))
 - **PERF**: use `Glob.list` to more efficiently find packages ([#426](https://github.com/invertase/melos/issues/426)). ([d7a85417](https://github.com/invertase/melos/commit/d7a854177d775b18dc123a69f0749d8fd1ed749e))
 - **FIX**: only stage `CHANGELOG.md` when package version changes ([#459](https://github.com/invertase/melos/issues/459)). ([a3e9bdc4](https://github.com/invertase/melos/commit/a3e9bdc4374c4796298e1be6516dbfb2883f0470))
 - **FIX**: updateGitTagRefs not working for versions like 0.1.2+3 ([#456](https://github.com/invertase/melos/issues/456)). ([2a4f5ff9](https://github.com/invertase/melos/commit/2a4f5ff9e1e63487d21682310750a6fa669c5924))
 - **FIX**: validate prerelease format is supported ([#449](https://github.com/invertase/melos/issues/449)). ([4504c659](https://github.com/invertase/melos/commit/4504c65958d0561c3e43f069f1fd546a7a6d3cd0))
 - **FEAT**: improve error message for when no workspace can be found ([#465](https://github.com/invertase/melos/issues/465)). ([60b39c96](https://github.com/invertase/melos/commit/60b39c960dba2cb78526f9a69e825b2702ae084c))
 - **FEAT**: fetch tags before versioning ([#461](https://github.com/invertase/melos/issues/461)). ([3088b7bc](https://github.com/invertase/melos/commit/3088b7bc7c23bbe277488bc3b655132545b17cd9))
 - **FEAT**: support running scripts in topological order with `melos exec` ([#440](https://github.com/invertase/melos/issues/440)). ([efe608b8](https://github.com/invertase/melos/commit/efe608b84e90b0ad95524a6a7b0e5c0e00deeb17))
 - **FEAT**: validate "melos exec" is not used in "run" along with "exec" ([#438](https://github.com/invertase/melos/issues/438)). ([628f798e](https://github.com/invertase/melos/commit/628f798e95c42ffbc1df2931301b40856e30410a))
 - **FEAT**: add path to `IOException` message ([#436](https://github.com/invertase/melos/issues/436)). ([f8e1551d](https://github.com/invertase/melos/commit/f8e1551d4df98783748df180233bec612b17bbd5))
 - **FEAT**: add support for `melos_overrides.yaml` + `command/bootstrap/dependencyOverridePaths` ([#410](https://github.com/invertase/melos/issues/410)). ([bf26b52f](https://github.com/invertase/melos/commit/bf26b52f695cd906885004bf67373242e8c06b94))
 - **DOCS**: take advantage of new `docs.page` features ([#464](https://github.com/invertase/melos/issues/464)). ([e5a2b42e](https://github.com/invertase/melos/commit/e5a2b42e6ade646cd8d403f409823f642aaed955))
 - **BREAKING** **FEAT**: move lifecycle hooks to command sections ([#466](https://github.com/invertase/melos/issues/466)). ([29cdf5ca](https://github.com/invertase/melos/commit/29cdf5ca3ea55fa2be1f5faefdf1e37c1824f88e))
 - **BREAKING** **FEAT**: local installation of melos in workspace ([#431](https://github.com/invertase/melos/issues/431)). ([9b080a5d](https://github.com/invertase/melos/commit/9b080a5d509daf7d6baaa28c2eb40ba12e235fd3))
 - **BREAKING** **FEAT**: make naming around package filters more consistent ([#462](https://github.com/invertase/melos/issues/462)). ([d71e749a](https://github.com/invertase/melos/commit/d71e749a73d4da0c665fb2a12d2497bfd0965a8a))
 - **BREAKING** **FEAT**: revise lifecycle hooks ([#458](https://github.com/invertase/melos/issues/458)). ([a1a265ec](https://github.com/invertase/melos/commit/a1a265ececef8c128539d61c14dc04d7f1efdd1d))
 - **BREAKING** **FEAT**: enable more options by default ([#457](https://github.com/invertase/melos/issues/457)). ([dc2c9fcc](https://github.com/invertase/melos/commit/dc2c9fcc06dcf305e0c4dc6f5bad46cc2ad67f6d))
 - **BREAKING** **FEAT**: remove `--since` filter in favour of `--diff` ([#454](https://github.com/invertase/melos/issues/454)). ([a5c53040](https://github.com/invertase/melos/commit/a5c530400970e1f96e56a34e5a70121f845232a3))
 - **BREAKING** **FEAT**: only support bootstrapping with `pubspec_overrides.yaml` ([#430](https://github.com/invertase/melos/issues/430)). ([973aac84](https://github.com/invertase/melos/commit/973aac84452244d27e672e282fb611609b19c968))
 - **BREAKING** **FEAT**: upgrade minimum Dart SDK version to 2.18.0 ([#429](https://github.com/invertase/melos/issues/429)). ([fa81cba0](https://github.com/invertase/melos/commit/fa81cba00960ef04702d1535f57cb644ffcaeaae))

#### `conventional_commit` - `v0.6.0`

 - **BREAKING** **FEAT**: upgrade minimum Dart SDK version to 2.18.0 ([#429](https://github.com/invertase/melos/issues/429)). ([fa81cba0](https://github.com/invertase/melos/commit/fa81cba00960ef04702d1535f57cb644ffcaeaae))

## 2023-02-07

### Changes

---

Packages with breaking changes:

 - [`conventional_commit` - `v0.6.0-dev.0`](#conventional_commit---v060-dev0)
 - [`melos` - `v3.0.0-dev.0`](#melos---v300-dev0)

Packages with other changes:

 - There are no other changes in this release.

---

#### `conventional_commit` - `v0.6.0-dev.0`

 - **BREAKING** **FEAT**: upgrade minimum Dart SDK version to 2.18.0 ([#429](https://github.com/invertase/melos/issues/429)). ([fa81cba0](https://github.com/invertase/melos/commit/fa81cba00960ef04702d1535f57cb644ffcaeaae))

#### `melos` - `v3.0.0-dev.0`

 - **PERF**: use `Glob.list` to more efficiently find packages ([#426](https://github.com/invertase/melos/issues/426)). ([d7a85417](https://github.com/invertase/melos/commit/d7a854177d775b18dc123a69f0749d8fd1ed749e))
 - **FIX**: only stage `CHANGELOG.md` when package version changes ([#459](https://github.com/invertase/melos/issues/459)). ([a3e9bdc4](https://github.com/invertase/melos/commit/a3e9bdc4374c4796298e1be6516dbfb2883f0470))
 - **FIX**: updateGitTagRefs not working for versions like 0.1.2+3 ([#456](https://github.com/invertase/melos/issues/456)). ([2a4f5ff9](https://github.com/invertase/melos/commit/2a4f5ff9e1e63487d21682310750a6fa669c5924))
 - **FIX**: validate prerelease format is supported ([#449](https://github.com/invertase/melos/issues/449)). ([4504c659](https://github.com/invertase/melos/commit/4504c65958d0561c3e43f069f1fd546a7a6d3cd0))
 - **FEAT**: improve error message for when no workspace can be found ([#465](https://github.com/invertase/melos/issues/465)). ([60b39c96](https://github.com/invertase/melos/commit/60b39c960dba2cb78526f9a69e825b2702ae084c))
 - **FEAT**: fetch tags before versioning ([#461](https://github.com/invertase/melos/issues/461)). ([3088b7bc](https://github.com/invertase/melos/commit/3088b7bc7c23bbe277488bc3b655132545b17cd9))
 - **FEAT**: support running scripts in topological order with `melos exec` ([#440](https://github.com/invertase/melos/issues/440)). ([efe608b8](https://github.com/invertase/melos/commit/efe608b84e90b0ad95524a6a7b0e5c0e00deeb17))
 - **FEAT**: validate "melos exec" is not used in "run" along with "exec" ([#438](https://github.com/invertase/melos/issues/438)). ([628f798e](https://github.com/invertase/melos/commit/628f798e95c42ffbc1df2931301b40856e30410a))
 - **FEAT**: add path to `IOException` message ([#436](https://github.com/invertase/melos/issues/436)). ([f8e1551d](https://github.com/invertase/melos/commit/f8e1551d4df98783748df180233bec612b17bbd5))
 - **FEAT**: add support for `melos_overrides.yaml` + `command/bootstrap/dependencyOverridePaths` ([#410](https://github.com/invertase/melos/issues/410)). ([bf26b52f](https://github.com/invertase/melos/commit/bf26b52f695cd906885004bf67373242e8c06b94))
 - **DOCS**: take advantage of new `docs.page` features ([#464](https://github.com/invertase/melos/issues/464)). ([e5a2b42e](https://github.com/invertase/melos/commit/e5a2b42e6ade646cd8d403f409823f642aaed955))
 - **BREAKING** **FEAT**: move lifecycle hooks to command sections ([#466](https://github.com/invertase/melos/issues/466)). ([29cdf5ca](https://github.com/invertase/melos/commit/29cdf5ca3ea55fa2be1f5faefdf1e37c1824f88e))
 - **BREAKING** **FEAT**: local installation of melos in workspace ([#431](https://github.com/invertase/melos/issues/431)). ([9b080a5d](https://github.com/invertase/melos/commit/9b080a5d509daf7d6baaa28c2eb40ba12e235fd3))
 - **BREAKING** **FEAT**: make naming around package filters more consistent ([#462](https://github.com/invertase/melos/issues/462)). ([d71e749a](https://github.com/invertase/melos/commit/d71e749a73d4da0c665fb2a12d2497bfd0965a8a))
 - **BREAKING** **FEAT**: revise lifecycle hooks ([#458](https://github.com/invertase/melos/issues/458)). ([a1a265ec](https://github.com/invertase/melos/commit/a1a265ececef8c128539d61c14dc04d7f1efdd1d))
 - **BREAKING** **FEAT**: enable more options by default ([#457](https://github.com/invertase/melos/issues/457)). ([dc2c9fcc](https://github.com/invertase/melos/commit/dc2c9fcc06dcf305e0c4dc6f5bad46cc2ad67f6d))
 - **BREAKING** **FEAT**: remove `--since` filter in favour of `--diff` ([#454](https://github.com/invertase/melos/issues/454)). ([a5c53040](https://github.com/invertase/melos/commit/a5c530400970e1f96e56a34e5a70121f845232a3))
 - **BREAKING** **FEAT**: only support bootstrapping with `pubspec_overrides.yaml` ([#430](https://github.com/invertase/melos/issues/430)). ([973aac84](https://github.com/invertase/melos/commit/973aac84452244d27e672e282fb611609b19c968))
 - **BREAKING** **FEAT**: upgrade minimum Dart SDK version to 2.18.0 ([#429](https://github.com/invertase/melos/issues/429)). ([fa81cba0](https://github.com/invertase/melos/commit/fa81cba00960ef04702d1535f57cb644ffcaeaae))


## 2022-12-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.9.0`](#melos---v290)

---

#### `melos` - `v2.9.0`

 - **FIX**: support bootstrapping Flutter example packages ([#428](https://github.com/invertase/melos/issues/428)). ([53873682](https://github.com/invertase/melos/commit/538736827f4fdcd2ec0b2d2b33168a8d1397a319))
 - **FEAT**: implement scoped changelogs ([#421](https://github.com/invertase/melos/issues/421)). ([f0eca8db](https://github.com/invertase/melos/commit/f0eca8dbd06831256733d5bf38cfe171ac1ca30d))
 - **FEAT**: support self-hosted git repositories ([#417](https://github.com/invertase/melos/issues/417)). ([ce6e4efc](https://github.com/invertase/melos/commit/ce6e4efcff062c19e8bd35ef2cf7976a53aaae4c))


## 2022-10-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v0.5.0+1`](#conventional_commit---v0501)
 - [`melos` - `v2.8.0`](#melos---v280)

---

#### `conventional_commit` - `v0.5.0+1`

 - **FIX**: Merge commits should be versioned ([#407](https://github.com/invertase/melos/issues/407)). ([01d4cd0d](https://github.com/invertase/melos/commit/01d4cd0d01e87fa836d0bb92949a8ccccb8f8027))

#### `melos` - `v2.8.0`

 - **FIX**: Merge commits should be versioned ([#407](https://github.com/invertase/melos/issues/407)). ([01d4cd0d](https://github.com/invertase/melos/commit/01d4cd0d01e87fa836d0bb92949a8ccccb8f8027))
 - **FIX**: unicode characters in commit titles ([#412](https://github.com/invertase/melos/issues/412)). ([bb6563af](https://github.com/invertase/melos/commit/bb6563af62336bf32d45f1da38246336aad38690))
 - **FIX**: don't try to get published versions of private package ([#404](https://github.com/invertase/melos/issues/404)). ([9ea87a32](https://github.com/invertase/melos/commit/9ea87a3252ee07592f145bd2212b1015fd714168))
 - **FIX**: only include normal dependencies of transitive dependencies ([#387](https://github.com/invertase/melos/issues/387)). ([e0659e97](https://github.com/invertase/melos/commit/e0659e976ad2d9eef90f611fa012a51e14880657))
 - **FIX**: return type of `promptChoice` ([#391](https://github.com/invertase/melos/issues/391)). ([54004993](https://github.com/invertase/melos/commit/54004993c980a204533980508bb2c03b27fe45fc))
 - **FEAT**: output URLs to prefilled GitHub release forms when executing `melos version` ([#406](https://github.com/invertase/melos/issues/406)). ([9c22cfbe](https://github.com/invertase/melos/commit/9c22cfbeab87fb91c8f2ba20c81d199af4232177))
 - **FEAT**: allow help to be shown from anywhere ([#405](https://github.com/invertase/melos/issues/405)). ([d754055e](https://github.com/invertase/melos/commit/d754055e9da4cfbd6ea8fb860c1f175f9ddb1ca5))
 - **FEAT**: add `--dependent-preid` option ([#388](https://github.com/invertase/melos/issues/388)). ([b6201364](https://github.com/invertase/melos/commit/b6201364dd951db39ab422b6baaa812cef8b83fd))
 - **DOCS**: add `youtube_video` to projects using Melos ([#395](https://github.com/invertase/melos/issues/395)). ([2a8de822](https://github.com/invertase/melos/commit/2a8de82210a4b531243bfca8acb3c67a8e25c8bd))
 - **DOCS**: Add Converter NOW to projects that are using melos ([#408](https://github.com/invertase/melos/issues/408)). ([ddf5655c](https://github.com/invertase/melos/commit/ddf5655cd4c919724f9f8900932ecacba255b049))
 - **DOCS**: add `flutter_html` to projects using Melos ([#389](https://github.com/invertase/melos/issues/389)). ([4e3a4447](https://github.com/invertase/melos/commit/4e3a4447b41973eb4b779b096a0dbdfcf2a3188c))
 - **DOCS**: add yak_packages reference to docs/index ([#381](https://github.com/invertase/melos/issues/381)). ([9b366fd9](https://github.com/invertase/melos/commit/9b366fd917792dbdde1ed59a51beefd46bb88c57))


## 2022-09-23

### Changes

---

Packages with breaking changes:

 - [`conventional_commit` - `v0.5.0`](#conventional_commit---v050)

Packages with other changes:

 - [`melos` - `v2.7.1`](#melos---v271)

---

#### `conventional_commit` - `v0.5.0`

 - **BREAKING** **FEAT**: allow custom type. ([e55edb54](https://github.com/invertase/melos/commit/e55edb54ed2bfc8cb1e2e9205831930c35ce47d8))

#### `melos` - `v2.7.1`

 - **REFACTOR**: move over versioning logic from `conventional_commit`. ([75a6fda0](https://github.com/invertase/melos/commit/75a6fda09e2afdcea07d091e6cb48a2cbd2b7fac))
 - **DOCS**: document versioning ([#377](https://github.com/invertase/melos/issues/377)). ([cc64f1f4](https://github.com/invertase/melos/commit/cc64f1f48c032a60f1d58057df8e08f517c76d33))


## 2022-09-13

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.7.0`](#melos---v270)

---

#### `melos` - `v2.7.0`

 - **REFACTOR**: fix a few analyzer issues ([#365](https://github.com/invertase/melos/issues/365)). ([74adb062](https://github.com/invertase/melos/commit/74adb062650687a9b7bc8c108a96fbfbb71d023a))
 - **FIX**: handle prompts when no terminal is attached to stdio ([#370](https://github.com/invertase/melos/issues/370)). ([81e850e9](https://github.com/invertase/melos/commit/81e850e9d380e8474f76b813eafd887e50dddcd5))
 - **FIX**: run commands in single shell ([#369](https://github.com/invertase/melos/issues/369)). ([1ab2e290](https://github.com/invertase/melos/commit/1ab2e2902aedda02aed8a6bc009703bf1b8c01e3))
 - **FIX**: `scripts.*.exec.failFast` option in `melos.yaml` ([#359](https://github.com/invertase/melos/issues/359)). ([16fe6916](https://github.com/invertase/melos/commit/16fe691665466e81e34c87451e8b1ca32809bf95))
 - **FEAT**: Add support for specifying an IntelliJ module name prefix ([#349](https://github.com/invertase/melos/issues/349)). ([1d2720fa](https://github.com/invertase/melos/commit/1d2720fa7e73fc07766d0a9acd621fdb7f7fb311))


## 2022-07-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v0.4.3+1`](#conventional_commit---v0431)
 - [`melos` - `v2.6.0`](#melos---v260)

---

#### `conventional_commit` - `v0.4.3+1`

 - **REFACTOR**: enable more lint rules ([#346](https://github.com/invertase/melos/issues/346)). ([70448bec](https://github.com/invertase/melos/commit/70448bec7d8cf5f8d0a8dc8c2660e70033936329))

#### `melos` - `v2.6.0`

 - **REFACTOR**: use `homepage` and `repository` keys in `pubspec.yaml` ([#354](https://github.com/invertase/melos/issues/354)). ([c7a78e3a](https://github.com/invertase/melos/commit/c7a78e3af1ebc3d3a0d2973fdbe154813b8eb2e3))
 - **REFACTOR**: enable more lint rules ([#346](https://github.com/invertase/melos/issues/346)). ([70448bec](https://github.com/invertase/melos/commit/70448bec7d8cf5f8d0a8dc8c2660e70033936329))
 - **REFACTOR**: remove local fork of `yamlicious` ([#345](https://github.com/invertase/melos/issues/345)). ([64a15b83](https://github.com/invertase/melos/commit/64a15b83f87d9c21c0bcad10f4e6d4941f935091))
 - **REFACTOR**: remove local fork of `prompts` package ([#344](https://github.com/invertase/melos/issues/344)). ([200450c3](https://github.com/invertase/melos/commit/200450c3064ae461dafc1eebee285c762a28eba1))
 - **FIX**: don't override Intellij module config files ([#351](https://github.com/invertase/melos/issues/351)). ([850e9f82](https://github.com/invertase/melos/commit/850e9f8227ff3233b3f348260ec16ff05b13991d))
 - **FIX**: false positive for non-unique packages ([#348](https://github.com/invertase/melos/issues/348)). ([9c136194](https://github.com/invertase/melos/commit/9c136194ac888be5f6b6ccc0543ea369507ba129))
 - **FEAT**: write conventional commit scopes in changelog ([#341](https://github.com/invertase/melos/issues/341)). ([0c64d61e](https://github.com/invertase/melos/commit/0c64d61eb9fa0f65b85a21e0843e112d0b717733))
 - **DOCS**: update link to the FlutterFire repository ([#338](https://github.com/invertase/melos/issues/338)). ([344df53c](https://github.com/invertase/melos/commit/344df53c2bd8bd8e331708013e336fed9e820b81))


## 2022-06-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.5.0`](#melos---v250)

---

#### `melos` - `v2.5.0`

 - **FIX**: follow up [#330](https://github.com/invertase/melos/issues/330) ([#331](https://github.com/invertase/melos/issues/331)). ([f6eec0a2](https://github.com/invertase/melos/commit/f6eec0a295c186715a68ee5b6ee96f32de2184e9))
 - **FIX**: find packages in matched directories ([#330](https://github.com/invertase/melos/issues/330)). ([c7be5235](https://github.com/invertase/melos/commit/c7be523517155ab0a4221e3bf95474cd2cea17a3))
 - **FIX**: make file IO more robust ([#329](https://github.com/invertase/melos/issues/329)). ([dfd877d6](https://github.com/invertase/melos/commit/dfd877d62b607cf5c2c482c5a9719e4d5523606a))
 - **FIX**: handle `UsageException` ([#328](https://github.com/invertase/melos/issues/328)). ([c187f9d9](https://github.com/invertase/melos/commit/c187f9d99197d3549b3da9b9612509317f03171a))
 - **FEAT**: add `runPubGetOffline` option ([#326](https://github.com/invertase/melos/issues/326)). ([8358a5a1](https://github.com/invertase/melos/commit/8358a5a11b55a81e1a01b31fe1931f7ba88c07e0))
 - **FEAT**: add includeCommitId option ([#325](https://github.com/invertase/melos/issues/325)). ([e981adf7](https://github.com/invertase/melos/commit/e981adf72f2a53181f184239f592781c728616cb))
 - **FEAT**: add --diff filter ([#323](https://github.com/invertase/melos/issues/323)). ([2f6545f6](https://github.com/invertase/melos/commit/2f6545f658a2eabc50ab7c68f47326588d6eeb2c))


## 2022-06-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.4.0`](#melos---v240)

---

#### `melos` - `v2.4.0`

 - **REFACTOR**: encapsulate log formatting in `MelosLogger` ([#314](https://github.com/invertase/melos/issues/314)). ([ec808b02](https://github.com/invertase/melos/commit/ec808b0205cb267f3c8bedd8dce98a02f9f6a086))
 - **FIX**: pass extra args to script when invoked without `run` ([#316](https://github.com/invertase/melos/issues/316)). ([f0a62a2d](https://github.com/invertase/melos/commit/f0a62a2d124b4b8e29534c16daaff88a49f69442))
 - **FIX**: report all dependencies in `list` command ([#313](https://github.com/invertase/melos/issues/313)). ([bb76d3a1](https://github.com/invertase/melos/commit/bb76d3a126794df05d0c823f6f8aae0311761ae1))
 - **FIX**: respect user `dependency_overrides` ([#312](https://github.com/invertase/melos/issues/312)). ([ff5bfbe6](https://github.com/invertase/melos/commit/ff5bfbe6a43f3a1a788832951c1873d150a28d7d))
 - **FIX**: Run Process.runSync in another shell to get Dart version ([#300](https://github.com/invertase/melos/issues/300)). ([0aa81a7b](https://github.com/invertase/melos/commit/0aa81a7bbad0d635981ffd52d323fe80dff97458))
 - **FEAT**: simplify writing scripts that use `melos exec` ([#315](https://github.com/invertase/melos/issues/315)). ([3e5807dd](https://github.com/invertase/melos/commit/3e5807ddde999479c6d9937a131dd0919ad7dae8))


## 2022-05-16

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.3.1`](#melos---v231)

---

#### `melos` - `v2.3.1`

 - **FIX**: use global options when running scripts ([#296](https://github.com/invertase/melos/issues/296)). ([115d0471](https://github.com/invertase/melos/commit/115d04710028612686eba3cb669f93704cac5893))


## 2022-05-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.3.0`](#melos---v230)

---

#### `melos` - `v2.3.0`

 - **FIX**: respect filter flags in `melos bootstrap` ([#294](https://github.com/invertase/melos/issues/294)). ([c87287e0](https://github.com/invertase/melos/commit/c87287e00d27036b9860a33e26f06c0b3bfef76f))
 - **FEAT**: link to referenced issues/PRs in changelog ([#292](https://github.com/invertase/melos/issues/292)). ([1883020b](https://github.com/invertase/melos/commit/1883020b77829122ed368998752f0196d328c60d))
 - **FEAT**: remove dependency overrides from `pubspec_overrides.yaml` in `melos clean` ([#290](https://github.com/invertase/melos/issues/290)). ([869b2d69](https://github.com/invertase/melos/commit/869b2d695b0c00061b2de2c2c325acd48bdf5208))
 - **DOCS**: use `dart pub` instead of `pub` in `README.md` ([#293](https://github.com/invertase/melos/issues/293)). ([d6beb1c3](https://github.com/invertase/melos/commit/d6beb1c33a7b4512bfcbaeaa1b0b9985e2ac3fb5))


## 2022-05-09

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.2.0`](#melos---v220)

---

#### `melos` - `v2.2.0`

 - **FEAT**: add support for Dart/Flutter SDK at custom `sdkPath` (#288). ([740050c4](https://github.com/invertase/melos/commit/740050c4dd67938d0674ddd37f0291d52f331bd4))


## 2022-04-28

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v2.1.0`](#melos---v210)

---

#### `melos` - `v2.1.0`

 - **FEAT**: start to log `pub get` output if it runs for more than 10s (#286). ([fca44a48](https://github.com/invertase/melos/commit/fca44a480a3de9b888bde52abf184307f99b7476))
 - **FEAT**: add `command/bootstrap/runPubGetInParallel` `melos.yaml` option (#285). ([f48e8f14](https://github.com/invertase/melos/commit/f48e8f14f781b2fbc5663854808dd0f86a291f03))


## 2022-04-26

### Changes

---

Packages with breaking changes:

 - [`melos` - `v2.0.0`](#melos---v200)

---

#### `melos` - `v2.0.0`

 - **PERF**: run `pub get` in parallel during bootstrapping (#279). ([9870270d](https://github.com/invertase/melos/commit/9870270dbe7a6b5834110aeae0e49d79ca3b8c42))
 - **FIX**: handle unresolvable symbolic links (#280). ([70094363](https://github.com/invertase/melos/commit/700943631a84a88270a99f3baf6dcb2843c584d1))
 - **DOCS**: added WiFiFlutter as proj using melos (#281). ([2c900ee8](https://github.com/invertase/melos/commit/2c900ee853ec865529950f4eaa3b5ef606b684cf))
 - **FIX**: `melos bootstrap` now correctly handles path dependencies (#268). ([96457b59](https://github.com/invertase/melos/commit/96457b59c00feed97e4204fcea24706c1510a8fb))
 - **FEAT**: allow checking melos version (`melos --version`) outside of workspaces & set up autoupdater (#276). ([c3dc28f7](https://github.com/invertase/melos/commit/c3dc28f7832561e175ff0097c21bacef9501a4d3))
 - **BREAKING** **REFACTOR**: remove `--all` flag from list command & show private packages by default (you can use the `--no-private` filter flag instead to hide private packages) (#275). ([921ec4e4](https://github.com/invertase/melos/commit/921ec4e4de7e87a19a6017f87d4691f99f8c7f32))
 - **FEAT**: add support for bootstrapping with pubspec overrides (#273). ([236e24f4](https://github.com/invertase/melos/commit/236e24f4ef36d088b18f716ae4b030d9c514ca25))

## 2022-04-26

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v1.6.0-dev.2`](#melos---v160-dev2)

---

#### `melos` - `v1.6.0-dev.2`

 - **PERF**: run `pub get` in parallel during bootstrapping (#279). ([9870270d](https://github.com/invertase/melos/commit/9870270dbe7a6b5834110aeae0e49d79ca3b8c42))
 - **FIX**: handle unresolvable symbolic links (#280). ([70094363](https://github.com/invertase/melos/commit/700943631a84a88270a99f3baf6dcb2843c584d1))
 - **DOCS**: added WiFiFlutter as proj using melos (#281). ([2c900ee8](https://github.com/invertase/melos/commit/2c900ee853ec865529950f4eaa3b5ef606b684cf))


## 2022-04-12

### Changes

---

Packages with breaking changes:

 - [`melos` - `v1.6.0-dev.1`](#melos---v160-dev1)

Packages with other changes:

 - There are no other changes in this release.

---

#### `melos` - `v1.6.0-dev.1`

 - **FIX**: `melos bootstrap` now correctly handles path dependencies (#268). ([96457b59](https://github.com/invertase/melos/commit/96457b59c00feed97e4204fcea24706c1510a8fb))
 - **FEAT**: allow checking melos version (`melos --version`) outside of workspaces & set up autoupdater (#276). ([c3dc28f7](https://github.com/invertase/melos/commit/c3dc28f7832561e175ff0097c21bacef9501a4d3))
 - **BREAKING** **REFACTOR**: remove `--all` flag from list command & show private packages by default (you can use the `--no-private` filter flag instead to hide private packages) (#275). ([921ec4e4](https://github.com/invertase/melos/commit/921ec4e4de7e87a19a6017f87d4691f99f8c7f32))


## 2022-04-11

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v1.6.0-dev.0`](#melos---v160-dev0)

---

#### `melos` - `v1.6.0-dev.0`

 - **FEAT**: add support for bootstrapping with pubspec overrides (#273). ([236e24f4](https://github.com/invertase/melos/commit/236e24f4ef36d088b18f716ae4b030d9c514ca25))


## 2022-03-22

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v1.5.2`](#melos---v152)

---

#### `melos` - `v1.5.2`

 - **FIX**: hosted dependency version regex (#262). ([b6e1bf4e](https://github.com/invertase/melos/commit/b6e1bf4e5c07ff78bb572bf864edd3023d6e4249))


## 2022-03-21

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v1.5.1`](#melos---v151)

---

#### `melos` - `v1.5.1`

 - **FIX**: support external hosted dependencies (#254). ([0f904f36](https://github.com/invertase/melos/commit/0f904f3630342188162714ac06b6cac99e925552))


## 2022-03-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`conventional_commit` - `v0.4.3`](#conventional_commit---v043)
 - [`melos` - `v1.5.0`](#melos---v150)

---

#### `conventional_commit` - `v0.4.3`

 - **FEAT**: allow prefixes before conventional commit type (#259). ([e856cfa5](https://github.com/invertase/melos/commit/e856cfa59f3a3c2b5bd753d2be0a1a0a512822a0))

#### `melos` - `v1.5.0`

 - **FIX**: export `MelosConfigException` for programatic usage. ([8b7fbfb5](https://github.com/invertase/melos/commit/8b7fbfb55ea223c11da370e4b2b3feb57c347f20))
 - **FEAT**: support git hosted package dependencies when versioning (#256). ([c76c08f3](https://github.com/invertase/melos/commit/c76c08f3660ae7679a4ab7631d633ba05e36e608))
 - **FEAT**: get published package versions from `pubspec.yaml` -> `publish_to` if set, instead of pub.dev (#253). ([9a5cb26e](https://github.com/invertase/melos/commit/9a5cb26e19a8de3d2a13ea460ba5864005e4e9b4))


## 2022-03-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v1.4.0`](#melos---v140)

---

#### `melos` - `v1.4.0`

 - **FIX**: don't use `Enum.name` (#251). ([27dcc7ad](https://github.com/invertase/melos/commit/27dcc7ad9f40876b682cbb783717bd08a4b485d4))
 - **FEAT**: add flag to show relative paths when using `list` (FR #246) (#257). ([06be8a14](https://github.com/invertase/melos/commit/06be8a1435abd7860b24b3be34706a83bd9d1ae5))


## 2022-02-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`melos` - `v1.3.0`](#melos---v130)

---

#### `melos` - `v1.3.0`

 - **FEAT**: add `--manual-version` option to `version` command (#242). ([279c53e4](https://github.com/invertase/melos/commit/279c53e44c735c1ef2339d1c73f097e820a72251))


## 2022-02-09

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.2.2`](#melos---v122)

---

#### `melos` - `v1.2.2`

 - **FIX**: fully consume `pub get` output when bootstrapping (#240).


## 2022-02-04

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.2.1`](#melos---v121)

---

#### `melos` - `v1.2.1`

 - **FIX**: bump `platform` dependency to to 3.1.0 to support latest Flutter/Dart versions (#237).


## 2022-01-26

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.2.0`](#melos---v120)

---

#### `melos` - `v1.2.0`

 - **FIX**: Issue where symlinks are followed too deeply causing a "File name too long" exception (#227).
 - **FEAT**: allow passing additional arguments to run commands (#231).
 - **DOCS**: add groveman as a project using melos (#225).


## 2022-01-07

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`conventional_commit` - `v0.4.2`](#conventional_commit---v042)

Packages with dependency updates only:

> Packages listed below depend on other packages in this workspace that have had changes. Their versions have been incremented to bump the minimum dependency versions of the packages they depend upon in this project.

- `melos` - `v1.1.2`

---

#### `conventional_commit` - `v0.4.2`

 - **FEAT**: relax commit message validation to accept commit messages without spaces before the description (after `:`).


## 2022-01-07

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.1.1`](#melos---v111)

---

#### `melos` - `v1.1.1`

 - **FIX**: ensure `.fvm` directories are excluded when resolving packages.
 - **DOCS**: add Flame to projects using Melos (#221).


## 2022-01-04

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.1.0`](#melos---v110)

---

#### `melos` - `v1.1.0`

 - **FEAT**: follow symlinks when resolving packages (#211).
 - **FEAT**: specifying a `Logger` is now optional when using Melos programmatically (#219).
 - **FEAT**: add repository host support for `GitLab` (#220).


## 2021-12-17

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.0.0`](#melos---v100)

Packages graduated to a stable release (see pre-releases prior to the stable version for changelog entries):

- `ansi_styles` - `v0.3.1`
- `conventional_commit` - `v0.4.1`

---

#### `melos` - `v1.0.0`

- **FIX**: a dependent packages `dependentsInWorkspace` dependents should also be added to `dependentPackagesToVersion`. ([5e7e8c75](https://github.com/invertase/melos/commit/5e7e8c756d4d0bebf403056aa863b88c502b69c2))
- **FIX**: ensure local versions of transitive dependencies are bootstrapped (#185).
- **FIX**: don't remove pubspec.lock when `clean` is ran (fixes #129).
- **FIX**: melos_tools path incorrect on certain platforms (fixes #144).
- **FEAT**: Match unknown commands with scripts (#167).
- **FEAT**: Added an error message when multiple packages in the workspace have the same name (#178).
- **FEAT**: verbose logging now logs package commit messages when versioning (#203). ([b87fb8dc](https://github.com/invertase/melos/commit/b87fb8dcf21d0aeb8524cd9212e21115829d5c0d))
- **FEAT**: optionally allow generating workspace root change logs (#161). ([56fcdff6](https://github.com/invertase/melos/commit/56fcdff6640f73a01c6d7e5f7fb453bf8ef5666e))
- **FEAT**: Add topological sort to publish command (#199).
- **FEAT**: use `dart` tool to run `pub get` in pure Dart package (#201).
- **FEAT**: respect exact version constraints when updating dependents (#194).
- **FEAT**: add support for linking to commits in changelog (#186).
- **FEAT**: add support for printing current Melos version via `-v` or `--version` (#155).
- **FEAT**: added config validation and type-safe Dart API (#139) (#140).
- **FEAT**: migrate Melos to null-safety (#115).
- **FEAT**: added "preversion" script hook, to perform actions when using `melos version` _before_ pubspec files are modified.
- **FEAT**: added `melos.yaml` validation
- **FEAT**: it is now possible to programmatically use Melos commands by importing `package:melos/melos.dart`:

```dart
final melos = Melos(workingDirectory: Directory.current);

await melos.bootstrap();
await melos.publish(dryRun: false);
```

## 2021-12-08

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.0.0-dev.14`](#melos---v100-dev14)

---

#### `melos` - `v1.0.0-dev.14`

- **FIX**: a dependent packages `dependentsInWorkspace` dependents should also be added to `dependentPackagesToVersion`.

## 2021-12-06

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.0.0-dev.13`](#melos---v100-dev13)

---

#### `melos` - `v1.0.0-dev.13`

- **FEAT**: verbose logging now logs package commit messages when versioning (#203).

## 2021-12-05

### Changes

---

Packages with breaking changes:

- There are no breaking changes in this release.

Packages with other changes:

- [`melos` - `v1.0.0-dev.12`](#melos---v100-dev12)

---

#### `melos` - `v1.0.0-dev.12`

- **FEAT**: optionally allow generating workspace root change logs (#161).
