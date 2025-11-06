# Repository interfaces module
module Repositories
  # Repository interface for Calendar data access
  module CalendarRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

