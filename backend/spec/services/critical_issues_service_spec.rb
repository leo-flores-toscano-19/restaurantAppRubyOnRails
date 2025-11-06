require 'rails_helper'

RSpec.describe CriticalIssuesService, type: :service do
  let(:mock_repository) { instance_double(Repositories::Json::CriticalIssuesRepositoryJson) }
  let(:service) { described_class.new(mock_repository) }
  
  let(:sample_data) do
    {
      'issues' => [
        { 'id' => 1, 'severity' => 'high', 'storeName' => 'Store A' },
        { 'id' => 2, 'severity' => 'medium', 'storeName' => 'Store B' },
        { 'id' => 3, 'severity' => 'low', 'storeName' => 'Store C' }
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
        expect(service_without_repo.instance_variable_get(:@repository)).to be_a(Repositories::Json::CriticalIssuesRepositoryJson)
      end
    end
  end
  
  describe '#get_all_critical_issues' do
    it 'returns all critical issues from repository' do
      allow(mock_repository).to receive(:get_all).and_return(sample_data)
      
      result = service.get_all_critical_issues
      
      expect(result).to eq(sample_data)
      expect(mock_repository).to have_received(:get_all)
    end
  end
  
  describe '#get_sorted_critical_issues' do
    before do
      allow(mock_repository).to receive(:get_all).and_return(sample_data)
    end
    
    context 'when sorting by storeName ascending' do
      it 'sorts issues alphabetically by store name' do
        result = service.get_sorted_critical_issues('storeName', 'asc')
        issues = result['issues']
        
        expect(issues[0]['storeName']).to eq('Store A')
        expect(issues[1]['storeName']).to eq('Store B')
        expect(issues[2]['storeName']).to eq('Store C')
      end
    end
  end
end

