class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado_0.3.3_darwin_arm64.tar.gz"
      sha256 "bbc7d87eddb5bf103778472ce142b91b074db569c06842ed67e91fe82fafdd42"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado_0.3.3_darwin_amd64.tar.gz"
      sha256 "c57dbb8c74310be9ba4032a030df905b8e19ce0aae49e61c368292afa0e4c12e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado_0.3.3_linux_arm64.tar.gz"
      sha256 "3aaba629695a4b2d49e9cf8b47e92a40d3e4279e297f75208dcadf1b6ef3cffd"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado_0.3.3_linux_amd64.tar.gz"
      sha256 "291fc7dd26d8645e1d8059bd848fd46c5e8228ea1d3b8223cc6ec1e47396a756"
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
