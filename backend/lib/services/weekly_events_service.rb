# Weekly Events Service - Business logic for weekly events data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/weekly_events_repository_json')

class WeeklyEventsService
  # Service for weekly events business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::WeeklyEventsRepositoryJson.new
  end
  
  def get_all_weekly_events
    # Get all weekly events
    @repository.get_all
  end
end

