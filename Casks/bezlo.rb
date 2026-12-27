cask "bezlo" do
  version "1.0,32"
  sha256 "d8ddbfbeecb5c1037864fd5c85c0cba137e14f0780c61d56465d3bb19d34418a"

  url "https://trybezlo.vercel.app/api/download?build=#{version.csv.second}"
  name "Bezlo"
  desc "Notch and menu bar utility for media controls, files and quick actions"
  homepage "https://trybezlo.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Bezlo.app"

  caveats <<~EOS
    This build is ad hoc signed and hasn't been notarized by Apple.
    If macOS blocks the first launch, see https://trybezlo.vercel.app/help#section-1
  EOS
end
