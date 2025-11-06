# JSON implementations module
module Repositories
  module Json
    # JSON implementation of FeedbackRepository
    # Note: This uses positiveFeedback.json (as per Python implementation)
    require 'json'

    class FeedbackRepositoryJson
      include Repositories::FeedbackRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'positiveFeedback.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
