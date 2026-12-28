cask "verse" do
  version "0.2.5"
  sha256 "9487c96f4431e2ea2f1ffa136f084a0e9c844a8cd636f3554da4d21daf41cfdf"

  url "https://github.com/master-x9/getverse/releases/download/v#{version}/Verse.dmg"
  name "Verse"
  desc "Animated desktop and Lock Screen lyrics for Spotify, Apple Music and local audio"
  homepage "https://getverseapp.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Verse.app"

  caveats <<~EOS
    This build is ad hoc signed and hasn't been notarized by Apple.
    macOS may block the first launch. See https://getverseapp.vercel.app/#faq
  EOS
end
