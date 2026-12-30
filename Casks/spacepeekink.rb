cask "spacepeekink" do
  version "1.0.1"
  sha256 "09db98c159faa72c1fb2571ace22d13853feffc2ccad1179d4c1669ad182a067"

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
