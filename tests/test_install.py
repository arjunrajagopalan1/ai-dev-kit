"""Check both adapters without touching the user's configuration."""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

try:
    import tomllib
except ImportError:
    try:
        import tomli as tomllib
    except ImportError:
        from pip._vendor import tomli as tomllib

ROOT = Path(__file__).resolve().parents[1]
ROLES = {"code-explorer", "planner", "architect", "developer", "reviewer"}


class InstallerTest(unittest.TestCase):
    def test_adapters(self):
        for adapter in ("claude", "codex"):
            with self.subTest(adapter=adapter), tempfile.TemporaryDirectory() as directory:
                self.check_install(adapter, Path(directory))

    def check_install(self, adapter, home):
        def install():
            result = subprocess.run(
                ["bash", "install.sh", adapter], cwd=ROOT,
                env=dict(os.environ, HOME=str(home)), check=True,
                capture_output=True, text=True)
            for path in (ROOT, home):
                self.assertFalse(str(path) in result.stdout + result.stderr,
                                 "Installer printed an absolute local path")
            return result.stdout

        install()
        base = home / ("." + adapter)
        agents = base / "agents"
        claude = adapter == "claude"
        skills = (base if claude else home / ".agents") / "skills"
        instructions = base / ("CLAUDE.md" if claude else "AGENTS.md")
        self.assertEqual(instructions.read_bytes(),
                         (ROOT / "adapters/global-instructions.md").read_bytes())
        for skill in (ROOT / "skills").glob("*/SKILL.md"):
            self.assertEqual((skills / skill.parent.name / skill.name).read_bytes(),
                             skill.read_bytes())

        self.assertEqual({path.stem for path in agents.iterdir()}, ROLES)
        for role in ROLES:
            source = (ROOT / "agents" / (role + ".md")).read_text()
            if claude:
                raw = (agents / (role + ".md")).read_text()
                prefix, header, body = raw.split("---\n", 2)
                self.assertEqual(prefix, "")
                config = dict(line.split(": ", 1) for line in header.splitlines())
                tools = "Read, Grep, Glob"
                if role == "developer":
                    tools += ", Edit, Write, Bash"
                self.assertEqual(config["tools"], tools)
            else:
                config = tomllib.loads((agents / (role + ".toml")).read_text())
                body = config["developer_instructions"]
                expected = None if role == "developer" else "read-only"
                self.assertEqual(config.get("sandbox_mode"), expected)
            self.assertEqual(config["name"], role)
            self.assertTrue(config["description"])
            self.assertEqual(body, source)

        customized = [instructions, skills / "feature-development/SKILL.md",
                      agents / ("planner.md" if claude else "planner.toml")]
        for path in customized:
            path.write_text("local changes")
        output = install()
        self.assertIn("adapters/global-instructions.md", output)
        self.assertIn("~/" + instructions.relative_to(home).as_posix(), output)
        for path in customized:
            self.assertEqual(path.read_text(), "local changes")


if __name__ == "__main__":
    unittest.main()
