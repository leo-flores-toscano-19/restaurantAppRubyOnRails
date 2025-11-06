# JSON implementations module
module Repositories
  module Json
    # JSON implementation of ResponseTimeRepository
    require 'json'

    class ResponseTimeRepositoryJson
      include Repositories::ResponseTimeRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'responseTimes.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
