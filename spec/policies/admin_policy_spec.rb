# frozen_string_literal: true

require 'rails_helper'

RSpec.describe AdminPolicy, type: :policy do
  subject(:policy) { described_class.new(user, nil) }

  describe '#access?' do
    context 'when the user is an admin' do
      let(:user) { build(:user, role: :admin) }

      it 'returns true' do
        expect(policy.access?).to be true
      end
    end

    context 'when the user is a regular user' do
      let(:user) { build(:user, role: :user) }

      it 'returns false' do
        expect(policy.access?).to be false
      end
    end

    context 'when there is no user' do
      let(:user) { nil }

      it 'returns false' do
        expect(policy.access?).to be false
      end
    end
  end
end
