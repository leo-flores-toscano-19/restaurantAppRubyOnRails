# JSON implementations module
module Repositories
  module Json
    # JSON implementation of ApplicationIssueRepository
    require 'json'

    class ApplicationIssueRepositoryJson
      include Repositories::ApplicationIssueRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'applicationIssues.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
      
      def get_random
        data = get_all
        issues = data['applicationIssues'] || []
        issues.sample if issues.any?
      end
    end
  end
end
