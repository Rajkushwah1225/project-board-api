module AuthHelper
  def auth_headers(user)
    token = JsonWebToken.encode(user_id: user.id)

    {
      'Authorization' => "Bearer #{token}",
      'CONTENT_TYPE' => 'application/json',
      'ACCEPT' => 'application/json'
    }
  end
end
