# Repository interfaces module
module Repositories
  # Repository interface for Delivery data access
  module DeliveryRepository
    def get_all
      raise NotImplementedError, 'Subclass must implement get_all'
    end
  end
end

