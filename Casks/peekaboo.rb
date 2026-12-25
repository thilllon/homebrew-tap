cask "peekaboo" do
  # The build number comes first. To decide whether a plain `brew upgrade` replaces an app that
  # updated itself, Homebrew compares the app's version with the first part of this one. It ranks
  # two releases of one day by their commit hashes, and would take 20261126-6c7b06 (build 48) for
  # older than 20261126-85dff6 (build 42). Next to a build number the app always counts as up to
  # date, so `brew upgrade` leaves Peekaboo to its own updater.
  version "102,20261214-b16527"
  sha256 "2359311a0aef7c04b8dad6affa2cb656f0c6ebf48bcbda00d83fb27759db7000"

  url "https://github.com/thilllon/peekaboo/releases/download/v#{version.csv.second}/Peekaboo-#{version.csv.second}.dmg"
  name "Peekaboo"
  desc "Ultra-fast image viewer"
  homepage "https://thilllon.github.io/projects/peekaboo/"

  livecheck do
    url "https://github.com/thilllon/peekaboo/releases/latest/download/latest.json"
    strategy :json do |json|
      "#{json["build"]},#{json["version"]}"
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Peekaboo.app"
  binary "#{appdir}/Peekaboo.app/Contents/Resources/peekaboo"

  zap trash: [
    "~/.config/peekaboo",
    "~/Library/Caches/com.thilllon.Peekaboo",
    "~/Library/Preferences/com.thilllon.Peekaboo.plist",
    "~/Library/Saved Application State/com.thilllon.Peekaboo.savedState",
  ]
end
