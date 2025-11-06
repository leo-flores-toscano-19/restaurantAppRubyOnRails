require 'rails_helper'

RSpec.describe Repositories::Json::SalesRepositoryJson, type: :repository do
  let(:repository) { described_class.new }
  let(:data_path) { Rails.root.join('lib', 'data', 'salesByStore.json') }
  
  describe '#initialize' do
    it 'sets the correct data path' do
      expect(repository.instance_variable_get(:@data_path)).to eq(data_path)
    end
  end
  
  describe '#get_all' do
    context 'when JSON file exists' do
      it 'returns parsed JSON data' do
        result = repository.get_all
        
        expect(result).to be_a(Hash)
        expect(result).to have_key('stores')
        expect(result['stores']).to be_an(Array)
      end
      
      it 'returns stores with required fields' do
        result = repository.get_all
        stores = result['stores']
        
        expect(stores).not_to be_empty
        
        first_store = stores.first
        expect(first_store).to have_key('storeName')
        expect(first_store).to have_key('currentSales')
        expect(first_store).to have_key('previousYearSales')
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
    
    context 'when JSON file is invalid' do
      before do
        allow(File).to receive(:read).and_return('invalid json')
      end
      
      it 'raises a JSON parse error' do
        expect { repository.get_all }.to raise_error(JSON::ParserError)
      end
    end
  end
  
  describe 'implements SalesRepository interface' do
    it 'includes the SalesRepository module' do
      expect(repository.class.included_modules).to include(Repositories::SalesRepository)
    end
    
    it 'implements get_all method' do
      expect(repository).to respond_to(:get_all)
    end
  end
end

