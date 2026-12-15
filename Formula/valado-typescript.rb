class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado-typescript_0.2.1_darwin_arm64.tar.gz"
      sha256 "580ec38eb00831f53e2285217a12879d985ef5f85091c70f5aac1b99caf96798"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado-typescript_0.2.1_darwin_amd64.tar.gz"
      sha256 "4b7a4516230d4ffab8e077c99f4d558ce3c2e855432806d0e00c936fd189fbd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado-typescript_0.2.1_linux_arm64.tar.gz"
      sha256 "d5de63ef94d099358029ccdaa8b1c0d389d09fc472924432af49bd9f081cc032"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.1/valado-typescript_0.2.1_linux_amd64.tar.gz"
      sha256 "1369085e2da0b17eb81134816d43d82594290b0194c1a108f36b018c555d7415"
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
