# Repository interfaces module
module Repositories
  # Repository interface for Sales data access
  # This module defines the contract that all Sales repository implementations must follow
  module SalesRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

