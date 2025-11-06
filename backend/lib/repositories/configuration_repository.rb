# Repository interfaces module
module Repositories
  # Repository interface for Configuration data access
  module ConfigurationRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

