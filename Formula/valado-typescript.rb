class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado-typescript_0.3.3_darwin_arm64.tar.gz"
      sha256 "515260207157e424abdc312e505f0242541d3d8ac427e7affb48bde93ed19711"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado-typescript_0.3.3_darwin_amd64.tar.gz"
      sha256 "aac088d6b6b33d94e0bcffc9a71af81767a72d37c1c658a2ceb2c4e82a644b42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado-typescript_0.3.3_linux_arm64.tar.gz"
      sha256 "9fad603a15c19e9429c00897b9880c3033246fffeea31366c044880540ef97ae"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.3/valado-typescript_0.3.3_linux_amd64.tar.gz"
      sha256 "cb96215ef67908955af603800fb41e45cca91f57181acd7c71bf5a987e9de154"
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
