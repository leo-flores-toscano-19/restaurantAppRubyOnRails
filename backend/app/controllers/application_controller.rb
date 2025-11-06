class ApplicationController < ActionController::API
  # Repositories and services are loaded in config.to_prepare
  # This method is kept for compatibility but should be a no-op
  def ensure_repositories_loaded
    # Files are loaded via config.to_prepare in application.rb
  end
end
