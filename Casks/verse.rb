cask "verse" do
  version "0.2.0"
  sha256 "88ace985f616996d453904785ab02b105e8beeea34674f609c7508a688c34173"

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
