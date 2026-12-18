class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado-typescript_0.2.3_darwin_arm64.tar.gz"
      sha256 "6ddb65455e4e6bbb24d7aedc8457afcf2fe21d49a0f5d96cf950dc0fd627e478"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado-typescript_0.2.3_darwin_amd64.tar.gz"
      sha256 "af615248c623d5dda72e5566c3404c2c7807ba836d9ea3bfdb0bdaf43c1a87cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado-typescript_0.2.3_linux_arm64.tar.gz"
      sha256 "e401bbeed0e7b59f164019fca005803245d2deba0a4b79dde0993bed806a11f6"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.3/valado-typescript_0.2.3_linux_amd64.tar.gz"
      sha256 "d73e5cc837f104cfc28d76389cb74d2d3c9edda16b893a6e00a6f29fbfbe897b"
    end
  end

  def install
    libexec.install Dir["*"]
  end

  test do
    valado = dep("valado").opt_bin/"valado"
    repository = testpath/"repository"
    repository.mkpath
    system valado, "init", repository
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
