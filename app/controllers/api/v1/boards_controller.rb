module Api
  module V1
    class BoardsController < ApplicationController
      before_action :set_project, only: %i[index create]
      before_action :set_board, only: %i[show update destroy]

      def index
        boards = @project.boards
                          .includes(:lists)
                          .page(params[:page])
                          .per(params[:per_page] || 10)

        render json: boards,
               each_serializer: BoardSerializer,
               meta: pagination_meta(boards)
      end

      def show
        render json: @board,
               serializer: BoardSerializer
      end

      def create
        board = @project.boards.build(board_params)

        if board.save
          render json: board,
                 serializer: BoardSerializer,
                 status: :created
        else
          render_validation_errors(board)
        end
      end

      def update
        if @board.update(board_params)
          render json: @board,
                 serializer: BoardSerializer
        else
          render_validation_errors(@board)
        end
      end

      def destroy
        @board.destroy

        render json: { message: "Board deleted successfully" }
      end

      private

      def set_project
        @project = current_user.projects.find(params[:project_id])
      end

      def set_board
        @board = current_user.boards.find(params[:id])
      end

      def board_params
        params.require(:board).permit(:name)
      end
    end
  end
end
