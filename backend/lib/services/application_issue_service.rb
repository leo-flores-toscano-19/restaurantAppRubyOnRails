# Application Issue Service - Business logic for application issues (chat)
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/application_issue_repository_json')

class ApplicationIssueService
  # Service for application issue business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::ApplicationIssueRepositoryJson.new
  end
  
  def get_all_application_issues
    # Get all application issues
    @repository.get_all
  end
  
  def get_random_application_issue
    # Get random application issue (for chat)
    issue = @repository.get_random
    if issue
      { 'response' => issue['response'] || 'No response available' }
    else
      { 'response' => 'I apologize, but I could not process your request at this time.' }
    end
  end
end

