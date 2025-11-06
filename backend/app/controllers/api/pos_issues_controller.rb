# POS Issues API Controller
module Api
  class PosIssuesController < ApplicationController
    before_action :set_pos_service
    
    # GET /api/posissues/getPosIssues
    def get_pos_issues
      data = @pos_service.get_all_pos_issues
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/posissues/getPosIssuesSorted?sortBy=id&sortDirection=asc
    def get_pos_issues_sorted
      sort_by = params[:sortBy] || 'id'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @pos_service.get_sorted_pos_issues(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_pos_service
      repository = Repositories::Json::PosIssuesRepositoryJson.new
      @pos_service = PosService.new(repository)
    end
  end
end

