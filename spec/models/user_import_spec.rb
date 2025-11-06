require 'rails_helper'

RSpec.describe UserImport, type: :model do
  it { is_expected.to have_one_attached(:file) }
end
