require 'rails_helper'

RSpec.describe Repositories::Json::CriticalIssuesRepositoryJson, type: :repository do
  let(:repository) { described_class.new }
  
  describe '#initialize' do
    it 'sets the correct data path' do
      data_path = Rails.root.join('lib', 'data', 'criticalIssues.json')
      expect(repository.instance_variable_get(:@data_path)).to eq(data_path)
    end
  end
  
  describe '#get_all' do
    context 'when JSON file exists' do
      it 'returns parsed JSON data' do
        result = repository.get_all
        
        expect(result).to be_a(Hash)
        expect(result).to have_key('issues')
        expect(result['issues']).to be_an(Array)
      end
    end
    
    context 'when JSON file does not exist' do
      before do
        allow(File).to receive(:read).and_raise(Errno::ENOENT.new('File not found'))
      end
      
      it 'raises an error' do
        expect { repository.get_all }.to raise_error(Errno::ENOENT)
      end
    end
  end
  
  describe 'implements CriticalIssuesRepository interface' do
    it 'includes the CriticalIssuesRepository module' do
      expect(repository.class.included_modules).to include(Repositories::CriticalIssuesRepository)
    end
    
    it 'implements get_all method' do
      expect(repository).to respond_to(:get_all)
    end
  end
end

