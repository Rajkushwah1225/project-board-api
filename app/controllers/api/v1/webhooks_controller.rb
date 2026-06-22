module Api
  module V1
    class WebhooksController < ApplicationController
      skip_before_action :authenticate_user

      def receive
        payload = params.except(:controller, :action, :format).to_unsafe_h
        payload = JSON.parse(request.raw_post) if payload.blank? && request.raw_post.present?

        if payload.blank?
          render json: { error: "Missing webhook payload" }, status: :bad_request
          return
        end

        Rails.logger.info("Webhook received: #{payload}")

        render json: { message: "Webhook received" }, status: :accepted
      end
    end
  end
end
