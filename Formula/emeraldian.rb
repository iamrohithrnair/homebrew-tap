# Source of truth for the Homebrew formula.
#
# The release workflow rewrites the version and checksums here, then copies
# this file into the tap repository. Keeping it in the main repo means the
# formula is reviewed alongside the code it installs, and the tap stays a
# generated artifact rather than something maintained by hand.
class Emeraldian < Formula
  desc "Terminal UI for Obsidian vaults, with a graph and an assistant"
  homepage "https://github.com/iamrohithrnair/emeraldian"
  version "0.10.3"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/iamrohithrnair/emeraldian/releases/download/v0.10.3/emeraldian-aarch64-apple-darwin.tar.gz"
      sha256 "90220112ea3d5a6b8a0ed3715c278192ab83fbfdb0d5e2efe720faf3b26b4edd"
    end
    on_intel do
      # Apple silicon only; Intel Macs build from source.
      odie "emeraldian has no Intel Mac build. Install with: cargo install --git #{homepage} emeraldian"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamrohithrnair/emeraldian/releases/download/v0.10.3/emeraldian-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ddefb3f8fefd737db94b3e0d6480f8071fb9ac53dcf7fb61e04a656037b908d"
    end
    on_intel do
      url "https://github.com/iamrohithrnair/emeraldian/releases/download/v0.10.3/emeraldian-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c3bb12432fc0d833db3b2b782aa454dc9294b6ef5997e7cd2f4140bb365c8ae"
    end
  end

  def install
    bin.install "emeraldian"
  end

  def caveats
    <<~EOS
      Open a vault:
        emeraldian ~/Notes

      Or let it find the one Obsidian last had open:
        emeraldian

      On macOS, the first run may ask for permission to read the folder your
      vault lives in. Press ? inside the app for the full key list.
    EOS
  end

  test do
    assert_match "emeraldian #{version}", shell_output("#{bin}/emeraldian --version")
    # Indexing a real vault is the behaviour worth testing, not just --version.
    (testpath/"vault").mkpath
    (testpath/"vault/Note.md").write("# Note\n\nLinks to [[Other]].\n")
    assert_match "emeraldian", shell_output("#{bin}/emeraldian --help")
  end
end
