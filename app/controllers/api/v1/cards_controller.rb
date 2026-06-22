module Api
  module V1
    class CardsController < ApplicationController
      ALLOWED_CONTENT_TYPES = %w[image/png image/jpg image/jpeg application/pdf].freeze
      MAX_UPLOAD_SIZE = 10.megabytes

      before_action :set_list, only: %i[index create]
      before_action :set_card, only: %i[show update destroy upload_files]

      def index
        cards = @list.cards
                      .includes(:assigned_user)
                      .page(params[:page])
                      .per(params[:per_page] || 10)

        render json: cards,
               each_serializer: CardSerializer,
               meta: pagination_meta(cards)
      end

      def show
        render json: @card,
               serializer: CardSerializer
      end

      def create
        card = @list.cards.build(card_params)
        card.assigned_user ||= current_user

        if card.save
          render json: card,
                 serializer: CardSerializer,
                 status: :created
        else
          render_validation_errors(card)
        end
      end

      def update
        if @card.update(card_params)
          render json: @card,
                 serializer: CardSerializer
        else
          render_validation_errors(@card)
        end
      end

      def destroy
        @card.destroy

        render json: { message: "Card deleted successfully" }
      end

      def upload_files
        files = Array(params[:files])

        if files.empty?
          render json: { error: "No files provided" }, status: :bad_request
          return
        end

        invalid_file = files.find do |file|
          !file.respond_to?(:content_type) ||
            !ALLOWED_CONTENT_TYPES.include?(file.content_type) ||
            file.size > MAX_UPLOAD_SIZE
        end

        if invalid_file
          render json: { errors: [ "Files must be JPG, PNG, or PDF and under 10MB each" ] }, status: :unprocessable_entity
          return
        end

        @card.files.attach(files)

        render json: { message: "Files uploaded successfully" }
      end

      private

      def set_list
        @list = current_user.lists.find(params[:list_id])
      end

      def set_card
        @card = current_user.cards.find(params[:id])
      end

      def card_params
        params.require(:card).permit(
          :title,
          :description,
          :due_date,
          :position,
          :assigned_user_id
        )
      end
    end
  end
end
