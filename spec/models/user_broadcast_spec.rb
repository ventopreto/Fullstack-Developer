# frozen_string_literal: true

require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'callbacks' do
    it 'broadcasts user stats after create' do
      expect { create(:user) }.to have_broadcasted_to('dashboard_channel')
    end

    it 'broadcasts user stats after update' do
      user = create(:user)
      expect { user.update(full_name: 'New Name') }.to have_broadcasted_to('dashboard_channel')
    end

    it 'broadcasts user stats after destroy' do
      user = create(:user)
      expect { user.destroy }.to have_broadcasted_to('dashboard_channel')
    end
  end
end
