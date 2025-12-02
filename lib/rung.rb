# frozen_string_literal: true

require_relative "rung/version"
require_relative "rung/configuration"
require_relative "rung/glossary"
require_relative "rung/project"
require_relative "rung/process"
require_relative "rung/raci"
require_relative "rung/validator"
require_relative "rung/reporter"

module Rung
  class Error < StandardError; end

  class << self
    attr_accessor :configuration
  end

  def self.configuration
    @configuration ||= Configuration.new
  end

  def self.configure
    yield(configuration)
  end

  def self.reset_configuration
    @configuration = Configuration.new
  end
end
