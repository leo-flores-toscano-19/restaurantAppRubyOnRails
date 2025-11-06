# Promotions API Controller
module Api
  class PromotionsController < ApplicationController
    before_action :set_promotion_service
    
    # GET /api/activepromotions/getPromotions
    def get_promotions
      data = @promotion_service.get_all_promotions
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/activepromotions/getPromotionsSorted?sortBy=id&sortDirection=asc
    def get_promotions_sorted
      sort_by = params[:sortBy] || 'id'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @promotion_service.get_sorted_promotions(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_promotion_service
      repository = Repositories::Json::PromotionRepositoryJson.new
      @promotion_service = PromotionService.new(repository)
    end
  end
end

