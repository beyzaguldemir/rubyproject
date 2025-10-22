module Api
  module V1
    class ArticlesController < ApplicationController
      before_action :set_article, only: [:show, :update, :destroy]

      # GET /api/v1/articles
      def index
        @articles = Article.includes(:user, :category, :tags).all
        render json: @articles.as_json(
          include: {
            user: { only: [:id, :name, :email] },
            category: { only: [:id, :name] },
            tags: { only: [:id, :name] }
          }
        )
      end

      # GET /api/v1/articles/:id
      def show
        render json: @article.as_json(
          include: {
            user: { only: [:id, :name, :email] },
            category: { only: [:id, :name] },
            tags: { only: [:id, :name] },
            comments: {
              include: {
                user: { only: [:id, :name] }
              }
            }
          }
        )
      end

      # POST /api/v1/articles
      def create
        @article = Article.new(article_params)

        if @article.save
          # Add tags if provided
          if params[:article][:tag_ids].present?
            @article.tag_ids = params[:article][:tag_ids]
          end

          render json: @article.as_json(
            include: {
              user: { only: [:id, :name] },
              category: { only: [:id, :name] },
              tags: { only: [:id, :name] }
            }
          ), status: :created
        else
          render json: { errors: @article.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /api/v1/articles/:id
      def update
        if @article.update(article_params)
          # Update tags if provided
          if params[:article][:tag_ids].present?
            @article.tag_ids = params[:article][:tag_ids]
          end

          render json: @article.as_json(
            include: {
              user: { only: [:id, :name] },
              category: { only: [:id, :name] },
              tags: { only: [:id, :name] }
            }
          )
        else
          render json: { errors: @article.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/articles/:id
      def destroy
        @article.destroy
        head :no_content
      end

      private

      def set_article
        @article = Article.includes(:user, :category, :tags, :comments).find(params[:id])
      end

      def article_params
        params.require(:article).permit(:title, :content, :user_id, :category_id)
      end
    end
  end
end

