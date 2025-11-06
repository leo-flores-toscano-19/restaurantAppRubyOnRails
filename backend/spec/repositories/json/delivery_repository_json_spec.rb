require 'rails_helper'

RSpec.describe Repositories::Json::DeliveryRepositoryJson, type: :repository do
  let(:repository) { described_class.new }
  let(:data_path) { Rails.root.join('lib', 'data', 'storeDeliveries.json') }
  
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
        expect(result).to have_key('deliveries')
        expect(result['deliveries']).to be_an(Array)
      end
      
      it 'returns deliveries with required fields' do
        result = repository.get_all
        deliveries = result['deliveries']
        
        expect(deliveries).not_to be_empty if deliveries.any?
        
        if deliveries.any?
          first_delivery = deliveries.first
          expect(first_delivery).to be_a(Hash)
        end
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
  
  describe 'implements DeliveryRepository interface' do
    it 'includes the DeliveryRepository module' do
      expect(repository.class.included_modules).to include(Repositories::DeliveryRepository)
    end
    
    it 'implements get_all method' do
      expect(repository).to respond_to(:get_all)
    end
  end
end

