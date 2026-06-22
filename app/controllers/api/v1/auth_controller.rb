module Api
  module V1
    class AuthController < ApplicationController
      skip_before_action :authenticate_user, only: %i[signup login refresh logout]

      def signup
        user = User.new(user_params)

        if user.save
          render_token_response(user, :created)
        else
          render_validation_errors(user)
        end
      end

      def login
        user = User.find_by(email: params[:email])

        if user&.authenticate(params[:password])
          render_token_response(user)
        else
          render_error("Invalid email or password", :unauthorized)
        end
      end

      def refresh
        refresh_token = RefreshToken.find_by_token(params[:refresh_token])

        if refresh_token&.active?
          refresh_token.revoke!
          access_token = JsonWebToken.encode(user_id: refresh_token.user.id)
          new_refresh_token = create_refresh_token(refresh_token.user)

          render json: {
            token: access_token,
            refresh_token: new_refresh_token
          }, status: :ok
        elsif params[:refresh_token].blank?
          render_error("Missing refresh token", :bad_request)
        else
          render_error("Invalid or expired refresh token", :unauthorized)
        end
      end

      def logout
        refresh_token = RefreshToken.find_by_token(params[:refresh_token])

        if params[:refresh_token].blank?
          render_error("Missing refresh token", :bad_request)
        elsif refresh_token&.active?
          refresh_token.revoke!
          render json: { message: "Logged out successfully" }, status: :ok
        else
          render_error("Invalid or expired refresh token", :unauthorized)
        end
      end

      private

      def create_refresh_token(user)
        token = RefreshToken.generate_token
        RefreshToken.create_for(user, token)
        token
      end

      def render_token_response(user, status = :ok)
        render json: {
          token: JsonWebToken.encode(user_id: user.id),
          refresh_token: create_refresh_token(user),
          user: UserSerializer.new(user)
        }, status: status
      end

      def user_params
        params.require(:user).permit(
          :name,
          :email,
          :password,
          :password_confirmation

        )
      end
    end
  end
end
