class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado_0.2.3_darwin_arm64.tar.gz"
      sha256 "5eecac2feaeaeb48dfdfcf7e110cce40eb845535ee1ce6caf447dfb5559e164d"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado_0.2.3_darwin_amd64.tar.gz"
      sha256 "648ca2e01abf9864382a2ad35bda0bcd6b62b0203d5d8cc15699d76f8293a3f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado_0.2.3_linux_arm64.tar.gz"
      sha256 "8b974946643f6bd97a7b833edcf5c8d1fb86e95753bb04a475ff4c9f40356768"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado_0.2.3_linux_amd64.tar.gz"
      sha256 "e012226d6985dffe7ad4536e925f97d53ddc44390773bbaf06b2b6341bd0c029"
    end
  end

  def install
    bin.install "valado"
    doc.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md"
    (pkgshare/"third_party").install "third_party/licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/valado --version")
    repository = testpath/"repository"
    repository.mkpath
    system bin/"valado", "init", repository
    assert_predicate repository/"valado.yaml", :file?
    assert_match "config check: pass",
                 shell_output("#{bin}/valado config check #{repository}")
  end
end
