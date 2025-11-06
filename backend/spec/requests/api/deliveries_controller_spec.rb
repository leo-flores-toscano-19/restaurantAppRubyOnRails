require 'rails_helper'

RSpec.describe 'Api::DeliveriesController', type: :request do
  describe 'GET /api/deliveries/getStoreDeliveries' do
    context 'when request is successful' do
      it 'returns all store delivery data' do
        get '/api/deliveries/getStoreDeliveries'
        
        expect(response).to have_http_status(:success)
        expect(response.content_type).to include('application/json')
        
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('deliveries')
        expect(json_response['deliveries']).to be_an(Array)
      end
    end
    
    context 'when there is an error' do
      before do
        allow_any_instance_of(DeliveryService).to receive(:get_all_store_deliveries).and_raise(StandardError.new('Test error'))
      end
      
      it 'returns error response with 500 status' do
        get '/api/deliveries/getStoreDeliveries'
        
        expect(response).to have_http_status(:internal_server_error)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('error')
      end
    end
  end
  
  describe 'GET /api/deliveries/getStoreDeliveriesSorted' do
    context 'with sort parameters' do
      it 'returns sorted delivery data' do
        get '/api/deliveries/getStoreDeliveriesSorted', params: { sortBy: 'storeName', sortDirection: 'asc' }
        
        expect(response).to have_http_status(:success)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('deliveries')
      end
    end
  end
end

