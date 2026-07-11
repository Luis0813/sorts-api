class AppConfigsController < ApplicationController
  before_action :authenticate_user!, only: [:update]
  before_action :ensure_admin!, only: [:update]

  # GET /app_config
  # Cualquiera (incluso visitantes) puede ver la apariencia de la tienda.
  # Retorna la primera configuración encontrada o los valores por defecto.
  def show
    config = AppConfig.first || AppConfig.default_config
    render json: config, status: :ok
  end

  # PUT /app_config
  # Solo los administradores pueden cambiar la apariencia global de la tienda.
  def update
    # Buscamos la configuración existente o la creamos para el usuario actual (Admin)
    config = current_user.app_config || current_user.build_app_config

    if config.update(app_config_params)
      render json: config, status: :ok
    else
      render json: { errors: config.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def ensure_admin!
    unless current_user.Admin?
      render json: { error: "Acceso no autorizado. Se requieren permisos de administrador." }, status: :forbidden
    end
  end

  def app_config_params
    params.require(:app_config).permit(
      :primary_color,
      :secondary_color,
      :background_color,
      :font_color,
      :secondary_font_color,
      :button_bg_color,
      :button_font_color,
      :button_style,
      :header_color,
      :footer_color,
      :footer_font_color,
      :logo
    )
  end
end
