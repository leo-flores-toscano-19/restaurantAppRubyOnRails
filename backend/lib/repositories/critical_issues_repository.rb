# Repository interfaces module
module Repositories
  # Repository interface for Critical Issues data access
  module CriticalIssuesRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

