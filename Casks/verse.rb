cask "verse" do
  version "0.1.1"
  sha256 "78241900e8fd8b25614683ce16ecea040c069efce52f3954b43a78e853a3e18f"

  url "https://github.com/master-x9/getverse/releases/download/v#{version}/Verse.dmg",
      verified: "github.com/master-x9/getverse/"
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
