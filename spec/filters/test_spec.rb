# encoding: utf-8
require "logstash/devutils/rspec/spec_helper"
require "logstash/filters/test"

describe LogStash::Filters::Test do
  describe "default tag" do
    let(:config) { { } }

    sample("message" => "hello world") do
      expect(subject).to include_tag("test")
    end
  end

  describe "custom tag" do
    let(:config) { { "tag" => "my_tag" } }

    sample("message" => "hello world") do
      expect(subject).to include_tag("my_tag")
      expect(subject).not_to include_tag("test")
    end
  end
end
