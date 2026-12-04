cask "docent" do
  version "0.7.0"
  sha256 "b127c7385bbc0a906e878e180c3345f3e2c501be549b0b1fe31c122f0da8a896"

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
