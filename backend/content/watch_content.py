# Watches guide sources and syncs published changes to local Supabase.
# Reuses the administrative importer to validate guides and refresh the seed.

import hashlib
import logging
import re
import subprocess
import time

from import_process import CONTENT, SEED, apply_local, published_catalog, seed_sql, write_sql


LOG = logging.getLogger("content")
RETRY_SECONDS = 5


def snapshot(folder):
    return {
        path.relative_to(folder): hashlib.sha256(path.read_bytes()).digest()
        for path in folder.rglob("*")
        if path.name == "process.json" or path.suffix == ".md"
    }


class ContentWatcher:
    def __init__(self, folder=CONTENT, seed=SEED):
        self.folder = folder
        self.seed = seed
        self.observed = None
        self.applied = {}
        self.pending = False
        self.retry_at = 0
        self.last_error = None

    def poll(self):
        try:
            files = snapshot(self.folder)
            if files != self.observed:
                if self.observed is not None:
                    changed = set(files) | set(self.observed)
                    for path in sorted(changed):
                        if files.get(path) != self.observed.get(path):
                            LOG.info("Changed: %s", path)
                self.observed = files
                self.pending = True
                self.retry_at = 0
                # Wait for two matching scans to group rapid and atomic editor saves.
                return
            if not self.pending or time.monotonic() < self.retry_at:
                return
            self.sync(files)
        except (OSError, ValueError, RuntimeError, subprocess.TimeoutExpired) as error:
            message = str(error)
            if message != self.last_error:
                LOG.error("%s. Check the source files and local Supabase. Retrying in %ds.", message, RETRY_SECONDS)
            self.last_error = message
            self.pending = True
            self.retry_at = time.monotonic() + RETRY_SECONDS

    def sync(self, files):
        catalog = published_catalog(self.folder)
        if files != snapshot(self.folder):
            return

        # A missing or renamed guide needs review before dropping it from the seed.
        known = set(self.applied)
        if self.seed.exists():
            saved = self.seed.read_text(encoding="utf-8")
            known.update(re.findall(r"^-- Guide: ([a-z0-9_-]+)$", saved, re.MULTILINE))
        missing = known.difference(catalog)
        if missing:
            raise ValueError(f"Restore or review missing published guides: {', '.join(sorted(missing))}")

        changed = [code for code, sql in catalog.items() if sql != self.applied.get(code)]
        if changed:
            LOG.info("Importing into local Supabase: %s", ", ".join(changed))
            apply_local("\n".join(catalog[code] for code in changed))
            self.applied = catalog
        if catalog:
            write_sql(self.seed, seed_sql(catalog))
        if self.last_error:
            LOG.info("Sync recovered")
        LOG.info("Up to date. Published guides: %d. Imported: %d.", len(catalog), len(changed))
        self.pending = False
        self.last_error = None


def main():
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s", datefmt="%H:%M:%S")
    watcher = ContentWatcher()
    LOG.info("Watching %s for local guide changes. Press Ctrl+C to stop.", CONTENT)
    try:
        while True:
            watcher.poll()
            time.sleep(1)
    except KeyboardInterrupt:
        LOG.info("Stopped content watcher")


if __name__ == "__main__":
    main()
