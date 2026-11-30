### Publishing locale packs to CurseForge

Create a separate CurseForge project for each locale. In the GitHub repository's
Actions variables, set `CF_PROJECT_ID_deDE`, `CF_PROJECT_ID_esES`,
`CF_PROJECT_ID_esMX`, `CF_PROJECT_ID_frFR`, `CF_PROJECT_ID_itIT`,
`CF_PROJECT_ID_koKR`, `CF_PROJECT_ID_ptBR`, `CF_PROJECT_ID_ruRU`,
`CF_PROJECT_ID_zhCN`, and `CF_PROJECT_ID_zhTW` to the corresponding numeric
project IDs. The existing `CF_API_KEY` secret must have access to those projects.
Locales without an ID are skipped. A tag triggers the normal Raven release and
the configured locale releases independently.

Each locale's `pkgmeta.yaml` applies only to its own CurseForge package. The
workflow stages the locale in a temporary Git repository because the packager
requires its packaging root to be a Git checkout. Its generated changelog comes
from that temporary repository, not the original repository's history.

The packager does not detect the `_Forever.toc` flavor automatically; verify
the CurseForge game-version metadata before distributing a Forever release.