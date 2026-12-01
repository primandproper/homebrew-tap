cask "docent" do
  version "0.4.0"
  sha256 "63b1c0a1cac7725a66848adf4a72b9ba4501d7f88d5da39a8628dcc9856ec260"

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
