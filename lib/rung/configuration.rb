# frozen_string_literal: true

module Rung
  class Configuration
    attr_accessor :project_root, :rung_path

    def initialize
      @project_root = Dir.pwd
      @rung_path = ".kiro/steering/rung"
    end

    def full_rung_path
      File.join(project_root, rung_path)
    end
  end
end
