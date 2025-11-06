# Sales API Controller
# Repositories and services are loaded in config/initializers/load_repositories.rb
module Api
  class SalesController < ApplicationController
    before_action :set_sales_service
    
    # GET /api/sales/getStoreSales
    def get_store_sales
      data = @sales_service.get_all_store_sales
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/sales/getStoreSalesSorted?sortBy=storeName&sortDirection=asc
    def get_store_sales_sorted
      sort_by = params[:sortBy] || 'storeName'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @sales_service.get_sorted_store_sales(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_sales_service
      ensure_repositories_loaded
      
      # ========== JSON FILE VERSION (Current) ==========
      repository = Repositories::Json::SalesRepositoryJson.new
      @sales_service = SalesService.new(repository)
      
      # ========== POSTGRESQL VERSION (Future) ==========
      # repository = Repositories::Postgresql::SalesRepositoryPostgresql.new
      # @sales_service = SalesService.new(repository)
      
      # ========== MONGODB VERSION (Future) ==========
      # repository = Repositories::Mongodb::SalesRepositoryMongodb.new
      # @sales_service = SalesService.new(repository)
    end
  end
end

