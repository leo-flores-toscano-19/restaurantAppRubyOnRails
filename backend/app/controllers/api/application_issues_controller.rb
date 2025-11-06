# Application Issues API Controller (for chat)
module Api
  class ApplicationIssuesController < ApplicationController
    before_action :set_application_issue_service
    
    # POST /api/ApplicationIssue/getApplicationIssue
    def get_application_issue
      data = @application_issue_service.get_random_application_issue
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/ApplicationIssue/getAllApplicationIssues
    def get_all_application_issues
      data = @application_issue_service.get_all_application_issues
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_application_issue_service
      repository = Repositories::Json::ApplicationIssueRepositoryJson.new
      @application_issue_service = ApplicationIssueService.new(repository)
    end
  end
end

