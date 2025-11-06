require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Backend
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.1

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks repositories services])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.autoload_paths << Rails.root.join("extras")
    
    # Load repositories and services before each request (development) or once (production)
    # These are in lib/ to avoid Zeitwerk autoloading conflicts
    config.to_prepare do
      # Load base modules first
      require Rails.root.join('lib/repositories/base.rb').to_s
      require Rails.root.join('lib/repositories/json.rb').to_s
      
      # Load all repository interfaces
      Dir[Rails.root.join('lib/repositories/*_repository.rb')].each do |f|
        require f.to_s
      end
      
      # Load all JSON repository implementations
      Dir[Rails.root.join('lib/repositories/json/*_repository_json.rb')].each do |f|
        require f.to_s
      end
      
      # Load all services
      Dir[Rails.root.join('lib/services/*_service.rb')].each do |f|
        require f.to_s
      end
    end

    # Only loads a smaller set of middleware suitable for API only apps.
    # Middleware like session, flash, cookies can be added back manually.
    # Skip views, helpers and assets when generating a new resource.
    config.api_only = true
  end
end
