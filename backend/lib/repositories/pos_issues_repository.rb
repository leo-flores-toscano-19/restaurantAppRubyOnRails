# Repository interfaces module
module Repositories
  # Repository interface for POS Issues data access
  module PosIssuesRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

