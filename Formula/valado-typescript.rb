class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado-typescript_0.3.2_darwin_arm64.tar.gz"
      sha256 "76603cc38e2202b6994c155c5ecf2f482dbd16ba51e03f73f010b4fe4ec8ce27"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado-typescript_0.3.2_darwin_amd64.tar.gz"
      sha256 "999d4f9c5fd6547b7b5811326880f0076ba3388ad8a66a369809ef7db5e85fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado-typescript_0.3.2_linux_arm64.tar.gz"
      sha256 "65701be1ea58846cb17c81641fc1388527d53e237629b0960ec06c56180cf09b"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.2/valado-typescript_0.3.2_linux_amd64.tar.gz"
      sha256 "77a459f1cea410121424d778048f65a8f4f4fbb073547b705ca8da2b0d92e4ea"
    end
  end

  def install
    libexec.install Dir["*"]
  end

  test do
    valado = dep("valado").opt_bin/"valado"
    repository = testpath/"repository"
    repository.mkpath
    (repository/"package.json").write "{\"type\":\"module\"}\n"
    (repository/"tsconfig.json").write <<~JSON
      {"compilerOptions":{"module":"node16","moduleResolution":"node16"},"include":["src/**/*.ts"]}
    JSON
    (repository/"valado.yaml").write <<~YAML
      apiVersion: valado.soulcodex.link/v1alpha1
      components:
        source:
          paths: ["src/**"]
      rules:
        - id: source-deps
          from: source
          allow:
            components: [source]
            kinds: [project]
      limits: {max_findings: 10}
    YAML
    (repository/"src").mkpath
    (repository/"src/main.ts").write <<~TYPESCRIPT
      import { dep } from "./dep.js";
      export const value = dep;
    TYPESCRIPT
    (repository/"src/dep.ts").write "export const dep = 1;\n"
    output = shell_output("#{valado} check #{repository} --adapter typescript --format json")
    assert_match '"result":"pass"', output
    assert_match '"units":2', output
  end
end
