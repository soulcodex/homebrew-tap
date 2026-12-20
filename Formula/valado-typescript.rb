class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado-typescript_0.3.0_darwin_arm64.tar.gz"
      sha256 "2afb7d207d6e638ccd69f00fcbe4b1475b7a2533b3aebfd1366a03d4e8cbd5a2"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado-typescript_0.3.0_darwin_amd64.tar.gz"
      sha256 "9be946773df423302a05182d02b74d69fda3ce720819ef719a58f830d2872beb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado-typescript_0.3.0_linux_arm64.tar.gz"
      sha256 "a9c1c496b15d12c22ff74cb239152cfa7ee22667e1e37bf7009d6fad257fcb15"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.3.0/valado-typescript_0.3.0_linux_amd64.tar.gz"
      sha256 "937f6d20668586deacdd89fb66d5863e6782bca6c7c31ce908ce0f6d3fd1366a"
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
