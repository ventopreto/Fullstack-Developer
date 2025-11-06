# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'UserRegistrations', type: :feature do
  scenario 'User registers successfully' do
    visit new_user_registration_path

    fill_in 'Email', with: 'marty@mcFly.com'
    fill_in 'Full name', with: 'Marty McFly'
    fill_in 'Password', with: 'DeLorean'
    fill_in 'Password confirmation', with: 'DeLorean'
    click_button 'Sign up'

    expect(page).to have_content('Welcome! You have signed up successfully.')
  end
end
