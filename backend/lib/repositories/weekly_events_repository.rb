# Repository interfaces module
module Repositories
  # Repository interface for Weekly Events data access
  module WeeklyEventsRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

