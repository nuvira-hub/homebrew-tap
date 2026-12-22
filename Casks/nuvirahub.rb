cask "nuvirahub" do
  version "0.99.19"
  sha256 "89349927df20c78748ade143a4cea04bc5380112f279a861796b8ae51667925f"

  url "https://github.com/nuvira-hub/nuvira/releases/download/v#{version}/nuvira-macos.dmg"
  name "NuviraHub"
  desc "Remote desktop and remote support, with your own server"
  homepage "https://nuvirahub.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "NuviraHub.app"

  uninstall launchctl: "io.github.nuvira-hub.nuvira.agent",
            quit:      "io.github.nuvira-hub.nuvira"

  zap trash: [
    "~/Library/Application Support/nuvira",
    "~/Library/Caches/com.nuvirahub.paste",
    "~/Library/Logs/NuviraHub",
  ]

  caveats <<~EOS
    If you turned on unattended access, turn it off in NuviraHub (Remove)
    before uninstalling: it also removes the parts for the sign-in screen.
  EOS
end
