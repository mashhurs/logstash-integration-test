# encoding: utf-8
require "logstash/filters/base"
require "logstash/namespace"

# A minimal filter plugin used exclusively for testing the plugin publisher,
# version update, and changelog workflows.
class LogStash::Filters::Test < LogStash::Filters::Base
  config_name "test"

  # Adds a configurable tag to every event that passes through.
  config :tag, :validate => :string, :default => "test"

  def register
    # nothing to do
  end

  def filter(event)
    event.tag(@tag)
    filter_matched(event)
  end
end
