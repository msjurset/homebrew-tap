class When < Formula
  desc "Zero-dependency local timeline, timestamp, schedule, and expiration inspector"
  homepage "https://github.com/msjurset/when"
  url "https://github.com/msjurset/when/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "aa3ed679039856662b5f6941d14fa2018a9b1fc8491b9337c8ee2885ef11b2dc"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "when.1"
    zsh_completion.install "completions/_when"
    bash_completion.install "completions/when.bash" => "when"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/when -version")
  end
end
