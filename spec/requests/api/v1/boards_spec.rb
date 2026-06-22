require 'rails_helper'

RSpec.describe 'Boards API', type: :request do
  let!(:user) { create(:user) }
  let!(:project) { create(:project, user: user) }
  let!(:headers) { auth_headers(user) }

  it 'creates board' do
    post "/api/v1/projects/#{project.id}/boards",
         params: {
           board: {
             name: 'Development',
             project_id: project.id
           }
          }.to_json,
         headers: headers

    expect(response).to have_http_status(:created)
  end
end
