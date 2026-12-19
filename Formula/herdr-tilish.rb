# Auto-updated by .github/workflows/release.yml for v0.1.0
class HerdrTilish < Formula
  desc "i3 / tmux-tilish style automatic tiling and layout switching for Herdr"
  homepage "https://github.com/aleksandara/herdr-tilish"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aleksandara/herdr-tilish/releases/download/v0.1.0/herdr-tilish-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "01b8b7a042cbd800cfc122a542f45aa166fc5357dbca3715a0c3deefb7325fec"
    else
      url "https://github.com/aleksandara/herdr-tilish/releases/download/v0.1.0/herdr-tilish-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "28169071eefff910206fe2e13b2e3a295bc812d83bcba0598e816b7424895768"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aleksandara/herdr-tilish/releases/download/v0.1.0/herdr-tilish-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "feb1031a5bd18aef39cad6da5cc95567a482c7de56326b5e8899cd1fa7b6e0e6"
    else
      url "https://github.com/aleksandara/herdr-tilish/releases/download/v0.1.0/herdr-tilish-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa6b72ece3dea422b3533a6d95437b955d36037626e4ee8e1c1ed25f1f513801"
    end
  end

  def install
    bin.install "herdr-tilish"
    pkgshare.install "LICENSE", "README.md"

    manifest = File.read("herdr-plugin.toml")
    manifest = manifest.sub(/\n\[\[build\]\]\ncommand = \[.*\]\n/, "\n")
    manifest = manifest.gsub("./target/release/herdr-tilish", "#{opt_bin}/herdr-tilish")
    manifest = manifest.gsub("./herdr-tilish", "#{opt_bin}/herdr-tilish")
    (pkgshare/"herdr-plugin.toml").write(manifest)
  end

  def caveats
    <<~EOS
      Link the plugin into Herdr:
        herdr plugin link "#{opt_pkgshare}"

      If upgrading from a previous version, reload Herdr plugins/config as needed.
      See #{opt_pkgshare}/README.md for recommended keybindings.
    EOS
  end

  test do
    assert_path_exists pkgshare/"herdr-plugin.toml"
    assert_match version.to_s, File.read(pkgshare/"herdr-plugin.toml")
  end
end
