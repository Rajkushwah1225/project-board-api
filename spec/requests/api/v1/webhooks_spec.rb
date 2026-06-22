require 'rails_helper'

RSpec.describe 'Webhooks API', type: :request do
  describe 'POST /webhooks' do
    it 'accepts webhook payload without authentication' do
      post '/api/v1/webhooks', params: { event: 'test', data: { value: 123 } }.to_json,
           headers: { 'CONTENT_TYPE' => 'application/json' }

      expect(response).to have_http_status(:accepted)
      expect(JSON.parse(response.body)['message']).to eq('Webhook received')
    end

    it 'returns bad request when payload is missing' do
      post '/api/v1/webhooks', params: ''.to_json,
           headers: { 'CONTENT_TYPE' => 'application/json' }

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)['error']).to eq('Missing webhook payload')
    end
  end
end
