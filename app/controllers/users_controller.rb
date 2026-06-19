class UsersController < ApplicationController
  before_action :authenticate_user!
  def verify
    render json: current_user, status: :ok
  end
end
