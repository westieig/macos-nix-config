_:
let
  rule = effect: action: resource: { inherit action resource effect; };
  allow = rule "allow";
  ask = rule "ask";
  deny = rule "deny";

  # Read-only inspection commands that are safe to run without a prompt.
  shellInspect = [
    "ls *"
    "pwd"
    "tree *"
    "rg *"
    "fd *"
    "head *"
    "tail *"
    "wc *"
    "du *"
    "df *"
    "stat *"
    "file *"
    "which *"
    "git status *"
    "git diff *"
    "git log *"
    "git show *"
    "git blame *"
    "git rev-parse *"
    "git remote -v"
    "git branch"
    "git branch --list*"
    "git ls-files *"
    "just --list*"
    "just --show *"
    "nix flake show *"
    "nix flake metadata *"
    "nix eval *"
    "nix search *"
    "nix path-info *"
  ];

  # Build, test and lint commands that are safe to run without a prompt.
  shellCheck = [
    "just build *"
    "just check *"
    "just test *"
    "nix build *"
    "nix flake check *"
    "bun test *"
    "bun run build *"
    "bun run test *"
    "bun run lint *"
    "bun run typecheck *"
    "npm test *"
    "npm run build *"
    "npm run test *"
    "npm run lint *"
    "npm run typecheck *"
    "cargo build *"
    "cargo check *"
    "cargo test *"
    "cargo clippy *"
    "cargo fmt --check*"
    "go build *"
    "go test *"
    "go vet *"
    "pytest *"
    "python -m pytest *"
    "make build *"
    "make test *"
    "make check *"
    "cmake --build *"
    "swift build *"
    "swift test *"
    "shellcheck *"
    "ruff check *"
  ];

  # Paths the model must never read or edit.
  secretPaths = [
    "~/.ssh/*"
    "~/.aws/*"
    "~/.gnupg/*"
    "~/.config/gh/*"
    "~/.local/share/opencode/auth.json"
    "~/.config/opencode/service.json"
    "~/.netrc"
    "~/.npmrc"
    "~/.pypirc"
    "~/.docker/config.json"
    "~/.kube/config"
    "~/Library/Keychains/*"
    "/Library/Keychains/*"
  ];

  # Shell patterns for the same secrets. `~` is not expanded in shell rules,
  # so match on the path segment instead.
  secretShell = [
    "*/.ssh/*"
    "*/.aws/*"
    "*/.gnupg/*"
    "*/.config/gh/*"
    "*/.local/share/opencode/auth.json*"
    "*/.config/opencode/service.json*"
    "*/.netrc*"
    "*/.npmrc*"
    "*/.pypirc*"
    "*/.docker/config.json*"
    "*/.kube/config*"
    "*/Library/Keychains/*"
  ];

  settings = {
    "$schema" = "https://opencode.ai/config.json";

    model = "opencode/deepseek-v4.1-flash-free";
    default_agent = "plan";

    # Privacy: never share sessions; telemetry export is opt-in via
    # OTEL_EXPORTER_OTLP_ENDPOINT and stays off unless that is set.
    share = "disabled";

    permissions =
      [
        # Anything not explicitly allowed below asks first.
        (ask "*" "*")

        # Normal agent interaction and code-mode plumbing.
        (allow "question" "*")
        (allow "execute" "*")
        (allow "subagent" "*")

        # Reading and searching is allowed; edits always ask.
        (allow "read" "*")
        (allow "glob" "*")
        (allow "grep" "*")
        (ask "edit" "*")

        # Shell asks by default, then the allowlists open up safe commands.
        (ask "shell" "*")

        # Reading outside the project asks first.
        (ask "external_directory" "*")
      ]
      ++ map (allow "shell") (shellInspect ++ shellCheck)
      ++ [
        (ask "shell" "*.env*")
        (deny "shell" "sudo *")
        (deny "shell" "security *")
        (deny "shell" "gh auth token*")
      ]
      ++ map (deny "read") secretPaths
      ++ map (deny "edit") secretPaths
      ++ map (deny "shell") secretShell;

    commands = {
      review = {
        description = "Review changes for correctness and missing tests";
        agent = "plan";
        template = "Review $ARGUMENTS. Report bugs and security issues first, then missing tests.";
      };

      explain = {
        description = "Explain code or a file";
        agent = "plan";
        template = "Explain $ARGUMENTS. Cover what it does, how the parts fit together, and any non-obvious behavior or edge cases.";
      };
    };
  };

  agentsMd = ''
    # Global instructions

    Guidance in this file applies to every OpenCode session. Keep answers
    concise and put repo-specific rules in the repo's own `AGENTS.md`.

    - Match the existing style of the codebase before introducing new patterns.
    - Only comment non-obvious code; do not add narration comments.
    - Run the project's checks (build, tests, linters) before calling work done.
    - Never commit or push unless explicitly asked.
    - Ask before adding a new dependency or package.
  '';
in
{
  xdg.configFile = {
    "opencode/opencode.json".text = builtins.toJSON settings;
    "opencode/AGENTS.md".text = agentsMd;
  };
}
