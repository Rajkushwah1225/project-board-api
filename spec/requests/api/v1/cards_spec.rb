require 'rails_helper'

RSpec.describe 'Cards API', type: :request do
  let!(:user) { create(:user) }
  let!(:project) { create(:project, user: user) }
  let!(:board) { create(:board, project: project) }
  let!(:list) { create(:list, board: board) }

  let!(:headers) { auth_headers(user) }

  it 'creates card' do
    post "/api/v1/lists/#{list.id}/cards",
         params: {
           card: {
             title: 'Setup JWT',
             description: 'Authentication',
             list_id: list.id,
             assigned_user_id: user.id
           }
          }.to_json,
         headers: headers

    expect(response).to have_http_status(:created)
  end
end
