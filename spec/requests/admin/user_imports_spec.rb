# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Admin::UserImports', type: :request do
  let(:admin_user) { create(:user, role: :admin) }

  before do
    sign_in admin_user
  end

  describe 'GET /new' do
    it 'returns http success' do
      get new_admin_user_import_path
      expect(response).to have_http_status(:success)
    end
  end

  describe 'POST /create' do
    context 'with a valid CSV file' do
      let(:csv_file) do
        Rack::Test::UploadedFile.new(
          Tempfile.new(['users', '.csv']).tap do |file|
            CSV.open(file, 'w') do |csv|
              csv << %w[full_name email password]
              csv << ['John Doe', 'john.doe@example.com', 'password']
            end
            file.rewind
          end,
          'text/csv'
        )
      end

      it 'creates a new UserImport record' do
        expect do
          post admin_user_imports_path, params: { user_import: { file: csv_file } }
        end.to change(UserImport, :count).by(1)
      end

      it 'enqueues a UserImportJob' do
        expect do
          post admin_user_imports_path, params: { user_import: { file: csv_file } }
        end.to have_enqueued_job(UserImportJob)
      end

      it 'redirects to admin_users_path' do
        post admin_user_imports_path, params: { user_import: { file: csv_file } }
        expect(response).to redirect_to(admin_users_path)
      end
    end

    context 'with an invalid file' do
      let(:invalid_file) do
        Rack::Test::UploadedFile.new(
          Tempfile.new(['users', '.txt']).tap do |file|
            file.write('invalid content')
            file.rewind
          end,
          'text/plain'
        )
      end

      it 'does not create a new UserImport record' do
        expect do
          post admin_user_imports_path, params: { user_import: { file: invalid_file } }
        end.not_to change(UserImport, :count)
      end

      it 'renders the new template with unprocessable_entity status' do
        post admin_user_imports_path, params: { user_import: { file: invalid_file } }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end
end
