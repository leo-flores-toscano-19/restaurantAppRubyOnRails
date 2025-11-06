# JSON implementations module
module Repositories
  module Json
    # JSON implementation of PositiveFeedbackRepository
    require 'json'

    class PositiveFeedbackRepositoryJson
      include Repositories::PositiveFeedbackRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'positiveFeedback.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
      
      def get_by_id(id)
        data = get_all
        data['feedback'].find { |feedback| feedback['id'] == id }
      end
    end
  end
end

