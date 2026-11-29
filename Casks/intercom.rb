cask "intercom" do
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_darwin_arm64.tar.gz"
      sha256 "c19f0606f1781858c6ebfcc7f943ffb51e2671642910765078455c88401f2dcb"
    end
    on_intel do
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_darwin_amd64.tar.gz"
      sha256 "e6dab3a92c7381758f4ac7d4c8b5d8a395dd0b470c5898baabad89e6b06f0f93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_linux_arm64.tar.gz"
      sha256 "39af0a50a677172b3bd2e2712f1eaa142f3b006177c82a79ad464d38c3be83d5"
    end
    on_intel do
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_linux_amd64.tar.gz"
      sha256 "c7b2311d5a5d0ac28b87bd3bcd96c48d3b311db5c9c172a7977339d71f3afb2a"
    end
  end

  name "intercom"
  desc "Let Claude Code and Codex sessions message each other and wait for the answer"
  homepage "https://github.com/nolanmak/IntercomMCP"

  binary "intercom"

  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/intercom"]
    end
  end

  caveats <<~EOS
    Run `intercom setup` to install the background service, agent hooks and MCP server.
  EOS
end
