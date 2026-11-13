# The release archives carry no version in their names, so Homebrew reads the
# version from the tag in the download path. Declaring it as well is redundant
# and `brew audit --strict` rejects it.
class AwCli < Formula
  desc "Provision and report on reproducible multi-repository agentic workspaces"
  homepage "https://github.com/aw-tools/agentic-workspace"
  license any_of: ["MIT", "Apache-2.0"]

  # `aw bootstrap` hands the cloning of members to garden.
  depends_on "garden"

  on_macos do
    on_arm do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.7.1/aw-aarch64-apple-darwin.tar.gz"
      sha256 "ce7b01cef80e0e15cd22a5b4f3d5e40f21900f963c84957ed2211346ea5dd84c"
    end

    on_intel do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.7.1/aw-x86_64-apple-darwin.tar.gz"
      sha256 "3cfc052386c25d7450a3f840c51b7cb4cce001067abc87879e20820acfb80dff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.7.1/aw-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c9bf55c167a7c0fa95f99cde5511aa7c07ba61a6ec06c474cd19b756f7a65b2f"
    end

    on_intel do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.7.1/aw-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "02f727ce280a62f6db7c82aa51fc12d79764d0ac92356ec2830041232240f88b"
    end
  end

  def install
    bin.install "aw"
  end

  test do
    assert_match "aw #{version}", shell_output("#{bin}/aw --version")
    assert_match "Create a new workspace", shell_output("#{bin}/aw help init")
  end
end
