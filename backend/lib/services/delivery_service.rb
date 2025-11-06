# Delivery Service - Business logic for delivery data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/delivery_repository_json')

class DeliveryService
  # Service for delivery business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::DeliveryRepositoryJson.new
  end
  
  def get_all_store_deliveries
    # Get all store deliveries
    @repository.get_all
  end
  
  def get_sorted_store_deliveries(sort_by, sort_direction)
    # Get sorted store deliveries
    data = @repository.get_all
    deliveries = data['deliveries'] || []
    
    reverse = sort_direction.to_s.downcase == 'desc'
    numeric_fields = ['orderId', 'deliveryTime', 'distance', 'cost']
    
    if numeric_fields.include?(sort_by)
      deliveries.sort_by! { |x| x[sort_by] || 0 }
      deliveries.reverse! if reverse
    else
      deliveries.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      deliveries.reverse! if reverse
    end
    
    data
  end
end

