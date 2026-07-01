class CastDoctor < Formula
  desc "Read-only health check for any Claude Code install"
  homepage "https://github.com/ek33450505/cast-doctor"
  url "https://github.com/ek33450505/cast-doctor/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "311caa552ee1295310dab7d54ec406d06b85ae3ac9a6b68429030d22b80782ec"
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
