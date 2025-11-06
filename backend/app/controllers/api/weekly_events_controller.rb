# Weekly Events API Controller
module Api
  class WeeklyEventsController < ApplicationController
    before_action :set_weekly_events_service
    
    # GET /api/weeklyevents/getWeeklyEvents
    def get_weekly_events
      data = @weekly_events_service.get_all_weekly_events
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_weekly_events_service
      repository = Repositories::Json::WeeklyEventsRepositoryJson.new
      @weekly_events_service = WeeklyEventsService.new(repository)
    end
  end
end

