cask "verse" do
  version "0.2.3"
  sha256 "3d9a644faad91bca3d62ad5f1e51e8855793b71bd7c48154865216836b37b056"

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
