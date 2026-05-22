class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :require_login

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end
  helper_method :current_user

  def logged_in?
    !!current_user
  end
  

  private
  def require_login
    redirect_to login_path, alert: t('defaults.flash_message.require_login') unless logged_in?
  end

end


# current_user → ログイン中のユーザー情報を取得（User オブジェクトまたは nil）。||= で再検索を避けている
#logged_in? → current_user を使って、ログインしているか判定（true/false）!! で true/false に変換。
#require_login → logged_in? を使って、ログインしていなければリダイレクト

#redirect_to メソッドは、danger: や success: などのキーを 自動的に flash に入れてくれます
#だから、flash: { danger: ... } と書く必要はありません