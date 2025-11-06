# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Profile management', type: :feature do
  scenario 'User signs up, edits their profile, and deletes their account', js: true do
    visit root_path
    click_link 'Sign up'

    fill_in 'Full name', with: 'Test User'
    fill_in 'Email', with: 'test@example.com'
    fill_in 'Password', with: 'password'
    fill_in 'Password confirmation', with: 'password'
    click_button 'Sign up'

    expect(page).to have_content('My Profile')
    expect(page).to have_content('Test User')
    expect(page).to have_content('test@example.com')

    click_link 'Edit Profile'

    fill_in 'Full name', with: 'Updated User'
    click_button 'Update Profile'

    expect(page).to have_content('Profile was successfully updated.')
    expect(page).to have_content('Updated User')

    click_link 'Delete Account'
    page.accept_confirm

    expect(page).to have_content('Your account has been successfully deleted.')
    expect(page).to have_current_path(new_user_session_path)
  end

  scenario 'User is redirected to the login page when not logged in' do
    visit profile_path
    expect(page).to have_current_path(new_user_session_path)
  end
end
