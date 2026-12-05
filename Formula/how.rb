class How < Formula
  desc "Local-context command assistant and explainer using only installed tools"
  homepage "https://github.com/msjurset/how"
  url "https://github.com/msjurset/how/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "9803762c9aa608d2ce18b6e8191334a282c1e8e8549718bc21ac650b948bd3f4"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "how.1"
    zsh_completion.install "completions/_how"
    bash_completion.install "completions/how.bash" => "how"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/how -version")
  end
end
