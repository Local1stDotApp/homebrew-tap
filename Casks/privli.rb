cask "privli" do
  version "4.0.0"
  sha256 "56c240b103a049b1da04d4773b939e17f302669a2282b778bf026e313d359b65"

  url "https://github.com/Local1stDotApp/paste_share_open_source/releases/download/latest/Privli-#{version}-macos-universal.dmg",
      verified: "github.com/Local1stDotApp/paste_share_open_source/"
  name "Privli"
  desc "Privacy-focused nearby file and clipboard sharing"
  homepage "https://local1st.app/"

  auto_updates false
  # Must track the app's macOS deployment target (apps/apple/project.yml).
  depends_on macos: ">= :monterey"

  app "Privli.app"

  uninstall quit: "app.local1st.nearby"

  zap trash: [
    "~/Library/Containers/app.local1st.nearby",
    "~/Library/Containers/app.local1st.nearby.share",
    "~/Library/Group Containers/group.app.local1st.nearby.share",
  ]
end
