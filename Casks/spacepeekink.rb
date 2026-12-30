cask "spacepeekink" do
  version "1.0.2"
  sha256 "ea3ac6d9ebb90b3c956d24700af94eaad0256927948da4bc47787ed76500a222"

  url "https://github.com/Vovvka/spacepeekink/releases/download/v#{version}/SpacePeekInk.pkg"
  name "SpacePeekInk"
  desc "Previews config, archive, installer and program files"
  homepage "https://github.com/Vovvka/spacepeekink"

  depends_on macos: :sonoma

  pkg "SpacePeekInk.pkg"

  uninstall quit:    "ink.spacepeek.SpacePeek",
            pkgutil: "ink.spacepeek.pkg"

  zap trash: [
    "~/Library/Application Scripts/ink.spacepeek.SpacePeek*",
    "~/Library/Containers/ink.spacepeek.SpacePeek*",
  ]
end
