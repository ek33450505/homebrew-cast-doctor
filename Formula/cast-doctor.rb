class CastDoctor < Formula
  desc "Read-only health check for any Claude Code install"
  homepage "https://github.com/ek33450505/cast-doctor"
  url "https://github.com/ek33450505/cast-doctor/archive/refs/tags/v0.1.0.tar.gz"
  version "0.1.0"
  sha256 "eaf553d13871d7dae16e8612b8edcd1c32585c8c9098514b51e8a1d74dc44c03"
  license "MIT"

  def install
    prefix.install "install.sh"
    prefix.install "uninstall.sh"
    prefix.install "VERSION"
    prefix.install "README.md"
    prefix.install "LICENSE"
    (prefix/"bin").install Dir["bin/*"]

    # Symlink the CLI into HOMEBREW_PREFIX/bin so it's on PATH immediately
    bin.install_symlink prefix/"bin/cast-doctor"
  end

  def caveats
    <<~EOS
      cast-doctor is now on your PATH.

      Try it:
        cast-doctor              # full health check
        cast-doctor --quick      # skip slow checks
        cast-doctor --json       # machine-readable output

      cast-doctor is read-only — it never writes, modifies, or migrates anything.

      See: https://github.com/ek33450505/cast-doctor
    EOS
  end

  test do
    assert_predicate prefix/"bin/cast-doctor", :exist?
    assert_match "cast-doctor", shell_output("#{bin}/cast-doctor version 2>&1")
  end
end
