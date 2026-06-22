class User < ApplicationRecord
  has_secure_password

  has_many :projects, dependent: :destroy
  has_many :boards, through: :projects
  has_many :lists, through: :boards
  has_many :cards, through: :lists
  has_many :refresh_tokens, dependent: :destroy

  has_many :assigned_cards,
           class_name: "Card",
           foreign_key: :assigned_user_id

  validates :name, presence: true
  validates :email,
            presence: true,
            uniqueness: { case_sensitive: false },
            format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { password.present? }
end


#     "token": "eyJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoxLCJleHAiOjE3ODE0MjQ4NTIsImlzcyI6InByb2plY3RfYm9hcmRfYXBpIiwiYXVkIjoicHJvamVjdF9ib2FyZF9hcGlfY2xpZW50In0.9lInVjcbFEJaXGdDGrC3xr6VWJqXbvyhjOAgjTlBJhg",
#     "refresh_token": "4eddaa5b612231be76867660ae70d58ea69565305f75d0ffcd65d938767d1cac1f4d2ddbb6198b89e9e9c231a574ab8e72ebee02c8552ffe4ef04c9c192fd9a6",
#     "user": {
#         "id": 1,
#         "name": "Alice",
#         "email": "alice@example.com"
#     }
# }
