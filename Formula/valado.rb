class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado_0.2.2_darwin_arm64.tar.gz"
      sha256 "0574931845f9c895f4485f95789bebde290e6c3c0e19172734a8b4967a76726d"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado_0.2.2_darwin_amd64.tar.gz"
      sha256 "99015dea27d2641d0af6f144cbc8d737794ace34e3998519036ddbec06f2cc25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado_0.2.2_linux_arm64.tar.gz"
      sha256 "d008368a16f331453c8fb07a72d03f64c75b667db91d81d128e231f6bdfbd49a"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado_0.2.2_linux_amd64.tar.gz"
      sha256 "f9614e27d670dfe814dad1d1395c4bf4aad9f4d0e11a4a73b36e181342e0108f"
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
