# frozen_string_literal: true

require 'rails_helper'

RSpec.describe ApplicationPolicy, type: :policy do
  subject { described_class.new(user, record) }

  let(:user) { create(:user) }
  let(:record) { create(:user) }

  describe 'index?' do
    it 'denies access' do
      expect(subject.index?).to be_falsey
    end
  end

  describe 'show?' do
    it 'denies access' do
      expect(subject.show?).to be_falsey
    end
  end

  describe 'create?' do
    it 'denies access' do
      expect(subject.create?).to be_falsey
    end
  end

  describe 'new?' do
    it 'denies access' do
      expect(subject.new?).to be_falsey
    end
  end

  describe 'update?' do
    it 'denies access' do
      expect(subject.update?).to be_falsey
    end
  end

  describe 'edit?' do
    it 'denies access' do
      expect(subject.edit?).to be_falsey
    end
  end

  describe 'destroy?' do
    it 'denies access' do
      expect(subject.destroy?).to be_falsey
    end
  end

  describe 'Scope' do
    it 'raises a NoMethodError' do
      expect { described_class::Scope.new(user, record).resolve }.to raise_error(NoMethodError)
    end
  end
end