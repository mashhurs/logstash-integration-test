# encoding: utf-8
require "logstash/outputs/base"
require "logstash/namespace"

# A minimal output plugin used exclusively for testing the plugin publisher,
# version update, and changelog workflows.
class LogStash::Outputs::Test < LogStash::Outputs::Base
  config_name "test"
  concurrency :single

  # Prefix prepended to each received event's message in the log.
  config :prefix, :validate => :string, :default => "[test-output]"

  def register
    @logger.info("#{@prefix} registered")
  end

  def receive(event)
    @logger.debug("#{@prefix} received event", :message => event.get("message"))
  end
end
