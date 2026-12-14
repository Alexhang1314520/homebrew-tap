class Spotlightcut < Formula
  desc "Batch-exclude dev repos and AI agent caches from macOS Spotlight"
  homepage "https://github.com/Alexhang1314520/SpotlightCut"
  url "https://github.com/Alexhang1314520/SpotlightCut/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "d24407fae58c0a2db867368c29d7677bf7f0cd354508fd9af417a6fbd0771860"
  license "MIT"

  depends_on :macos

  def install
    bin.install "spc"
    pkgshare.install "config.example.conf"
  end

  def caveats
    <<~EOS
      Quick start:
        spc audit        # Audit Spotlight CPU time & top indexed folders
        spc dry-run      # Preview directories to exclude
        sudo spc apply   # Apply exclusions & reload Spotlight
        spc verify       # Verify indexed counts drop to 0

      Note: If `sudo spc apply` reports permission denied on VolumeConfiguration.plist,
      grant Full Disk Access to your terminal app in System Settings -> Privacy & Security.

      Optional config template:
        #{opt_pkgshare}/config.example.conf
    EOS
  end

  test do
    assert_match "SpotlightCut (spc)", shell_output("#{bin}/spc --version")
  end
end
