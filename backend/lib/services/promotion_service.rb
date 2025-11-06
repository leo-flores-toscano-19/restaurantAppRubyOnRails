# Promotion Service - Business logic for promotion data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/promotion_repository_json')

class PromotionService
  # Service for promotion business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::PromotionRepositoryJson.new
  end
  
  def get_all_promotions
    # Get all active promotions
    data = @repository.get_all
    # promotions.json is an array, wrap it in a hash for consistency
    { 'promotions' => data.is_a?(Array) ? data : (data['promotions'] || []) }
  end
  
  def get_sorted_promotions(sort_by, sort_direction)
    # Get sorted promotions
    data = get_all_promotions
    promotions = data['promotions'] || []
    
    reverse = sort_direction.to_s.downcase == 'desc'
    numeric_fields = ['id', 'discount', 'startDate', 'endDate']
    
    if numeric_fields.include?(sort_by)
      promotions.sort_by! { |x| x[sort_by] || 0 }
      promotions.reverse! if reverse
    else
      promotions.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      promotions.reverse! if reverse
    end
    
    data
  end
end

