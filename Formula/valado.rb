class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado_0.3.0_darwin_arm64.tar.gz"
      sha256 "f6a87afddd15b9b8042e0ac9c8dbef98437fe951251bc0f4604d4e79f202f0a1"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado_0.3.0_darwin_amd64.tar.gz"
      sha256 "a2b49f14bfa22dc339ef77322b176ad515cd4476a39408fe9240a2132fbd6af6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado_0.3.0_linux_arm64.tar.gz"
      sha256 "e45dffb511d760657ee5d74d57e43c3cb690a5a16de19466943da058523f8588"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado_0.3.0_linux_amd64.tar.gz"
      sha256 "58d946cf74a3ae8145991adb4304db02e689049f794b22dd7d3fa8bfc11c7dc0"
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
