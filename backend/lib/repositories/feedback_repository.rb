# Repository interfaces module
module Repositories
  # Repository interface for Feedback data access
  module FeedbackRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

