# Response Time Service - Business logic for response time data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/response_time_repository_json')

class ResponseTimeService
  # Service for response time business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::ResponseTimeRepositoryJson.new
  end
  
  def get_all_response_times
    # Get all response times
    @repository.get_all
  end
  
  def get_sorted_response_times(sort_by, sort_direction)
    # Get sorted response times
    data = @repository.get_all
    responses = data['responses'] || []
    
    reverse = sort_direction.to_s.downcase == 'desc'
    numeric_fields = ['id', 'responseTime', 'averageTime']
    
    if numeric_fields.include?(sort_by)
      responses.sort_by! { |x| x[sort_by] || 0 }
      responses.reverse! if reverse
    else
      responses.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      responses.reverse! if reverse
    end
    
    data
  end
end

