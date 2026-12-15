require "spec_helper"
require "tmpdir"

RSpec.describe Files::File do
  describe ".download_file" do
    it "downloads to the remote file name, and to a local path given whatever its name, off Windows" do
      allow(Gem).to receive(:win_platform?).and_return(false)
      Dir.mktmpdir do |dir|
        local_path = ::File.join(dir, "NUL")
        remote = described_class.new("folder/report.txt")
        allow(remote).to receive(:download_content) { |io, **| io.write("report") }

        remote.download_file(local_path)
        expect(::File.read(local_path)).to eq("report")
      end

      file = described_class.new("folder/report:2026.txt")
      allow(described_class).to receive(:new).with("folder/report:2026.txt").and_return(file)
      expect(file).to receive(:download_file).with("report:2026.txt")

      described_class.download_file("folder/report:2026.txt")
    end

    it "refuses on Windows a default name that is a drive, stream, or device, and a local path to a device, before opening it" do
      allow(Gem).to receive(:win_platform?).and_return(true)

      [ "folder/C:victim.txt", "C:victim.txt", "folder/victim.txt::$DATA", "folder/NUL", "folder/con", "COM1", "folder/CONIN$" ].each do |remote_path|
        expect { described_class.download_file(remote_path) }.to raise_error(Files::InvalidParameterError)
      end

      Dir.mktmpdir do |dir|
        [ "NUL", "con", "COM1", "LPT¹", "CONOUT$", "COM0" ].each do |name|
          local_path = ::File.join(dir, name)
          refusal = /#{Regexp.escape("\"#{local_path}\" is not a valid file name on this computer: Windows reserves \"#{name}\" for a device")}/
          checkpoint = Files::Transfer::Checkpoint.new(direction: :download, path: "folder/report.txt", local_path: local_path, total_bytes: 6, completed_bytes: 0)

          expect { described_class.download_file("folder/report.txt", local_path) }.to raise_error(Files::InvalidParameterError, refusal)
          expect { described_class.download_file("folder/report.txt", local_path, transfer: true) }.to raise_error(Files::InvalidParameterError, refusal)
          expect { described_class.resume_download(checkpoint) }.to raise_error(Files::InvalidParameterError, refusal)
        end
        expect(Dir.children(dir)).to be_empty
      end
    end
  end
end
