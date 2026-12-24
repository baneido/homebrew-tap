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
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.2/jp-pii-detect_darwin_arm64.tar.gz"
      sha256 "3825ae4670d034e64ee7764caadbc8bc1db7b2037dde4706fcd20c2c1cfe1246"
    end
    on_intel do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.2/jp-pii-detect_darwin_amd64.tar.gz"
      sha256 "d762383bca1541270d4dde968459f1162ac760130b6b8a24a8824e1f1d826f6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.2/jp-pii-detect_linux_arm64.tar.gz"
      sha256 "a69ff44075d6c217a8f55d4544908282566cf031eb24719c433d7df0aca36879"
    end
    on_intel do
      url "https://github.com/baneido/jp-pii-detector/releases/download/v0.10.2/jp-pii-detect_linux_amd64.tar.gz"
      sha256 "5b5ee5988b4c82d5972cf8072a512a347accae28278181694ef57e0540dde948"
    end
  end

  def install
    bin.install "jp-pii-detect"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jp-pii-detect version")
  end
end
