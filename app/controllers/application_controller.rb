# frozen_string_literal: true

class ApplicationController < ActionController::Base
  include Pundit::Authorization
  before_action :configure_permitted_parameters, if: :devise_controller?
  after_action :keep_flash_message, if: -> { request.get? && response.status == 302 }

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[full_name avatar_image])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[full_name avatar_image])
  end

  def after_sign_in_path_for(resource)
    if resource.admin?
      admin_dashboard_path
    else
      profile_path
    end
  end

  private

  def keep_flash_message
    flash.keep
  end
end
