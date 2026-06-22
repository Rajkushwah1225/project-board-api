require 'rails_helper'

RSpec.describe 'Projects API', type: :request do
  let!(:user) { create(:user) }
  let!(:headers) { auth_headers(user) }

  describe 'GET /projects' do
    before do
      create_list(:project, 3, user: user)
    end

    it 'returns projects' do
      get '/api/v1/projects', headers: headers

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST /projects' do
    let(:params) do
      {
        project: {
          title: 'New Project',
          description: 'Description'
        }
      }
    end

    it 'creates project' do
      post '/api/v1/projects',
           params: params.to_json,
           headers: headers

      expect(response).to have_http_status(:created)
    end
  end
end
