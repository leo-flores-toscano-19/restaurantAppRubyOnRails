# JSON implementations module
module Repositories
  module Json
    # JSON implementation of TicketStatusRepository
    require 'json'

    class TicketStatusRepositoryJson
      include Repositories::TicketStatusRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'ticketStatus.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
