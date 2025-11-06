# frozen_string_literal: true

module Admin
  class BaseController < ApplicationController
    before_action :authenticate_admin!

    rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

    private

    def authenticate_admin!
      authorize :admin, :access?
    end

    def user_not_authorized
      flash[:alert] = 'You are not authorized to perform this action.'
      redirect_to(root_path)
    end
  end
end
