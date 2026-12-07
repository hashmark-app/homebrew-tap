cask "hashmark" do
  version "1.0.1"
  sha256 "cfc9b1c544d0eb5301864a5097f85e07b444ead79ab5b71a81c1ffa2dffbc1b9"

  url "https://github.com/hashmark-app/hashmark/releases/download/v#{version}/Hashmark.dmg",
      verified: "github.com/hashmark-app/hashmark/"
  name "Hashmark"
  desc "Markdown editor and reader with a command-line tool"
  homepage "https://hashmarkmd.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Hashmark.app"
  # The full command (with --wait, piped input and its MCP server), inside the app.
  binary "#{appdir}/Hashmark.app/Contents/Helpers/hashmark"

  # An App Store copy keeps its documents' settings in ~/Library/Containers/com.toddw.Hashmark,
  # which is left alone. The extensions' folders below hold only their caches.
  zap trash: [
    "~/Library/Application Scripts/com.toddw.Hashmark.QuickLook",
    "~/Library/Application Scripts/com.toddw.Hashmark.Thumbnail",
    "~/Library/Caches/com.toddw.Hashmark",
    "~/Library/Containers/com.toddw.Hashmark.QuickLook",
    "~/Library/Containers/com.toddw.Hashmark.Thumbnail",
    "~/Library/HTTPStorages/com.toddw.Hashmark",
    "~/Library/Preferences/com.toddw.Hashmark.plist",
    "~/Library/Saved Application State/com.toddw.Hashmark.savedState",
    "~/Library/WebKit/com.toddw.Hashmark",
  ]
end
