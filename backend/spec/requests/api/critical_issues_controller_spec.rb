require 'rails_helper'

RSpec.describe 'Api::CriticalIssuesController', type: :request do
  describe 'GET /api/criticalissues/getCriticalIssues' do
    context 'when request is successful' do
      it 'returns all critical issues data' do
        get '/api/criticalissues/getCriticalIssues'
        
        expect(response).to have_http_status(:success)
        expect(response.content_type).to include('application/json')
        
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('issues')
        expect(json_response['issues']).to be_an(Array)
      end
    end
    
    context 'when there is an error' do
      before do
        allow_any_instance_of(CriticalIssuesService).to receive(:get_all_critical_issues).and_raise(StandardError.new('Test error'))
      end
      
      it 'returns error response with 500 status' do
        get '/api/criticalissues/getCriticalIssues'
        
        expect(response).to have_http_status(:internal_server_error)
        json_response = JSON.parse(response.body)
        expect(json_response).to have_key('error')
      end
    end
  end
  
  describe 'GET /api/criticalissues/getCriticalIssuesSorted' do
    it 'returns sorted critical issues data' do
      get '/api/criticalissues/getCriticalIssuesSorted', params: { sortBy: 'storeName', sortDirection: 'asc' }
      
      expect(response).to have_http_status(:success)
      json_response = JSON.parse(response.body)
      expect(json_response).to have_key('issues')
    end
  end
end

