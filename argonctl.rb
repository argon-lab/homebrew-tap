class Argonctl < Formula
  desc "MongoDB sandboxes for AI agents: branch, review, merge and undo your data"
  homepage "https://github.com/argon-lab/argon"
  url "https://github.com/argon-lab/argon/archive/refs/tags/v2.14.0.tar.gz"
  sha256 "b4ec290be120c817b76f94bbbda40dac0d37a74801a454421f551f890a6f4b8f"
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
    generate_completions_from_executable(bin/"argon", "completion")
  end

  test do
    assert_match "argon version #{version}", shell_output("#{bin}/argon --version")
    assert_match "argon version #{version}", shell_output("#{bin}/argonctl --version")
    assert_path_exists bash_completion/"argon"
  end
end
