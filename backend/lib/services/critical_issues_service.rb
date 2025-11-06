# Critical Issues Service - Business logic for critical issues data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/critical_issues_repository_json')

class CriticalIssuesService
  # Service for critical issues business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::CriticalIssuesRepositoryJson.new
  end
  
  def get_all_critical_issues
    # Get all critical issues
    @repository.get_all
  end
  
  def get_sorted_critical_issues(sort_by, sort_direction)
    # Get sorted critical issues
    data = @repository.get_all
    issues = data['issues'] || []
    
    reverse = sort_direction.to_s.downcase == 'desc'
    numeric_fields = ['id', 'rating', 'affectedUsers']
    
    if numeric_fields.include?(sort_by)
      issues.sort_by! { |x| x[sort_by] || 0 }
      issues.reverse! if reverse
    else
      issues.sort_by! { |x| (x[sort_by] || '').to_s.downcase }
      issues.reverse! if reverse
    end
    
    data
  end
end

