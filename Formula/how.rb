class How < Formula
  desc "Local-context command assistant and explainer using only installed tools"
  homepage "https://github.com/msjurset/how"
  url "https://github.com/msjurset/how/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "8c7934d77a60fcfc91dca150411e15034125f60ffcffeb4f9024ae1fd9700364"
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
