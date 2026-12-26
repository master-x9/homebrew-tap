cask "bezlo" do
  version "1.0,31"
  sha256 "6fc40d361ec0775f79a817d2ff1d513a298594ac11ede0e10f8a4e1dc04ee763"

  url "https://trybezlo.vercel.app/api/download?build=#{version.csv.second}"
  name "Bezlo"
  desc "Notch and menu bar utility for media controls, files and quick actions"
  homepage "https://trybezlo.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Bezlo.app"

  caveats <<~EOS
    This build is ad hoc signed and hasn't been notarized by Apple.
    If macOS blocks the first launch, see https://trybezlo.vercel.app/help#section-1
  EOS
end
