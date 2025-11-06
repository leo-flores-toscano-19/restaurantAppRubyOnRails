# Feedback Service - Business logic for feedback data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/feedback_repository_json')

class FeedbackService
  # Service for feedback business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::FeedbackRepositoryJson.new
  end
  
  def get_all_positive_feedback
    # Get all positive feedback
    @repository.get_all
  end
  
  def get_sorted_positive_feedback(sort_by, sort_direction)
    # Get sorted positive feedback
    data = @repository.get_all
    feedback = data['feedback'] || []
    
    reverse = sort_direction.to_s.downcase == 'desc'
    numeric_fields = ['id', 'rating', 'date']
    
    if numeric_fields.include?(sort_by)
      feedback.sort_by! { |x| x[sort_by] || 0 }
      feedback.reverse! if reverse
    else
      feedback.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      feedback.reverse! if reverse
    end
    
    data
  end
end

