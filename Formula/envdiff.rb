class Envdiff < Formula
  desc "Zero-dependency shell environment, PATH, and developer runtime snapshot differ"
  homepage "https://github.com/msjurset/envdiff"
  url "https://github.com/msjurset/envdiff/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "81b46f74cd6cf169d69896937b498166c47cd4918326a80e6865404eeb6b6e1c"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags:), "."
    man1.install "envdiff.1"
    zsh_completion.install "completions/_envdiff"
    bash_completion.install "completions/envdiff.bash" => "envdiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envdiff -version")
  end
end
