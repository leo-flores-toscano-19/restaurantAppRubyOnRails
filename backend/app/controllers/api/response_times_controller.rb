# Response Times API Controller
module Api
  class ResponseTimesController < ApplicationController
    before_action :set_response_time_service
    
    # GET /api/responsetime/getResponseTimes
    def get_response_times
      data = @response_time_service.get_all_response_times
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/responsetime/getResponseTimesSorted?sortBy=id&sortDirection=asc
    def get_response_times_sorted
      sort_by = params[:sortBy] || 'id'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @response_time_service.get_sorted_response_times(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_response_time_service
      repository = Repositories::Json::ResponseTimeRepositoryJson.new
      @response_time_service = ResponseTimeService.new(repository)
    end
  end
end

