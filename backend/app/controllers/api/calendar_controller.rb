# Calendar API Controller
module Api
  class CalendarController < ApplicationController
    before_action :set_calendar_service
    
    # GET /api/calendar/getCalendarData
    def get_calendar_data
      data = @calendar_service.get_calendar_data
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_calendar_service
      ensure_repositories_loaded
      repository = Repositories::Json::CalendarRepositoryJson.new
      @calendar_service = CalendarService.new(repository)
    end
  end
end

