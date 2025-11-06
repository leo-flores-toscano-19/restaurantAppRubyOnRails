# Configuration API Controller
module Api
  class ConfigurationController < ApplicationController
    before_action :set_configuration_service
    
    # POST /api/Configuration/getConfiguration
    def get_configuration
      data = @configuration_service.get_configuration
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    # GET /api/Configuration/getAllConfiguration
    def get_all_configuration
      data = @configuration_service.get_all_configuration
      render json: data
    rescue StandardError => e
      render json: { error: e.message }, status: :internal_server_error
    end
    
    private
    
    def set_configuration_service
      repository = Repositories::Json::ConfigurationRepositoryJson.new
      @configuration_service = ConfigurationService.new(repository)
    end
  end
end

