// Builds what the KrackLoop app downloads: `bun build.ts`.
//
//   dist/catalog.json        the list of labs: id, version, track, title and each bundle's sha256
//   dist/labs/<id>.json      one lab: lab.json, setup.sh, every step's scripts and the files
//
// The app fetches catalog.json, downloads any bundle whose hash it doesn't have, checks the hash
// and validates the bundle before using it. dist/ is committed: the app reads it from the repo.
import { createHash } from "node:crypto";
import { mkdir, readdir, readFile, rm, writeFile } from "node:fs/promises";
import { join, relative, sep } from "node:path";

const FORMAT = 1;
const root = import.meta.dir;
const out = join(root, "dist");

async function walk(dir: string): Promise<string[]> {
  const entries = await readdir(dir, { withFileTypes: true }).catch(() => []);
  const nested = await Promise.all(entries.map((e) => (e.isDirectory() ? walk(join(dir, e.name)) : [join(dir, e.name)])));
  return nested.flat().sort();
}

const text = (path: string) => readFile(path, "utf8").catch(() => "");

function fail(lab: string, message: string): never {
  console.error(`✗ ${lab}: ${message}`);
  process.exit(1);
}

const dirs = (await readdir(join(root, "labs"), { withFileTypes: true })).filter((d) => d.isDirectory()).map((d) => d.name).sort();
await rm(out, { recursive: true, force: true });
await mkdir(join(out, "labs"), { recursive: true });

const catalog = [];
for (const name of dirs) {
  const dir = join(root, "labs", name);
  const lab = JSON.parse(await readFile(join(dir, "lab.json"), "utf8"));
  if (lab.id !== name) fail(name, `lab.json id is "${lab.id}", but the folder is "${name}"`);
  if (!Number.isInteger(lab.version) || lab.version < 1) fail(name, "version must be a whole number from 1");
  if (!Array.isArray(lab.steps) || !lab.steps.length) fail(name, "no steps");

  const steps = [];
  for (const step of lab.steps) {
    const base = join(dir, "steps", step.id);
    const [doc, brk, check, solution] = await Promise.all(["README.md", "break.sh", "check.sh", "solution.sh"].map((f) => text(join(base, f))));
    if (!doc.trim()) fail(name, `${step.id} has no README.md`);
    if (!check.trim()) fail(name, `${step.id} has no check.sh`);
    if (!solution.trim()) fail(name, `${step.id} has no solution.sh`);
    steps.push({ id: step.id, doc, break: brk, check, solution });
  }

  // Scripts (files starting with #!) are executable in the container; the rest aren't.
  const files = await Promise.all(
    (await walk(join(dir, "files"))).filter((p) => !p.endsWith(".DS_Store")).map(async (path) => {
      const content = await readFile(path);
      return {
        path: relative(join(dir, "files"), path).split(sep).join("/"),
        mode: content.subarray(0, 2).toString() === "#!" ? 0o755 : 0o644,
        data: content.toString("base64"),
      };
    }),
  );

  const bundle = JSON.stringify({ format: FORMAT, lab, setup: await text(join(dir, "setup.sh")), boot: await text(join(dir, "boot.sh")), steps, files });
  const sha256 = createHash("sha256").update(bundle).digest("hex");
  await writeFile(join(out, "labs", `${name}.json`), bundle);
  catalog.push({ id: lab.id, version: lab.version, track: lab.track, title: lab.title, path: `labs/${name}.json`, sha256, size: Buffer.byteLength(bundle) });
  console.log(`✓ ${name} v${lab.version} (${lab.steps.length} steps, ${files.length} files)`);
}

await writeFile(join(out, "catalog.json"), JSON.stringify({ format: FORMAT, labs: catalog }, null, 2) + "\n");
console.log(`\n${catalog.length} labs → dist/`);
