class SectionsController < ApplicationController
  def index
    render json: Section.all, status: :ok
  end
  def create
    render json: Section.create!(params_create)
  end
  def params_create
    params.permit(:name, :description)
  end
end
