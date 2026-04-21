class UsersController < ApplicationController
  def index
    users = User.order(created_at: :desc)
    render json: users.as_json(only: %i[id first_name last_name email created_at updated_at]), status: :ok
  end

  def show
    user = User.find(params[:id])
    render json: user.as_json(
      only: %i[id first_name last_name email created_at updated_at],
      include: {
        articles: {
          only: %i[id title body user_id created_at updated_at]
        }
      }
    ), status: :ok
  end

  def create
    user = User.new(user_params)
    if user.save
      render json: user.as_json(only: %i[id first_name last_name email created_at updated_at]), status: :created
    else
      render json: { error: "validation_error", details: user.errors.to_hash }, status: :unprocessable_entity
    end
  end

  def update
    user = User.find(params[:id])
    if user.update(user_params)
      render json: user.as_json(only: %i[id first_name last_name email created_at updated_at]), status: :ok
    else
      render json: { error: "validation_error", details: user.errors.to_hash }, status: :unprocessable_entity
    end
  end

  def destroy
    user = User.find(params[:id])
    user.destroy
    head :no_content
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email)
  end
end

