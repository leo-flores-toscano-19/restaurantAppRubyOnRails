# Ticket Status API Controller
module Api
  class TicketStatusController < ApplicationController
    before_action :set_ticket_status_service
    
    # POST /api/TicketStatus/getTicketStatus
    def get_ticket_status
      data = @ticket_status_service.get_ticket_status
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/TicketStatus/getAllTicketStatus
    def get_all_ticket_status
      data = @ticket_status_service.get_all_ticket_statuses
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_ticket_status_service
      repository = Repositories::Json::TicketStatusRepositoryJson.new
      @ticket_status_service = TicketStatusService.new(repository)
    end
  end
end

