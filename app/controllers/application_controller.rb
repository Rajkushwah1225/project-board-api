class ApplicationController < ActionController::API
  before_action :authenticate_user

  attr_reader :current_user

  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  private

  def authenticate_user
    header = request.headers["Authorization"].to_s
    token = parse_bearer_token(header)

    if token.present?
      begin
        decoded = JsonWebToken.decode(token)
        @current_user = User.find(decoded["user_id"])
      rescue JWT::ExpiredSignature
        render json: { error: "Expired token" }, status: :unauthorized
      rescue JWT::DecodeError, JWT::VerificationError, JWT::InvalidIssuerError, JWT::InvalidAudError
        render json: { error: "Invalid token" }, status: :unauthorized
      rescue ActiveRecord::RecordNotFound
        render json: { error: "Invalid user" }, status: :unauthorized
      end
    else
      render json: { error: "Missing token" }, status: :unauthorized
    end
  end

  def parse_bearer_token(header)
    return unless header.match?(/\ABearer\s+/i)

    header.split(" ", 2).last
  end

  def render_not_found
    render json: { error: "Record not found" }, status: :not_found
  end

  def render_error(message, status)
    render json: { error: message }, status: status
  end

  def render_validation_errors(resource, status: :unprocessable_entity)
    render json: { errors: resource.errors.full_messages }, status: status
  end

  def pagination_meta(scope)
    {
      current_page: scope.current_page,
      next_page: scope.next_page,
      prev_page: scope.prev_page,
      total_pages: scope.total_pages,
      total_count: scope.total_count,
      per_page: scope.limit_value
    }
  end
end
