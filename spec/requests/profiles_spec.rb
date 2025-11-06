# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Profiles', type: :request do
  let(:user) { create(:user) }

  context 'when user is authenticated' do
    before do
      sign_in user
    end

    describe 'GET /profile' do
      it 'returns http success' do
        get profile_path
        expect(response).to have_http_status(:success)
      end
    end

    describe 'GET /profile/edit' do
      it 'returns http success' do
        get edit_profile_path
        expect(response).to have_http_status(:success)
      end
    end

    describe 'PATCH /profile' do
      context 'with valid parameters' do
        it 'updates the user and redirects to the profile page' do
          patch profile_path, params: { user: { full_name: 'New Name' } }
          expect(response).to redirect_to(profile_path)
          user.reload
          expect(user.full_name).to eq('New Name')
        end
      end

      context 'with invalid parameters' do
        it 'does not update the user and renders the edit template' do
          patch profile_path, params: { user: { email: '' } }
          expect(response).to have_http_status(:success)
          user.reload
          expect(user.email).not_to eq('')
        end
      end
    end

    describe 'DELETE /profile' do
      it 'deletes the user and redirects to the root page' do
        expect { delete profile_path }.to change(User, :count).by(-1)
        expect(response).to redirect_to(root_path)
      end
    end
  end

  context 'when user is not authenticated' do
    describe 'GET /profile' do
      it 'redirects to the sign in page' do
        get profile_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    describe 'GET /profile/edit' do
      it 'redirects to the sign in page' do
        get edit_profile_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    describe 'PATCH /profile' do
      it 'redirects to the sign in page' do
        patch profile_path, params: { user: { full_name: 'New Name' } }
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    describe 'DELETE /profile' do
      it 'redirects to the sign in page' do
        delete profile_path
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
