class CategoriesController < ApplicationController
  def index
    render json: Category.all
  end
  def create
    render json: Category.create!(params_create)
  end
  def params_create
    params.permit(:name)
  end
end
