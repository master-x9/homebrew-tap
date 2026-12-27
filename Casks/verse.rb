cask "verse" do
  version "0.2.2"
  sha256 "d905623c27b3e5e684cfb2df40f692c060c8f59d9bad787e6a3d6b9de958ed8e"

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
