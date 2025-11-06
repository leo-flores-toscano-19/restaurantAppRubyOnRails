# JSON implementations module
module Repositories
  module Json
    # JSON implementation of WeeklyEventsRepository
    require 'json'

    class WeeklyEventsRepositoryJson
      include Repositories::WeeklyEventsRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'weeklyEvents.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
