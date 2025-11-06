# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'UserLogins', type: :feature do
  let(:user) { create(:user) }

  it 'Admin user logs in successfully and redirects to admin dashboard' do
    admin_user = create(:user, :admin)
    visit new_user_session_path

    fill_in 'Email', with: admin_user.email
    fill_in 'Password', with: admin_user.password

    click_button 'Log in'

    expect(page).to have_current_path(admin_dashboard_path)
    expect(page).to have_content('Signed in successfully.')
  end

  it 'User logs in successfully' do
    visit new_user_session_path

    fill_in 'Email', with: user.email
    fill_in 'Password', with: user.password

    click_button 'Log in'

    expect(page).to have_content('Signed in successfully.')
  end

  it 'User does not logs in successfully' do
    visit new_user_session_path

    fill_in 'Email', with: user.email
    fill_in 'Password', with: 'wrong password'

    click_button 'Log in'

    expect(page).to have_content('Invalid Email or password.')
  end

  it 'User loggout successfully' do
    visit new_user_session_path

    fill_in 'Email', with: user.email
    fill_in 'Password', with: user.password

    click_button 'Log in'
    click_button 'Sair'

    expect(page).to have_content('Signed out successfully.')
  end
end
