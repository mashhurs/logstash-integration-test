# encoding: utf-8
require "logstash/devutils/rspec/spec_helper"
require "logstash/outputs/test"

describe LogStash::Outputs::Test do
  describe "default prefix" do
    let(:config) { {} }
    let(:output) { described_class.new(config) }

    before(:each) { output.register }

    it "registers without error" do
      expect { output.register }.not_to raise_error
    end
  end

  describe "custom prefix" do
    let(:config) { { "prefix" => "[custom]" } }
    let(:output) { described_class.new(config) }

    it "accepts a custom prefix config" do
      expect { output.register }.not_to raise_error
    end
  end
end
