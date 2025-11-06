# Performance Service - Business logic for performance data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/performance_repository_json')

class PerformanceService
  # Service for performance business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::PerformanceRepositoryJson.new
  end
  
  def get_all_store_performance
    # Get all store performance data
    @repository.get_all
  end
  
  def get_sorted_store_performance(sort_by, sort_direction)
    # Get sorted store performance
    data = @repository.get_all
    stores = data['stores'] || []
    
    reverse = sort_direction.to_s.downcase == 'desc'
    numeric_fields = ['averageResponseTime', 'uptime', 'errorRate']
    
    if numeric_fields.include?(sort_by)
      stores.sort_by! { |x| x[sort_by] || 0 }
      stores.reverse! if reverse
    else
      stores.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      stores.reverse! if reverse
    end
    
    data
  end
end

