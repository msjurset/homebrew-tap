class When < Formula
  desc "Zero-dependency local timeline, timestamp, schedule, and expiration inspector"
  homepage "https://github.com/msjurset/when"
  url "https://github.com/msjurset/when/archive/refs/tags/v0.5.1.tar.gz"
  sha256 "6869fbfefbd8cfe19fa6814ab1efc5c159d85f30fcbd2ae82b5e593cd14365b7"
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
