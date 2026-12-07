class Gostash < Formula
  desc "Store, organize, and retrieve links, files, snippets, images, and emails"
  homepage "https://github.com/msjurset/gostash"
  url "https://github.com/msjurset/gostash/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "e06bb0e672081b9ad464b2f41342d299e9170165977e7dc3d5ebf0383decfd1d"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "generate", "./internal/manpage/"
    system "go", "build", *std_go_args(ldflags:), "-trimpath", "-o", bin/"stash", "./cmd/stash"
    man1.install "stash.1"
    zsh_completion.install "completions/stash.zsh" => "_stash"
    bash_completion.install "completions/stash.bash" => "stash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stash --version")
  end
end
