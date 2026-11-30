"""Build standalone Raven Database language pack archives."""

import argparse
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
LOCALES = ("deDE", "esES", "esMX", "frFR", "itIT", "koKR", "ptBR", "ruRU", "zhCN", "zhTW")


def build(output, version):
    output.mkdir(parents=True, exist_ok=True)
    for locale in LOCALES:
        addon = f"Raven_Database_{locale}"
        source = ROOT / addon
        if not source.is_dir():
            raise FileNotFoundError(f"Missing language pack: {source}")
        with ZipFile(output / f"{addon}.zip", "w", ZIP_DEFLATED) as archive:
            for path in sorted(source.rglob("*")):
                if not path.is_file():
                    continue
                name = (Path(addon) / path.relative_to(source)).as_posix()
                if path.suffix == ".toc":
                    archive.writestr(name, path.read_text(encoding="utf-8").replace("@project-version@", version))
                else:
                    archive.write(path, name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    build(args.output, args.version)