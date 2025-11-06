# frozen_string_literal: true

class ProfilesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user

  def show
    authorize @user, policy_class: ProfilePolicy
  end

  def edit
    authorize @user, policy_class: ProfilePolicy
  end

  def update
    authorize @user, policy_class: ProfilePolicy
    if @user.update(user_params)
      redirect_to profile_path, notice: 'Profile was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    authorize @user, policy_class: ProfilePolicy
    @user.destroy
    redirect_to new_user_session_path, notice: 'Your account has been successfully deleted.'
  end

  private

  def set_user
    @user = current_user
  end

  def user_params
    params.require(:user).permit(:full_name, :email)
  end
end
