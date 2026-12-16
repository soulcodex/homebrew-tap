class ValadoTypescript < Formula
  desc "Private TypeScript facts collector for the Valado core CLI"
  homepage "https://valado.soulcodex.link"
  license "Apache-2.0"

  depends_on "soulcodex/tap/valado"

  on_macos do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado-typescript_0.2.2_darwin_arm64.tar.gz"
      sha256 "f33c65ce7c2adfe8ea159a59c8edf640eb14f943223361d6f26c4a59c2ade5a0"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado-typescript_0.2.2_darwin_amd64.tar.gz"
      sha256 "8e4c8e7378a7f8fa05494e4f74b4ebc6bb8946162a9b22aff0f0050a7fde441a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado-typescript_0.2.2_linux_arm64.tar.gz"
      sha256 "ee6624bff1ab1bd9a4ef5d1a2c0d99bf4a225313ad31914c552480ac8ca87caf"
    end

    on_intel do
      url "https://github.com/soulcodex/valado/releases/download/v0.2.2/valado-typescript_0.2.2_linux_amd64.tar.gz"
      sha256 "bdc0eadd709d5fac1414801bcdc50c2d308f25239577eab7f2d8857abc5fb75f"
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
