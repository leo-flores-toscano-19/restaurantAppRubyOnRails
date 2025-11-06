# JSON implementations module
module Repositories
  module Json
    # JSON implementation of PosIssuesRepository
    require 'json'

    class PosIssuesRepositoryJson
      include Repositories::PosIssuesRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'posIssues.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
