class Tokenfire < Formula
  desc "AI coding token usage badge generator"
  homepage "https://github.com/keemtj/tokenfire"
  url "https://github.com/keemtj/tokenfire/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "37814536ff96bafbc7f8df03620277239ad8508d51cb6629fc76b490635715fe"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/keemtj/tokenfire/releases/download/v1.3.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3ad3f06478c935f95ac67925b3df026c0458ac5453d4d4164f6e93c9adfc17c4"
    sha256 cellar: :any_skip_relocation, big_sur:       "741ee53c75088d09046ba56065989f9d561248cd1e5acccfec4e142fa7a288fb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "67ad1f5aa88db44031a9c374119eb6d2643d4f2f73cc6b7800746954ac2e2de9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2eed5d7c014bf040c53e6b3d1caebd7c4f86a76cc3020445d01ad32a96de4940"
  end

  depends_on "rust" => :build
  depends_on "gh"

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
