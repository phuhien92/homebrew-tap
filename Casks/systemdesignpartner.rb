cask "systemdesignpartner" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "a4442c0ee87237f9dda5d1f271b21ed97089f9cc82b1524d397264e9680c00bd",
         intel: "a58e26497ee284fb550ce1792473dec44a594e221a9a42ca878158ddba34a27e"

  url "https://github.com/phuhien92/SystemDesignPartner/releases/download/v#{version}/SystemDesignPartner-#{arch}.dmg"
  name "SystemDesignPartner"
  desc "Practise system design interviews with an AI interviewer"
  homepage "https://phuhien92.github.io/SystemDesignPartner/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SystemDesignPartner.app"

  uninstall quit: "com.local.system-design-ai"

  zap trash: [
    "~/Library/Application Support/SystemDesignPartner",
    "~/Library/Preferences/com.local.system-design-ai.plist",
    "~/Library/Saved Application State/com.local.system-design-ai.savedState",
  ]

  caveats <<~EOS
    This app is not notarized. Open it, then use Open Anyway in System Settings
    under Privacy & Security after each install or upgrade.

    Uninstalling with --zap deletes saved interviews and app settings.
  EOS
end
