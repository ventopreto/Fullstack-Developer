# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Admin::Users', type: :request do
  let(:admin) { create(:user, role: :admin) }
  let(:user) { create(:user) }

  context 'when admin is authenticated' do
    before do
      sign_in admin
    end

    describe 'GET /admin/users' do
      it 'returns http success' do
        get admin_users_path
        expect(response).to have_http_status(:success)
      end
    end

    describe 'GET /admin/users/new' do
      it 'returns http success' do
        get new_admin_user_path
        expect(response).to have_http_status(:success)
      end
    end

    describe 'POST /admin/users' do
      context 'with valid parameters' do
        it 'creates a new user and redirects to the index page' do
          expect do
            post admin_users_path,
                 params: { user: { full_name: 'New User', email: 'new@example.com', password: 'password',
                                   password_confirmation: 'password' } }
          end.to change(User, :count).by(1)
          expect(response).to redirect_to(admin_users_path)
        end
      end

      context 'with invalid parameters' do
        it 'does not create a new user and renders the new template' do
          expect do
            post admin_users_path,
                 params: { user: { full_name: '', email: 'invalid', password: 'password',
                                   password_confirmation: 'password' } }
          end.not_to change(User, :count)
          expect(response).to have_http_status(:success)
        end
      end
    end

    describe 'GET /admin/users/:id/edit' do
      it 'returns http success' do
        get edit_admin_user_path(user)
        expect(response).to have_http_status(:success)
      end
    end

    describe 'PATCH /admin/users/:id' do
      context 'with valid parameters' do
        it 'updates the user and redirects to the index page' do
          patch admin_user_path(user), params: { user: { full_name: 'Updated Name' } }
          expect(response).to redirect_to(admin_users_path)
          user.reload
          expect(user.full_name).to eq('Updated Name')
        end
      end

      context 'with invalid parameters' do
        it 'does not update the user and renders the edit template' do
          patch admin_user_path(user), params: { user: { email: 'invalid' } }
          expect(response).to have_http_status(:success)
          user.reload
          expect(user.email).not_to eq('invalid')
        end
      end
    end

    describe 'DELETE /admin/users/:id' do
      it 'deletes the user and redirects to the index page' do
        delete admin_user_path(user)
        expect(response).to redirect_to(admin_users_path)
      end
    end

    describe 'PATCH /admin/users/:id/toggle_role' do
      it 'toggles the user role and redirects to the index page' do
        patch toggle_role_admin_user_path(user)
        expect(response).to redirect_to(admin_users_path)
        user.reload
        expect(user.admin?).to be(true)
      end
    end
  end

  context 'when user is not authenticated' do
    it 'redirects to the root path' do
      get admin_users_path
      expect(response).to redirect_to(root_path)
    end
  end

  context 'when user is not an admin' do
    before do
      sign_in user
    end

    it 'redirects to the root path' do
      get admin_users_path
      expect(response).to redirect_to(root_path)
    end
  end
end
