module Api
  module V1
    class ListsController < ApplicationController
      before_action :set_board, only: %i[index create]
      before_action :set_list, only: %i[show update destroy]

      def index
        lists = @board.lists
                       .includes(:cards)
                       .page(params[:page])
                       .per(params[:per_page] || 10)

        render json: lists,
               each_serializer: ListSerializer,
               meta: pagination_meta(lists)
      end

      def show
        render json: @list,
               serializer: ListSerializer
      end

      def create
        list = @board.lists.build(list_params)

        if list.save
          render json: list,
                 serializer: ListSerializer,
                 status: :created
        else
          render_validation_errors(list)
        end
      end

      def update
        if @list.update(list_params)
          render json: @list,
                 serializer: ListSerializer
        else
          render_validation_errors(@list)
        end
      end

      def destroy
        @list.destroy

        render json: { message: "List deleted successfully" }
      end

      private

      def set_board
        @board = current_user.boards.find(params[:board_id])
      end

      def set_list
        @list = current_user.lists.find(params[:id])
      end

      def list_params
        params.require(:list).permit(:title, :position)
      end
    end
  end
end
