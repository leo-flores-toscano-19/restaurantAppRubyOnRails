# JSON implementations module
module Repositories
  module Json
    # JSON implementation of CriticalIssuesRepository
    require 'json'

    class CriticalIssuesRepositoryJson
      include Repositories::CriticalIssuesRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'criticalIssues.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
