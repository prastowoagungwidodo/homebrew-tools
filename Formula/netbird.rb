class Netbird < Formula
  desc "Connect your devices into a secure WireGuard®-based overlay network with SSO, MFA and granular access controls."
  homepage "https://netbird.io"
  version "0.64.5"
  license "BSD-3-Clause"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_linux_amd64.tar.gz"
      sha256 "661732289c5ceb0e2742a0bc0a06834f84c0656662fae55983937538f1774c1b"
    elsif Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_linux_arm64.tar.gz"
      sha256 "5a697616093d275b5770e7530a8e1c69b25df8a325362d08255fd069857f5794"
    elsif Hardware::CPU.arm?
      url "https://github.com/netbirdio/netbird/releases/download/v#{version}/netbird_#{version}_linux_armv6.tar.gz"
      sha256 "422cd803c52ebecc5fc3f1769c443d25b0efdf84e7796760cfa0b4295c55f1a5"
    end
  end

  def install
    bin.install "netbird"
    
    # Generate shell completions during install
    #(bash_completion/"netbird").write `#{bin}/netbird completion bash`
    #(zsh_completion/"_netbird").write `#{bin}/netbird completion zsh`
  end

  def caveats
    <<~EOS
      On Linux, Netbird needs to run as a systemd service. 
      You can install and start it by running:
        sudo #{opt_bin}/netbird service install
        sudo #{opt_bin}/netbird service start
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/netbird version")
  end
end
