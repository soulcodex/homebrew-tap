class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado_0.3.2_darwin_arm64.tar.gz"
      sha256 "2918040045ec4cb6d476298df82088017251864cbac1ebd28aff3eb68a26cbf9"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado_0.3.2_darwin_amd64.tar.gz"
      sha256 "c9470f1f399e3f75460cab6019f3b0cd503f263750a370c961283de3fe150682"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado_0.3.2_linux_arm64.tar.gz"
      sha256 "ff6eb665355c82c7d758e70efe28a584331b00834bbda99e5f3e49f64d467af2"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado_0.3.2_linux_amd64.tar.gz"
      sha256 "2b23ff82f585da2b9a765f59edad1586434ed271496ee20d9339d6a5b8ffda5e"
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
