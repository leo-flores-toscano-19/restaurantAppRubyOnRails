# Sales Service - Business logic for sales data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/sales_repository_json')

class SalesService
  # Service for sales business logic
  
  def initialize(repository = nil)
    # Use JSON repository by default, but can inject different repository for testing or future DB migration
    @repository = repository || Repositories::Json::SalesRepositoryJson.new
  end
  
  def get_all_store_sales
    # Get all store sales data
    @repository.get_all
  end
  
  def get_sorted_store_sales(sort_by, sort_direction)
    # Get sorted store sales data
    # 
    # Args:
    #   sort_by: Field name to sort by (e.g., 'storeName', 'currentSales')
    #   sort_direction: 'asc' or 'desc'
    # 
    # Returns:
    #   Sorted sales data
    data = @repository.get_all
    stores = data['stores'] || []
    
    # Determine if reverse sort
    reverse = sort_direction.to_s.downcase == 'desc'
    
    # Numeric fields
    numeric_fields = ['currentSales', 'previousYearSales', 'percentageChange', 'transactions']
    
    if numeric_fields.include?(sort_by)
      # Numeric sorting
      stores.sort_by! { |x| x[sort_by] || 0 }
      stores.reverse! if reverse
    else
      # String sorting (case-insensitive)
      stores.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      stores.reverse! if reverse
    end
    
    data
  end
end

