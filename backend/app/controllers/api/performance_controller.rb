# Performance API Controller
module Api
  class PerformanceController < ApplicationController
    before_action :set_performance_service
    
    # GET /api/performance/getStorePerformance
    def get_store_performance
      data = @performance_service.get_all_store_performance
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/performance/getStorePerformanceSorted?sortBy=storeName&sortDirection=asc
    def get_store_performance_sorted
      sort_by = params[:sortBy] || 'storeName'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @performance_service.get_sorted_store_performance(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_performance_service
      repository = Repositories::Json::PerformanceRepositoryJson.new
      @performance_service = PerformanceService.new(repository)
    end
  end
end

