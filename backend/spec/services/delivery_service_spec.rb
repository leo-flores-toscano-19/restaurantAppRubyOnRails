require 'rails_helper'

RSpec.describe DeliveryService, type: :service do
  let(:mock_repository) { instance_double(Repositories::Json::DeliveryRepositoryJson) }
  let(:service) { described_class.new(mock_repository) }
  
  let(:sample_data) do
    {
      'deliveries' => [
        { 'orderId' => 1, 'storeName' => 'Store A', 'deliveryTime' => 30, 'distance' => 5.2, 'cost' => 10.5 },
        { 'orderId' => 2, 'storeName' => 'Store B', 'deliveryTime' => 45, 'distance' => 8.1, 'cost' => 15.0 },
        { 'orderId' => 3, 'storeName' => 'Store C', 'deliveryTime' => 20, 'distance' => 3.5, 'cost' => 8.0 }
      ]
    }
  end
  
  describe '#initialize' do
    context 'with repository injection' do
      it 'uses the provided repository' do
        expect(service.instance_variable_get(:@repository)).to eq(mock_repository)
      end
    end
    
    context 'without repository injection' do
      it 'creates a default JSON repository' do
        service_without_repo = described_class.new
        expect(service_without_repo.instance_variable_get(:@repository)).to be_a(Repositories::Json::DeliveryRepositoryJson)
      end
    end
  end
  
  describe '#get_all_store_deliveries' do
    it 'returns all delivery data from repository' do
      allow(mock_repository).to receive(:get_all).and_return(sample_data)
      
      result = service.get_all_store_deliveries
      
      expect(result).to eq(sample_data)
      expect(mock_repository).to have_received(:get_all)
    end
  end
  
  describe '#get_sorted_store_deliveries' do
    before do
      allow(mock_repository).to receive(:get_all).and_return(sample_data)
    end
    
    context 'when sorting by storeName ascending' do
      it 'sorts deliveries alphabetically by store name' do
        result = service.get_sorted_store_deliveries('storeName', 'asc')
        deliveries = result['deliveries']
        
        expect(deliveries[0]['storeName']).to eq('Store A')
        expect(deliveries[1]['storeName']).to eq('Store B')
        expect(deliveries[2]['storeName']).to eq('Store C')
      end
    end
    
    context 'when sorting by deliveryTime descending' do
      it 'sorts deliveries by time in reverse' do
        result = service.get_sorted_store_deliveries('deliveryTime', 'desc')
        deliveries = result['deliveries']
        
        expect(deliveries[0]['deliveryTime']).to eq(45)
        expect(deliveries[1]['deliveryTime']).to eq(30)
        expect(deliveries[2]['deliveryTime']).to eq(20)
      end
    end
  end
end

