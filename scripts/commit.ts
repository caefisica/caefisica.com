// Commits the working-tree changes under the given paths to master through
// GitHub's createCommitOnBranch, which GitHub signs. master requires signed
// commits, and a workflow has no key of its own to sign a git commit with.
//
// Usage: bun scripts/commit.ts MESSAGE PATH...
// Needs GH_TOKEN with contents: write and GITHUB_REPOSITORY (owner/name).
import { Buffer } from "node:buffer";

const [message, ...paths] = process.argv.slice(2);
const token = process.env.GH_TOKEN;
const repository = process.env.GITHUB_REPOSITORY;
if (!message || !paths.length || !token || !repository) {
  console.error(
    "usage: GH_TOKEN=... GITHUB_REPOSITORY=owner/name bun scripts/commit.ts MESSAGE PATH...",
  );
  process.exit(2);
}

function git(...args: string[]): string {
  const run = Bun.spawnSync(["git", ...args]);
  if (run.exitCode !== 0) throw new Error(run.stderr.toString());
  return run.stdout.toString();
}

async function graphql(query: string, variables: object) {
  const response = await fetch("https://api.github.com/graphql", {
    method: "POST",
    headers: { authorization: `bearer ${token}` },
    body: JSON.stringify({ query, variables }),
  });
  const body = await response.json();
  if (!response.ok || body.errors) {
    throw new Error(JSON.stringify(body.errors ?? body));
  }
  return body.data;
}

git("add", "--all", "--", ...paths);
const names = (filter: string) =>
  git(
    "diff",
    "--cached",
    "--name-only",
    "-z",
    `--diff-filter=${filter}`,
    "--",
    ...paths,
  )
    .split("\0")
    .filter(Boolean);
const additions = await Promise.all(
  names("d").map(async (path) => ({
    path,
    contents: Buffer.from(await Bun.file(path).arrayBuffer()).toString(
      "base64",
    ),
  })),
);
const deletions = names("D").map((path) => ({ path }));
if (!additions.length && !deletions.length) {
  console.log("Nothing changed.");
  process.exit(0);
}

// The commit writes whole files, so it applies on the current master even when
// master moved while the job ran.
const [owner, name] = repository.split("/");
const head = await graphql(
  'query($owner: String!, $name: String!) { repository(owner: $owner, name: $name) { ref(qualifiedName: "refs/heads/master") { target { oid } } } }',
  { owner, name },
);
const commit = await graphql(
  "mutation($input: CreateCommitOnBranchInput!) { createCommitOnBranch(input: $input) { commit { oid url } } }",
  {
    input: {
      branch: { repositoryNameWithOwner: repository, branchName: "master" },
      expectedHeadOid: head.repository.ref.target.oid,
      message: { headline: message },
      fileChanges: { additions, deletions },
    },
  },
);
console.log(
  `Committed ${additions.length + deletions.length} files: ${commit.createCommitOnBranch.commit.url}`,
);
