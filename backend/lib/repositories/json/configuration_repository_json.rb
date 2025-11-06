# JSON implementations module
module Repositories
  module Json
    # JSON implementation of ConfigurationRepository
    require 'json'

    class ConfigurationRepositoryJson
      include Repositories::ConfigurationRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'configuration.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
