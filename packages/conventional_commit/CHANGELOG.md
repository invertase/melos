## 1.0.2

 - **FIX**(conventional_commit): only treat a BREAKING CHANGE footer line as a breaking change ([#1141](https://github.com/invertase/melos/issues/1141)). ([4c4bca21](https://github.com/invertase/melos/commit/4c4bca21f2f8c1960f091fb0c15b2b257241db4f))

## 1.0.1

 - **FIX**(conventional_commit): anchor header regex so free-form messages aren't parsed as conventional commits ([#1134](https://github.com/invertase/melos/issues/1134)). ([2462acfb](https://github.com/invertase/melos/commit/2462acfb754b9060d8e8c835a0cd7cd7d74b93f2))

## 1.0.0

 - **FIX**(conventional_commit): preserve body text matching a footer ([#1126](https://github.com/invertase/melos/issues/1126)). ([c654e3a6](https://github.com/invertase/melos/commit/c654e3a6d58175ce04c9fa72fef1c117623e53e4))

## 0.6.1+1

 - **FIX**: Update to Dart SDK 3.8.0 and preserve trailing commas ([#908](https://github.com/invertase/melos/issues/908)). ([eecfa4ea](https://github.com/invertase/melos/commit/eecfa4ea7caff55a58ad98d712213320285a0039))

## 0.6.1

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: Migrate to use the Pub workspaces feature ([#816](https://github.com/invertase/melos/issues/816)). ([3602d904](https://github.com/invertase/melos/commit/3602d904fbde7f3fc7d918ab8413483efef42b20))

## 0.6.0+1

 - **FIX**: commit scopes that contain "-" should be treated as valid scopes ([#496](https://github.com/invertase/melos/issues/496)). ([615c208e](https://github.com/invertase/melos/commit/615c208e08bb6c7a4c159fe0a06561b0b42edd50))

## 0.6.0

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: upgrade minimum Dart SDK version to 2.18.0 ([#429](https://github.com/invertase/melos/issues/429)). ([fa81cba0](https://github.com/invertase/melos/commit/fa81cba00960ef04702d1535f57cb644ffcaeaae))

## 0.6.0-dev.0

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: upgrade minimum Dart SDK version to 2.18.0 ([#429](https://github.com/invertase/melos/issues/429)). ([fa81cba0](https://github.com/invertase/melos/commit/fa81cba00960ef04702d1535f57cb644ffcaeaae))

## 0.5.0+1

 - **FIX**: Merge commits should be versioned ([#407](https://github.com/invertase/melos/issues/407)). ([01d4cd0d](https://github.com/invertase/melos/commit/01d4cd0d01e87fa836d0bb92949a8ccccb8f8027))

## 0.5.0

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: allow custom type. ([e55edb54](https://github.com/invertase/melos/commit/e55edb54ed2bfc8cb1e2e9205831930c35ce47d8))

## 0.4.3+1

 - **REFACTOR**: enable more lint rules ([#346](https://github.com/invertase/melos/issues/346)). ([70448bec](https://github.com/invertase/melos/commit/70448bec7d8cf5f8d0a8dc8c2660e70033936329))

## 0.4.3

 - **FEAT**: allow prefixes before conventional commit type (#259). ([e856cfa5](https://github.com/invertase/melos/commit/e856cfa59f3a3c2b5bd753d2be0a1a0a512822a0))

## 0.4.2

 - **FEAT**: relax commit message validation to accept commit messages without spaces before the description (after `:`). ([ddf7fb11](https://github.com/invertase/melos/commit/ddf7fb1114926f4b27a1913c5987ffba66c79686))

## 0.4.1

 - Graduate package to a stable release. See pre-releases prior to this version for changelog entries.

## 0.4.1-dev.1

 - **DOCS**: fix a few things and expand page for `melos.yaml` (#200).

## 0.4.1-dev.0

 - **FIX**: commit scope should support asterisk characters (#130).
 - **FEAT**: added config validation and type-safe Dart API (#139) (#140).
 - **FEAT**: migrate Melos to null-safety (#115).

## 0.4.0

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: migrate conventional_commit to null-safety (#114).

## 0.3.0+1

 - **FIX**: scope list can support spaces.

## 0.3.0

> Note: This release has breaking changes.

 - **BREAKING** **FEAT**: add support for parsing body and breaking change descriptions.

## 0.2.0

> Note: This release has breaking changes.

 - **BREAKING** **REFACTOR**: rework bootstrap behaviour (see #51 for more info).

## 0.1.0+2

 - **REFACTOR**: break out conventional_commit package.

