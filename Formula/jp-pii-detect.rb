# この formula は jp-pii-detector のリリースワークフロー
# （.github/workflows/release.yml の homebrew ジョブ）が
# scripts/jp-pii-detect.rb.tmpl からリリースごとに自動生成し
# baneido/homebrew-tap へ push する。手動で編集しないこと。
#
# Go 不要の方針に合わせ、ソースからビルドせず Release のビルド済みバイナリを
# ダウンロードして展開する formula にしている。
# version は URL（releases/download/<tag>/）から Homebrew が自動で読み取るため書かない
# （書くと brew audit が「redundant version」と指摘する）。
class JpPiiDetect < Formula
  desc "Static PII detector for Japan (My Number, phone, address, etc.)"
  homepage "https://github.com/baneido/jp-pii-detector"

  on_macos do
    on_arm do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.1/jp-pii-detect_darwin_arm64.tar.gz"
      sha256 "f6889f7442732c885c4a5a2e602e98446040ab2b93ba6e436a07695993b83b30"
    end
    on_intel do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.1/jp-pii-detect_darwin_amd64.tar.gz"
      sha256 "4051595c5e1240b0101cbe7858b4da31915ba9509ac4f016fb064bf2d7320468"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.1/jp-pii-detect_linux_arm64.tar.gz"
      sha256 "14741dcc59ebff5f2622410718ce5ddd85be9dfe0d9c871642957fb1b0aeae03"
    end
    on_intel do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.1/jp-pii-detect_linux_amd64.tar.gz"
      sha256 "8086978f3e8ad083d8d912b5f0e1f62aa470bf607274d11ec6dd34a6b58a88c1"
    end
  end

  def install
    bin.install "jp-pii-detect"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jp-pii-detect version")
  end
end
