require 'rails_helper'

RSpec.describe 'Lists API', type: :request do
  let!(:user) { create(:user) }
  let!(:project) { create(:project, user: user) }
  let!(:board) { create(:board, project: project) }
  let!(:headers) { auth_headers(user) }

  it 'creates list' do
    post "/api/v1/boards/#{board.id}/lists",
         params: {
           list: {
             title: 'Todo',
             position: 1,
             board_id: board.id
           }
          }.to_json,
         headers: headers

    expect(response).to have_http_status(:created)
  end
end
