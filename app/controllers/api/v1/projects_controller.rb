module Api
  module V1
    class ProjectsController < ApplicationController
      before_action :set_project, only: %i[show update destroy]

      def index
        projects = current_user.projects
                               .includes(:boards)
                               .page(params[:page])
                               .per(params[:per_page] || 10)

        render json: projects,
               each_serializer: ProjectSerializer,
               meta: pagination_meta(projects)
      end

      def show
        render json: @project,
               serializer: ProjectSerializer
      end

      def create
        project = current_user.projects.build(project_params)

        if project.save
          render json: project,
                 serializer: ProjectSerializer,
                 status: :created
        else
          render_validation_errors(project)
        end
      end

      def update
        if @project.update(project_params)
          render json: @project,
                 serializer: ProjectSerializer
        else
          render_validation_errors(@project)
        end
      end

      def destroy
        @project.destroy

        render json: { message: "Project deleted successfully" }
      end

      private

      def set_project
        @project = current_user.projects.find(params[:id])
      end

      def project_params
        params.require(:project)
              .permit(:title, :description)
      end
    end
  end
end
