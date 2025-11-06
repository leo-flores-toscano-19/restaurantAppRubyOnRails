# JSON implementations module
module Repositories
  module Json
    # JSON implementation of DeliveryRepository
    require 'json'

    class DeliveryRepositoryJson
      include Repositories::DeliveryRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'storeDeliveries.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
