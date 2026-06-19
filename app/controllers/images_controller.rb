# frozen_string_literal: true

class ImagesController < ApplicationController
  before_action :authenticate_user!

  def create
    @image = Image.new(image_params)

    if @image.save
      render json: {
        url: @image.url,
        image_id: @image.id
      }, status: :created
    else
      render json: { errors: @image.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @image = Image.find(params[:id])
    @image.destroy
    render json: { message: "Imagen eliminada correctamente" }
  end

  private

  def image_params
    params.require(:image).permit(:product_id, :color_id, :url)
  end
end
