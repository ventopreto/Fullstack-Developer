# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Admin::Dashboards', type: :request do
  let(:admin) { create(:user, role: :admin) }
  let(:user) { create(:user) }

  context 'when admin is authenticated' do
    before do
      sign_in admin
    end

    describe 'GET /admin/dashboard' do
      it 'returns http success' do
        get admin_dashboard_path
        expect(response).to have_http_status(:success)
      end
    end
  end

  context 'when user is not authenticated' do
    it 'redirects to the root path' do
      get admin_dashboard_path
      expect(response).to redirect_to(root_path)
    end
  end

  context 'when user is not an admin' do
    before do
      sign_in user
    end

    it 'redirects to the root path' do
      get admin_dashboard_path
      expect(response).to redirect_to(root_path)
    end
  end
end
