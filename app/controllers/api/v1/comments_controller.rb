module Api
  module V1
    class CommentsController < ApplicationController
      before_action :set_comment, only: [:show, :update, :destroy]

      # GET /api/v1/comments
      def index
        @comments = Comment.includes(:user, :article).all
        render json: @comments.as_json(
          include: {
            user: { only: [:id, :name] },
            article: { only: [:id, :title] }
          }
        )
      end

      # GET /api/v1/comments/:id
      def show
        render json: @comment.as_json(
          include: {
            user: { only: [:id, :name, :email] },
            article: { only: [:id, :title] }
          }
        )
      end

      # POST /api/v1/comments
      def create
        @comment = Comment.new(comment_params)

        if @comment.save
          render json: @comment.as_json(
            include: {
              user: { only: [:id, :name] },
              article: { only: [:id, :title] }
            }
          ), status: :created
        else
          render json: { errors: @comment.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /api/v1/comments/:id
      def update
        if @comment.update(comment_params)
          render json: @comment.as_json(
            include: {
              user: { only: [:id, :name] },
              article: { only: [:id, :title] }
            }
          )
        else
          render json: { errors: @comment.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/comments/:id
      def destroy
        @comment.destroy
        head :no_content
      end

      private

      def set_comment
        @comment = Comment.includes(:user, :article).find(params[:id])
      end

      def comment_params
        params.require(:comment).permit(:content, :user_id, :article_id)
      end
    end
  end
end

