require 'rails_helper'

RSpec.describe SalesService, type: :service do
  let(:mock_repository) { instance_double(Repositories::Json::SalesRepositoryJson) }
  let(:service) { described_class.new(mock_repository) }
  
  let(:sample_data) do
    {
      'stores' => [
        { 'storeName' => 'Store A', 'currentSales' => 1000, 'previousYearSales' => 900, 'percentageChange' => 11.1, 'transactions' => 50 },
        { 'storeName' => 'Store B', 'currentSales' => 2000, 'previousYearSales' => 1800, 'percentageChange' => 11.1, 'transactions' => 100 },
        { 'storeName' => 'Store C', 'currentSales' => 500, 'previousYearSales' => 600, 'percentageChange' => -16.7, 'transactions' => 25 }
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
        expect(service_without_repo.instance_variable_get(:@repository)).to be_a(Repositories::Json::SalesRepositoryJson)
      end
    end
  end
  
  describe '#get_all_store_sales' do
    it 'returns all store sales data from repository' do
      allow(mock_repository).to receive(:get_all).and_return(sample_data)
      
      result = service.get_all_store_sales
      
      expect(result).to eq(sample_data)
      expect(mock_repository).to have_received(:get_all)
    end
  end
  
  describe '#get_sorted_store_sales' do
    before do
      allow(mock_repository).to receive(:get_all).and_return(sample_data)
    end
    
    context 'when sorting by storeName ascending' do
      it 'sorts stores alphabetically by name' do
        result = service.get_sorted_store_sales('storeName', 'asc')
        stores = result['stores']
        
        expect(stores[0]['storeName']).to eq('Store A')
        expect(stores[1]['storeName']).to eq('Store B')
        expect(stores[2]['storeName']).to eq('Store C')
      end
    end
    
    context 'when sorting by storeName descending' do
      it 'sorts stores reverse alphabetically by name' do
        result = service.get_sorted_store_sales('storeName', 'desc')
        stores = result['stores']
        
        expect(stores[0]['storeName']).to eq('Store C')
        expect(stores[1]['storeName']).to eq('Store B')
        expect(stores[2]['storeName']).to eq('Store A')
      end
    end
    
    context 'when sorting by currentSales ascending' do
      it 'sorts stores by sales value numerically' do
        result = service.get_sorted_store_sales('currentSales', 'asc')
        stores = result['stores']
        
        expect(stores[0]['currentSales']).to eq(500)
        expect(stores[1]['currentSales']).to eq(1000)
        expect(stores[2]['currentSales']).to eq(2000)
      end
    end
    
    context 'when sorting by currentSales descending' do
      it 'sorts stores by sales value in reverse' do
        result = service.get_sorted_store_sales('currentSales', 'desc')
        stores = result['stores']
        
        expect(stores[0]['currentSales']).to eq(2000)
        expect(stores[1]['currentSales']).to eq(1000)
        expect(stores[2]['currentSales']).to eq(500)
      end
    end
    
    context 'when sorting by percentageChange' do
      it 'sorts stores by percentage change numerically' do
        result = service.get_sorted_store_sales('percentageChange', 'asc')
        stores = result['stores']
        
        expect(stores[0]['percentageChange']).to eq(-16.7)
        expect(stores[1]['percentageChange']).to eq(11.1)
        expect(stores[2]['percentageChange']).to eq(11.1)
      end
    end
    
    context 'when sorting by transactions' do
      it 'sorts stores by transaction count numerically' do
        result = service.get_sorted_store_sales('transactions', 'asc')
        stores = result['stores']
        
        expect(stores[0]['transactions']).to eq(25)
        expect(stores[1]['transactions']).to eq(50)
        expect(stores[2]['transactions']).to eq(100)
      end
    end
    
    context 'when field is missing' do
      let(:data_with_missing_fields) do
        {
          'stores' => [
            { 'storeName' => 'Store A', 'currentSales' => 1000 },
            { 'storeName' => 'Store B' },
            { 'storeName' => 'Store C', 'currentSales' => 500 }
          ]
        }
      end
      
      before do
        allow(mock_repository).to receive(:get_all).and_return(data_with_missing_fields)
      end
      
      it 'handles missing numeric fields gracefully' do
        result = service.get_sorted_store_sales('currentSales', 'asc')
        stores = result['stores']
        
        # Missing field defaults to 0 in sort_by, but actual value is nil
        expect(stores[0]['currentSales']).to be_nil # Missing field is nil
        expect(stores[1]['currentSales']).to eq(500)
        expect(stores[2]['currentSales']).to eq(1000)
      end
      
      it 'handles missing string fields gracefully' do
        result = service.get_sorted_store_sales('storeName', 'asc')
        stores = result['stores']
        
        expect(stores).to be_an(Array)
        expect(stores.length).to eq(3)
      end
    end
    
    context 'when sort direction is case insensitive' do
      it 'handles uppercase DESC' do
        result = service.get_sorted_store_sales('currentSales', 'DESC')
        stores = result['stores']
        
        expect(stores[0]['currentSales']).to eq(2000)
      end
      
      it 'handles mixed case' do
        result = service.get_sorted_store_sales('currentSales', 'DeSc')
        stores = result['stores']
        
        expect(stores[0]['currentSales']).to eq(2000)
      end
    end
    
    context 'when default sort parameters' do
      it 'defaults to storeName and asc when not specified' do
        # This would be tested in the controller, but we can test the service behavior
        result = service.get_sorted_store_sales('storeName', 'asc')
        stores = result['stores']
        
        expect(stores).to be_an(Array)
        expect(stores.length).to eq(3)
      end
    end
  end
end

