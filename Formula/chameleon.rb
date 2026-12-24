class Chameleon < Formula
  desc "Portable personal agent-harness manager"
  homepage "https://github.com/soulcodex/chameleon"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.1/chameleon_0.1.1_darwin_arm64.tar.gz"
      sha256 "dcf05280312e21add65603e336bae93fd7c7c26668cf11a776488b4bfa0c1688"
    end

    on_intel do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.1/chameleon_0.1.1_darwin_amd64.tar.gz"
      sha256 "6a152ed4768e4dcbbad86ac4a68993655eb5862fb5d28fca12375607414c5073"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.1/chameleon_0.1.1_linux_arm64.tar.gz"
      sha256 "7bef227779587ee6c3ffaebbb971accc42be2f0865ccf21cdd5827c47bc62a82"
    end

    on_intel do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.1/chameleon_0.1.1_linux_amd64.tar.gz"
      sha256 "b53b70d4ad1b17c0786dc24f99933438c08c4b65046785fa16a9245ff3efe089"
    end
  end

  def install
    bin.install "chameleon"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
    (pkgshare/"third_party").install "third_party/licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chameleon --version")
    repository = testpath/"repository"
    system bin/"chameleon", "init", repository
    assert_predicate repository/"chameleon.yaml", :file?
    system bin/"chameleon", "check", "--root", repository
  end
end
