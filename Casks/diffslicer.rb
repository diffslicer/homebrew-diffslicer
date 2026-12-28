# Maintainer: s3rius
# Homebrew cask template repackaging the published macOS release zips,
# which the release workflow on GitHub Actions builds next to the Linux
# artifacts. The tap lives in diffslicer/homebrew-diffslicer, whose
# Casks/diffslicer.rb is this file with the quoted {version}, {arm_sha}, and
# {intel_sha} tokens substituted — release.yml's brew-sync job does that
# from each release and pushes the result. Edit here, never in the tap.
# The #{...} in the url below are Ruby interpolations brew evaluates at
# runtime; only the quoted {tokens} are build-time placeholders.

cask "diffslicer" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "b31caffc8c7fd6944a9517d6180412159c6481832a45dc3054cc56c4cc487410",
         intel: "26c1476adf466a147d56cc70ea7ff3d43a220b5ddd9ebfb0365e368687326125"

  url "https://github.com/diffslicer/diffslicer/releases/download/#{version}/diffslicer-desktop-#{version}-#{arch}-apple-darwin.zip",
      verified: "github.com/diffslicer/diffslicer/"
  name "diffslicer"
  desc "Desktop front-end for diffslicer — review and refine AI-assisted code changes in git repositories"
  homepage "https://github.com/diffslicer/diffslicer"

  livecheck do
    url "https://api.github.com/repos/diffslicer/diffslicer/releases/latest"
    strategy :json do |json|
      json["tag_name"]
    end
  end

  app "diffslicer-desktop.app"
end
