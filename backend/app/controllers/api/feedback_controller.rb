# Feedback API Controller
module Api
  class FeedbackController < ApplicationController
    before_action :set_feedback_service
    
    # GET /api/positiveFeedback/getPositiveFeedback
    def get_positive_feedback
      data = @feedback_service.get_all_positive_feedback
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/positiveFeedback/getPositiveFeedbackSorted?sortBy=id&sortDirection=asc
    def get_positive_feedback_sorted
      sort_by = params[:sortBy] || 'id'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @feedback_service.get_sorted_positive_feedback(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_feedback_service
      repository = Repositories::Json::FeedbackRepositoryJson.new
      @feedback_service = FeedbackService.new(repository)
    end
  end
end

