# frozen_string_literal: true

module Admin
  class UserImportsController < Admin::BaseController
    def new; end

    def create
      file = params[:file]
      file_path = file.path
      UserImportJob.perform_later(file_path, current_user.id)
      redirect_to admin_users_path, notice: 'User import has been started.'
    end
  end
end
