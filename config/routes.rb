Rails.application.routes.draw do
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"
  get "/sentry-test", to: "sentry_test#index"

    namespace :api do
      namespace :v1 do
        post "/signup", to: "auth#signup"
        post "/login", to: "auth#login"
        post "/refresh", to: "auth#refresh"
        delete "/logout", to: "auth#logout"
        post "/webhooks", to: "webhooks#receive"

        resources :projects do
          resources :boards do
            resources :lists, shallow: true do
              resources :cards, shallow: true do
                member do
                  post :upload_files
                end
              end
            end
          end
        end
      end
    end
end
