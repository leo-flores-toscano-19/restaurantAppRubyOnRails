# Calendar Service - Business logic for calendar data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/calendar_repository_json')

class CalendarService
  # Service for calendar business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::CalendarRepositoryJson.new
  end
  
  def get_calendar_data
    # Get calendar data with events
    @repository.get_all
  end
end

