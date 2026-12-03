class Tokenfire < Formula
  desc "AI coding token usage badge generator"
  homepage "https://github.com/keemtj/tokenfire"
  url "https://github.com/keemtj/tokenfire/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "d8821651a234408449a3a4fc26d8ef17d6f15c768a41004853c8b541d37a1766"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/keemtj/tokenfire/releases/download/v1.2.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "e3a3ce4496333915752b0963b25b94f89a6d001c7313d121a331f298e9761ad6"
    sha256 cellar: :any_skip_relocation, big_sur:       "1b75aca6377e166861544ae571f5ae0111bac42f512566946f307743304c906c"
  end

  depends_on "rust" => :build
  depends_on "gh"
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/tokenfire")
  end

  def caveats
    <<~EOS
      Run these commands to create your badges and enable scheduled sync.

        gh auth login --scopes gist
        tokenfire sync
        tokenfire schedule on
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenfire --version")
  end
end
