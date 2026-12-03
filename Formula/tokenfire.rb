class Tokenfire < Formula
  desc "AI coding token usage badge generator"
  homepage "https://github.com/keemtj/tokenfire"
  license any_of: ["MIT", "Apache-2.0"]

  on_arm do
    url "https://github.com/keemtj/tokenfire/releases/download/v1.2.0/tokenfire-1.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "b05c9d45799c4ae70ae361e799c62cdbf80520154c3d6e0ca8dce6dff270a856"
  end

  on_intel do
    url "https://github.com/keemtj/tokenfire/releases/download/v1.2.0/tokenfire-1.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "a0eedab225c2b06f7eb733001600601291c7fc3744035f6ee67d835fdf90c3c9"
  end

  depends_on :macos
  depends_on "gh"

  def install
    bin.install "tokenfire"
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
