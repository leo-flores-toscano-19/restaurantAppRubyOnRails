# Deliveries API Controller
module Api
  class DeliveriesController < ApplicationController
    before_action :set_delivery_service
    
    # GET /api/deliveries/getStoreDeliveries
    def get_store_deliveries
      data = @delivery_service.get_all_store_deliveries
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/deliveries/getStoreDeliveriesSorted?sortBy=orderId&sortDirection=asc
    def get_store_deliveries_sorted
      sort_by = params[:sortBy] || 'orderId'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @delivery_service.get_sorted_store_deliveries(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_delivery_service
      ensure_repositories_loaded
      repository = Repositories::Json::DeliveryRepositoryJson.new
      @delivery_service = DeliveryService.new(repository)
    end
  end
end

