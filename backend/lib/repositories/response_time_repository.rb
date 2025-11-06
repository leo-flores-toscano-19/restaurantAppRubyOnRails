# Repository interfaces module
module Repositories
  # Repository interface for Response Time data access
  module ResponseTimeRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

