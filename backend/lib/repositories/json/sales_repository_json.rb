# JSON implementations module
module Repositories
  module Json
    # JSON implementation of SalesRepository
    # Reads sales data from JSON file
    require 'json'

    class SalesRepositoryJson
      include Repositories::SalesRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'salesByStore.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
