cask "intercom" do
  version "0.2.0"

  on_macos do
    on_arm do
      sha256 "95f333fef89861bcf8b27387008caca4436d6f79ae6a4b4ca70151b800af10a7"
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "95364fdf94ecc0df6fe7a049d92bc1a9d9e7691c15b097ea47f373a0d50df476"
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "86bacf74f8cc15c662ec16840336e21fa05e3d4ba8ebf1e472b9a7a042486fac"
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "5cb69b4a196513878c2b039b080df8b88ab83e56fb101faed706ceaf44b741fc"
      url "https://github.com/nolanmak/IntercomMCP/releases/download/v#{version}/intercom_#{version}_linux_amd64.tar.gz"
    end
  end

  name "intercom"
  desc "Let Claude Code, Codex, Gemini CLI and OpenCode sessions message each other"
  homepage "https://github.com/nolanmak/IntercomMCP"

  binary "intercom"

  caveats <<~EOS
    If macOS blocks the binary, reinstall with `brew install --cask --no-quarantine intercom`.
    Run `intercom setup` to install the background service, agent hooks and MCP server.
  EOS
end
