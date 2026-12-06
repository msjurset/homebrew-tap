class When < Formula
  desc "Zero-dependency local timeline, timestamp, schedule, and expiration inspector"
  homepage "https://github.com/msjurset/when"
  url "https://github.com/msjurset/when/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "98cb3a78bcd23f3752948e904ccc9cd275d5b34a688df42200a90430bcadff21"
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
