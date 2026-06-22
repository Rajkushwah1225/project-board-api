require 'swagger_helper'

RSpec.describe 'Authentication API', type: :request do
  path '/api/v1/signup' do
    post 'Create User' do
      tags 'Authentication'

      consumes 'application/json'
      produces 'application/json'

      parameter name: :user,
                in: :body,
                schema: {
                  type: :object,
                  properties: {
                    user: {
                      type: :object,
                      properties: {
                        name: { type: :string },
                        email: { type: :string },
                        password: { type: :string },
                        password_confirmation: { type: :string }
                      }
                    }
                  }
                }

      response '201', 'user created' do
        let(:user) do
          {
            user: {
              name: 'Raj',
              email: 'raj@test.com',
              password: 'password123',
              password_confirmation: 'password123'
            }
          }
        end

        run_test!
      end
    end
  end
end
