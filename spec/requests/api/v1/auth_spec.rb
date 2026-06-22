require 'rails_helper'

RSpec.describe 'Authentication API', type: :request do
  describe 'POST /signup' do
    let(:params) do
      {
        user: {
          name: 'Raj',
          email: 'raj@test.com',
          password: 'password123',
          password_confirmation: 'password123'
        }
      }
    end

    it 'creates user successfully' do
      post '/api/v1/signup', params: params

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)).to have_key('token')
    end
  end

  describe 'POST /login' do
    let!(:user) { create(:user) }

    it 'logs in successfully' do
      post '/api/v1/login',
           params: {
             email: user.email,
             password: 'password123'
           }

      expect(response).to have_http_status(:ok)
    end

    it 'returns unauthorized for invalid credentials' do
      post '/api/v1/login',
           params: {
             email: user.email,
             password: 'wrongpassword'
           }

      expect(response).to have_http_status(:unauthorized)
      expect(JSON.parse(response.body)['error']).to eq('Invalid email or password')
    end
  end

  describe 'POST /refresh' do
    let!(:user) { create(:user) }
    let!(:refresh_token) do
      token = RefreshToken.generate_token
      RefreshToken.create_for(user, token)
      token
    end

    it 'refreshes the access token' do
      post '/api/v1/refresh', params: { refresh_token: refresh_token }

      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body['token']).to be_present
      expect(body['refresh_token']).to be_present
    end

    it 'returns unauthorized for an invalid refresh token' do
      post '/api/v1/refresh', params: { refresh_token: 'invalid-token' }

      expect(response).to have_http_status(:unauthorized)
      expect(JSON.parse(response.body)['error']).to eq('Invalid or expired refresh token')
    end

    it 'returns bad request for a missing refresh token' do
      post '/api/v1/refresh', params: {}

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)['error']).to eq('Missing refresh token')
    end

    it 'returns unauthorized for an expired refresh token' do
      expired_token = RefreshToken.generate_token
      refresh_record = RefreshToken.create_for(user, expired_token)
      refresh_record.update!(expires_at: 1.day.ago)

      post '/api/v1/refresh', params: { refresh_token: expired_token }

      expect(response).to have_http_status(:unauthorized)
      expect(JSON.parse(response.body)['error']).to eq('Invalid or expired refresh token')
    end
  end

  describe 'DELETE /logout' do
    let!(:user) { create(:user) }
    let!(:refresh_token) do
      token = RefreshToken.generate_token
      RefreshToken.create_for(user, token)
      token
    end

    it 'revokes the refresh token' do
      delete '/api/v1/logout', params: { refresh_token: refresh_token }

      expect(response).to have_http_status(:ok)
      refresh_record = RefreshToken.find_by_token(refresh_token)
      expect(refresh_record).to be_present
      expect(refresh_record.active?).to be false
    end

    it 'returns bad request for a missing refresh token' do
      delete '/api/v1/logout', params: {}

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)['error']).to eq('Missing refresh token')
    end

    it 'returns unauthorized for an invalid refresh token' do
      delete '/api/v1/logout', params: { refresh_token: 'invalid-token' }

      expect(response).to have_http_status(:unauthorized)
      expect(JSON.parse(response.body)['error']).to eq('Invalid or expired refresh token')
    end
  end
end
