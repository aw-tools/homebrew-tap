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
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.8.0/aw-aarch64-apple-darwin.tar.gz"
      sha256 "4b132e1cbf6a6bfa1e2d2ead2929cdeb0bd22fb6e9565eb6dd2945d69aa9bc79"
    end

    on_intel do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.8.0/aw-x86_64-apple-darwin.tar.gz"
      sha256 "1fe107566458bf22bc75fbda417453878f6c7e33e10af43e6d042c13d3d56fa4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.8.0/aw-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9f76f0722e280071e45eebe1549ca8a5d5b688f09aaa91364fb4b70b0527653"
    end

    on_intel do
      url "https://github.com/aw-tools/aw-cli/releases/download/v0.8.0/aw-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5fdf3d0aca7bab819eacbff90093a66eb6f866f9d836b5145ea83b6394c13e9"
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
