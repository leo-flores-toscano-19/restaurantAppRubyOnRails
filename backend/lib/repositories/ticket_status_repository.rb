# Repository interfaces module
module Repositories
  # Repository interface for Ticket Status data access
  module TicketStatusRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

