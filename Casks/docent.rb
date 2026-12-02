cask "docent" do
  version "0.5.0"
  sha256 "04b4371e62ee274c39d22211e80dfd84fce75e1a884fef0707c85555f69100a3"

  url "https://github.com/primandproper/docent/releases/download/v#{version}/Docent-v#{version}.zip"
  name "Docent"
  desc "Guided tours of code that span several repos"
  homepage "https://github.com/primandproper/docent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Docent.app"
  # One binary, two faces: the app's own executable is the CLI.
  binary "#{appdir}/Docent.app/Contents/MacOS/docent"

  zap trash: [
    "~/.config/docent",
    "~/Library/Logs/docent",
  ]
end
