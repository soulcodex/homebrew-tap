class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado_0.2.1_darwin_arm64.tar.gz"
      sha256 "8df12ffa35c5c5d66f0d5f011af40cc457210335ee937c985715e16958447918"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado_0.2.1_darwin_amd64.tar.gz"
      sha256 "4f0ad46f3cb8ecbe19405eda410f2b1a5e5a44d96f7bcb07c997f19eafc394d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado_0.2.1_linux_arm64.tar.gz"
      sha256 "f7f92f890e9c72a21a7aaf5db78e738064d82a3fce7d57857b4fd96c283caf18"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado_0.2.1_linux_amd64.tar.gz"
      sha256 "78c6ed6aaece9382a41bb9c2c20044c5e59ccfc4e1b5bdb731d255b773851d51"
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
