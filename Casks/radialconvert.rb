cask "radialconvert" do
  version "0.2.0"
  sha256 "76549d3da043a95810dc206fb66e2cab21b20a8388c96539870dc5d3eb0aa33e"

  url "https://github.com/ReVax-2007/RadialConvert/releases/download/v#{version}/RadialConvert-#{version}.dmg"
  name "RadialConvert"
  desc "Radial wheel of local file conversions, PDF tools, OCR and archives"
  homepage "https://github.com/ReVax-2007/RadialConvert"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "RadialConvert.app"

  uninstall quit:       "com.radialconvert.app",
            login_item: "RadialConvert"

  zap trash: "~/Library/Preferences/com.radialconvert.app.plist"
end
