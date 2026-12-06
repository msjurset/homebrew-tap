class Swho < Formula
  desc "Zero-dependency local identity, ownership, and process-tree attribution CLI"
  homepage "https://github.com/msjurset/swho"
  url "https://github.com/msjurset/swho/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ff0bbd6225f77f31e1bb77cded087a6ea5093fbb11054c912f1a805bd65b6364"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "swho.1"
    zsh_completion.install "completions/_swho"
    bash_completion.install "completions/swho.bash" => "swho"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/swho -version")
  end
end
