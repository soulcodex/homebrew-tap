class Chameleon < Formula
  desc "Portable personal agent-harness manager"
  homepage "https://github.com/soulcodex/chameleon"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.2/chameleon_0.1.2_darwin_arm64.tar.gz"
      sha256 "e9db564308f3b13187e266830d29b2ec31cad5fcfd9fcff7b4c1f8cada04a856"
    end

    on_intel do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.2/chameleon_0.1.2_darwin_amd64.tar.gz"
      sha256 "988536854b73d7c97f20573ce6d7585e9e6807cda96801ab6c4e634fa05f6c3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.2/chameleon_0.1.2_linux_arm64.tar.gz"
      sha256 "93f421c31fe83989b100d44d9e533b394518e4b3c40e780e9c2cf6f4dd1bd766"
    end

    on_intel do
      url "https://github.com/soulcodex/chameleon/releases/download/v0.1.2/chameleon_0.1.2_linux_amd64.tar.gz"
      sha256 "a91f83ca02d60531ad01ab712e418084fa609eb3ac28adb6d7a1b3c1104218c0"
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
