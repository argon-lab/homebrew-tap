class Argonctl < Formula
  desc "MongoDB sandboxes for AI agents: branch, review, merge and undo your data"
  homepage "https://github.com/argon-lab/argon"
  url "https://github.com/argon-lab/argon/archive/refs/tags/v2.13.1.tar.gz"
  sha256 "e723223a37c85ab3ae330506045d8fd9e6ba51e7fa03224b355a97d6baf76783"
  license "MIT"
  head "https://github.com/argon-lab/argon.git", branch: "master"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    cd "cli" do
      ldflags = "-s -w -X github.com/argon-lab/argon/v2/pkg/version.Build=#{version}"
      system "go", "build", *std_go_args(ldflags:, output: bin/"argon")
    end
    bin.install_symlink "argon" => "argonctl"
  end

  test do
    assert_match "argon version #{version}", shell_output("#{bin}/argon --version")
    assert_match "argon version #{version}", shell_output("#{bin}/argonctl --version")
  end
end
