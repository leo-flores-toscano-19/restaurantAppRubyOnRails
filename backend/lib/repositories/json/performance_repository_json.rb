# JSON implementations module
module Repositories
  module Json
    # JSON implementation of PerformanceRepository
    require 'json'

    class PerformanceRepositoryJson
      include Repositories::PerformanceRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'performanceByStore.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
