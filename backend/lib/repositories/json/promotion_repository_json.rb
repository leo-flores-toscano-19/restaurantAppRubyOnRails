# JSON implementations module
module Repositories
  module Json
    # JSON implementation of PromotionRepository
    require 'json'

    class PromotionRepositoryJson
      include Repositories::PromotionRepository
      
      def initialize
        @data_path = Rails.root.join('lib', 'data', 'promotions.json')
      end
      
      def get_all
        file = File.read(@data_path)
        JSON.parse(file)
      end
    end
  end
end
