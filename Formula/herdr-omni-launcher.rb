# Auto-updated by .github/workflows/release.yml for v0.1.0
class HerdrOmniLauncher < Formula
  desc "Extensible omni-launcher plugin for Herdr TUI"
  homepage "https://github.com/aleksandara/herdr-omni-launcher"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aleksandara/herdr-omni-launcher/releases/download/v0.1.0/herdr-omni-launcher-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6e0bfcdea25bc31843f7a4ba3c30bc3e620e6a073028e254b077e323bfdce571"
    else
      url "https://github.com/aleksandara/herdr-omni-launcher/releases/download/v0.1.0/herdr-omni-launcher-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9ed5dd5a219bbfee07baa0d6e78d8378b99eec25eaa1533180a4a459dd95e70a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aleksandara/herdr-omni-launcher/releases/download/v0.1.0/herdr-omni-launcher-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4472df11f50c6e930e53e84dcefb473e133a5303b3b8f732e9c97e607f4be096"
    else
      url "https://github.com/aleksandara/herdr-omni-launcher/releases/download/v0.1.0/herdr-omni-launcher-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2acafc83a435f8076bd00156b478404caa1728de79006b3df782955ebe5841ea"
    end
  end

  def install
    bin.install "herdr-omni-launcher"
    pkgshare.install "LICENSE", "README.md", "config.example.toml"

    manifest = File.read("herdr-plugin.toml")
    manifest = manifest.gsub("./target/release/herdr-omni-launcher", "#{opt_bin}/herdr-omni-launcher")
    manifest = manifest.gsub("./herdr-omni-launcher", "#{opt_bin}/herdr-omni-launcher")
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
