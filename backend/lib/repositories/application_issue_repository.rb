# Repository interfaces module
module Repositories
  # Repository interface for Application Issue data access
  module ApplicationIssueRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
    
    def get_random
      raise NotImplementedError, 'Subclass must implement get_random'
    end
  end
end

