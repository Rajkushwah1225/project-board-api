class JsonWebToken
  SECRET_KEY = Rails.application.secret_key_base
  EXPIRATION = 24.hours
  ISSUER = "project_board_api"
  AUDIENCE = "project_board_api_client"

  def self.encode(payload, exp = EXPIRATION.from_now)
    payload[:exp] = exp.to_i
    payload[:iss] = ISSUER
    payload[:aud] = AUDIENCE
    JWT.encode(payload, SECRET_KEY, "HS256")
  end

  def self.decode(token)
    JWT.decode(
      token,
      SECRET_KEY,
      true,
      algorithm: "HS256",
      iss: ISSUER,
      verify_iss: true,
      aud: AUDIENCE,
      verify_aud: true
    )[0]
  end
end
