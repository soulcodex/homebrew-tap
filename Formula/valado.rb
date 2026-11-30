class Valado < Formula
  desc "Advisory dependency-boundary CLI for declared architecture policies"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.1.0/valado_0.1.0_darwin_arm64.tar.gz"
      sha256 "ef48f06710d796718c615deeebcf255867e812c792ae604c57f4e281e448c914"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.1.0/valado_0.1.0_darwin_amd64.tar.gz"
      sha256 "1683af193b7ab4021b23f9902520f0036e7954651fab21b9f2dc91eed209e5bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.1.0/valado_0.1.0_linux_arm64.tar.gz"
      sha256 "16d1dff20825ca4fff09dd6f35dbd71a76165ff9fb15bbc52085f18fc94f7bee"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.1.0/valado_0.1.0_linux_amd64.tar.gz"
      sha256 "082ca59fa425a03c15bb80ff6aa6445b358a59298fd4110818683b56e82a4e54"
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
