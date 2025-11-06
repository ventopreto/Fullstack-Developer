# frozen_string_literal: true

require 'rails_helper'

RSpec.describe ProfilePolicy, type: :policy do
  subject(:policy) { described_class.new(user, profile) }

  let(:profile) { build(:user) }

  describe '#show?' do
    context 'when the user is the same as the profile' do
      let(:user) { profile }

      it 'returns true' do
        expect(policy.show?).to be true
      end
    end

    context 'when the user is different from the profile' do
      let(:user) { build(:user) }

      it 'returns false' do
        expect(policy.show?).to be false
      end
    end
  end

  describe '#edit?' do
    context 'when the user owns the profile' do
      let(:user) { profile }

      it 'returns true' do
        expect(policy.edit?).to be true
      end
    end

    context 'when the user does not own the profile' do
      let(:user) { build(:user) }

      it 'returns false' do
        expect(policy.edit?).to be false
      end
    end
  end

  describe '#update?' do
    context 'when the user owns the profile' do
      let(:user) { profile }

      it 'returns true' do
        expect(policy.update?).to be true
      end
    end

    context 'when the user does not own the profile' do
      let(:user) { build(:user) }

      it 'returns false' do
        expect(policy.update?).to be false
      end
    end
  end

  describe '#destroy?' do
    context 'when the user owns the profile' do
      let(:user) { profile }

      it 'returns true' do
        expect(policy.destroy?).to be true
      end
    end

    context 'when the user does not own the profile' do
      let(:user) { build(:user) }

      it 'returns false' do
        expect(policy.destroy?).to be false
      end
    end
  end
end
