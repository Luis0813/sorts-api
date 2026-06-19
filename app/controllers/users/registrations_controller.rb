class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    if resource.persisted?
      Bag.create!(user_id: resource.id)
      render json: {
        message: "Usuario creado correctamente",
        user: resource,
        token: request.env["warden-jwt_auth.token"]
      }, status: :created
    else
      render json: {
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
