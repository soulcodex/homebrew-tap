class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado_0.3.1_darwin_arm64.tar.gz"
      sha256 "0b4a130ed068ecfc3bb32b6fabe5887f405b2f50f6284510f6c8c354faca4265"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado_0.3.1_darwin_amd64.tar.gz"
      sha256 "53124837923180a950fb4d958455262cc39b7ac3662131a75f3b30885a4e5310"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado_0.3.1_linux_arm64.tar.gz"
      sha256 "f1c003ed413c4675910adac8592332210395983909c5bba0ce3ae62eefbab156"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado_0.3.1_linux_amd64.tar.gz"
      sha256 "491236e224e45159c9555aa1c6d735bc50ef357cd159f3abfc7c7330e51cd89b"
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
