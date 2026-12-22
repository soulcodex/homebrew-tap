class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado-typescript_0.3.1_darwin_arm64.tar.gz"
      sha256 "55a6d4152b39bc698fc83693a9b9c4b9f2a4d16f8681da989485f78ceeb06334"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado-typescript_0.3.1_darwin_amd64.tar.gz"
      sha256 "18e4aa0c70d5c63b0757f1940842304448ed20d0eb5b0d1e6f9d4e4eadd30caf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado-typescript_0.3.1_linux_arm64.tar.gz"
      sha256 "7080cee2085d725a6aa74b08f86427bf1e30a3479105446815d845cbb8693d99"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.1/valado-typescript_0.3.1_linux_amd64.tar.gz"
      sha256 "26c2cfddff9d655e707cb58be4f475e6672ac87f8ea3404fb74522ac91418411"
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
