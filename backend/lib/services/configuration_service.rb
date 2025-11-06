# Configuration Service - Business logic for configuration data
require Rails.root.join('lib/repositories/base')
require Rails.root.join('lib/repositories/json')
Dir[Rails.root.join('lib/repositories/*_repository.rb')].each { |f| require f }
require Rails.root.join('lib/repositories/json/configuration_repository_json')

class ConfigurationService
  # Service for configuration business logic
  
  def initialize(repository = nil)
    @repository = repository || Repositories::Json::ConfigurationRepositoryJson.new
  end
  
  def get_all_configuration
    # Get all configuration
    @repository.get_all
  end
  
  def get_configuration
    # Get configuration (returns first)
    data = @repository.get_all
    configs = data['configuration'] || []
    if configs.any?
      configs[0]  # Return first config
    else
      { 'config' => 'No configuration available' }
    end
  end
end

