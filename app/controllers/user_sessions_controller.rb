class UserSessionsController < ApplicationController
  skip_before_action :require_login, only: %i[new create]
  def new
  end
  #ログインフォームは特定のモデルに紐づいていません
  #ログインは 新しいデータを作成するわけではない
  #既存のユーザーが 認証情報を入力するだけ
  #だから、ビューでインスタンス変数を使用しないから定義する必要がない

  def create
    @user = login(params[:email], params[:password])
    if @user
      redirect_to medicines_path, notice: t('user_sessions.create.notice')
    else
      flash.now[:alert] = t('user_sessions.create.alert')
      render :new, status: :unprocessable_entity
    end
  end

  # User.find はidを使ってユーザーを探すだけ。引数は一つしかダメ。
  # だから、今回はemailとpassword二つの引数を渡すから　loginメソッド使用
  # ユーザーが入力した email と password が正しいか 確認してくれるのがloginメソッド
  # if @userで、ログインに成功したかどうかをチェックしています
  # render :newでログインフォームを表示するビューへ移動

  # alert: オプションは redirect_to でしか使えません
  # flash.now を使った書き方にする
  # status: :unprocessable_entity を追加することで、Turbo に「これはエラーレスポンスだよ」と伝えることができる

  def destroy
    logout
    redirect_to root_path, notice: t('user_sessions.destroy.notice')
  end


end
