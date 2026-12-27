cask "verse" do
  version "0.2.1"
  sha256 "d02c0476218a41c9d8ade0df434909355aae96683b5df2b4ab243644ef4e1c46"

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
