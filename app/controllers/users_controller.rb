class UsersController < ApplicationController
  skip_before_action :require_login, only: %i[new create]
  def new
    @user = User.new
  end
  #ビューでform_with などのフォームヘルパーを使う際にインスタンス変数が必要となるためここで定義する
  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to root_path, notice: t('users_controller.create.notice')
    else
      flash.now[:alert] = t('users_controller.create.alert')
      render :new, status: :unprocessable_entity
    end
  end

  private
  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation)
  end


end
