# Repository interfaces module
module Repositories
  # Repository interface for Positive Feedback data
  module PositiveFeedbackRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
    
    def get_by_id(id)
      raise NotImplementedError, 'Subclass must implement get_by_id'
    end
  end
end

