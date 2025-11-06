# frozen_string_literal: true

module Admin
  class UserImportsController < Admin::BaseController
    def new
      @user_import = UserImport.new
    end

    def create
      @user_import = UserImport.new
      @user_import.file.attach(params[:user_import][:file])
      if @user_import.save
        UserImportJob.perform_later(@user_import.id, current_user.id)
        respond_to do |format|
          format.html { redirect_to admin_users_path, notice: 'User import was successfully scheduled.' }
          format.turbo_stream
        end
      else
        render :new, status: :unprocessable_entity
      end
    end
  end
end
