require 'rails_helper'

RSpec.describe 'Api::SalesController', type: :request do
  describe 'GET /api/sales/getStoreSales' do
    context 'when request is successful' do
      it 'returns all store sales data' do
        get '/api/sales/getStoreSales'
        
        expect(response).to have_http_status(:success)
        expect(response.content_type).to include('application/json')
        
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('stores')
        expect(json_response['stores']).to be_an(Array)
      end
      
      it 'returns stores with required fields' do
        get '/api/sales/getStoreSales'
        
        json_response = JSON.parse(response.body)
        stores = json_response['stores']
        
        expect(stores).not_to be_empty
        
        first_store = stores.first
        expect(first_store).to have_key('storeName')
        expect(first_store).to have_key('currentSales')
      end
    end
    
    context 'when there is an error' do
      before do
        allow_any_instance_of(SalesService).to receive(:get_all_store_sales).and_raise(StandardError.new('Test error'))
      end
      
      it 'returns error response with 500 status' do
        get '/api/sales/getStoreSales'
        
        expect(response).to have_http_status(:internal_server_error)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('error')
        expect(json_response['error']).to eq('Test error')
      end
    end
  end
  
  describe 'GET /api/sales/getStoreSalesSorted' do
    context 'with default parameters' do
      it 'returns sorted sales data with default sort' do
        get '/api/sales/getStoreSalesSorted'
        
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('stores')
      end
    end
    
    context 'with sortBy parameter' do
      it 'sorts by storeName ascending' do
        get '/api/sales/getStoreSalesSorted', params: { sortBy: 'storeName', sortDirection: 'asc' }
        
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        stores = json_response['stores']
        
        expect(stores).to be_an(Array)
        # Verify sorting (first store should be alphabetically first)
        if stores.length > 1
          expect(stores[0]['storeName']).to be <= stores[1]['storeName']
        end
      end
      
      it 'sorts by currentSales descending' do
        get '/api/sales/getStoreSalesSorted', params: { sortBy: 'currentSales', sortDirection: 'desc' }
        
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        stores = json_response['stores']
        
        expect(stores).to be_an(Array)
        # Verify sorting (first store should have higher sales than second)
        if stores.length > 1
          expect(stores[0]['currentSales']).to be >= stores[1]['currentSales']
        end
      end
    end
    
    context 'with different sort fields' do
      it 'sorts by percentageChange' do
        get '/api/sales/getStoreSalesSorted', params: { sortBy: 'percentageChange', sortDirection: 'asc' }
        
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('stores')
      end
      
      it 'sorts by transactions' do
        get '/api/sales/getStoreSalesSorted', params: { sortBy: 'transactions', sortDirection: 'desc' }
        
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('stores')
      end
    end
    
    context 'when there is an error' do
      before do
        allow_any_instance_of(SalesService).to receive(:get_sorted_store_sales).and_raise(StandardError.new('Sort error'))
      end
      
      it 'returns error response with 500 status' do
        get '/api/sales/getStoreSalesSorted', params: { sortBy: 'storeName', sortDirection: 'asc' }
        
        expect(response).to have_http_status(:internal_server_error)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('error')
        expect(json_response['error']).to eq('Sort error')
      end
    end
  end
end

