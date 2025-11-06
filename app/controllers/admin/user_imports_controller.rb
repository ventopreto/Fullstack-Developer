class Admin::UserImportsController < Admin::BaseController
  def new
  end

  def create
    file = params[:file]
    file_path = Rails.root.join('tmp', file.original_filename)
    File.open(file_path, 'wb') do |f|
      f.write(file.read)
    end
    UserImportJob.perform_later(file_path.to_s)
    redirect_to admin_users_path, notice: 'User import has been started.'
  end
end
