class ArticlesController < ApplicationController
  def index
    scope = Article.includes(:user).order(created_at: :desc)
    scope = scope.where(user_id: params[:user_id]) if params[:user_id].present?

    render json: scope.as_json(
      only: %i[id title body user_id created_at updated_at],
      include: {
        user: { only: %i[id first_name last_name email] }
      }
    ), status: :ok
  end

  def show
    article = Article.includes(:user).find(params[:id])
    render json: article.as_json(
      only: %i[id title body user_id created_at updated_at],
      include: {
        user: { only: %i[id first_name last_name email] }
      }
    ), status: :ok
  end

  def create
    article = Article.new(article_params)

    if params[:user_id].present?
      article.user_id = params[:user_id]
    end

    if article.save
      render json: article.as_json(only: %i[id title body user_id created_at updated_at]), status: :created
    else
      render json: { error: "validation_error", details: article.errors.to_hash }, status: :unprocessable_entity
    end
  end

  def update
    article = Article.find(params[:id])
    if article.update(article_params)
      render json: article.as_json(only: %i[id title body user_id created_at updated_at]), status: :ok
    else
      render json: { error: "validation_error", details: article.errors.to_hash }, status: :unprocessable_entity
    end
  end

  def destroy
    article = Article.find(params[:id])
    article.destroy
    head :no_content
  end

  private

  def article_params
    params.require(:article).permit(:user_id, :title, :body)
  end
end

