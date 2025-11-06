# Critical Issues API Controller
module Api
  class CriticalIssuesController < ApplicationController
    before_action :set_critical_issues_service
    
    # GET /api/criticalissues/getCriticalIssues
    def get_critical_issues
      data = @critical_issues_service.get_all_critical_issues
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/criticalissues/getCriticalIssuesSorted?sortBy=id&sortDirection=asc
    def get_critical_issues_sorted
      sort_by = params[:sortBy] || 'id'
      sort_direction = params[:sortDirection] || 'asc'
      
      data = @critical_issues_service.get_sorted_critical_issues(sort_by, sort_direction)
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_critical_issues_service
      repository = Repositories::Json::CriticalIssuesRepositoryJson.new
      @critical_issues_service = CriticalIssuesService.new(repository)
    end
  end
end

