cask "rediff" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "7c3f91d3fbc43e407d772a84b0e50fd5c8eaa530a340d622143d55227232e067",
         intel: "fb6389599723fc9ee1349ebf3819ba12156935a59cc643c3200e4bc90f31bc1a"

  url "https://github.com/s3rius/rediff/releases/download/#{version}/rediff-desktop-#{version}-#{arch}-apple-darwin.zip",
      verified: "github.com/s3rius/rediff/"
  name "rediff"
  desc "Desktop front-end for rediff — review and refine AI-assisted code changes in git repositories"
  homepage "https://github.com/s3rius/rediff"

  livecheck do
    strategy :github_latest
  end

  app "rediff-desktop.app"
end
