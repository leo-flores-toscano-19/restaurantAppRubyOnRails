# Ticket Status Service - Business logic for ticket status data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/ticket_status_repository_json')

class TicketStatusService
  # Service for ticket status business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::TicketStatusRepositoryJson.new
  end
  
  def get_all_ticket_statuses
    # Get all ticket statuses
    @repository.get_all
  end
  
  def get_ticket_status
    # Get ticket status (returns first)
    data = @repository.get_all
    statuses = data['ticketStatus'] || []
    if statuses.any?
      statuses[0]  # Return first status
    else
      { 'status' => 'No status available' }
    end
  end
end

