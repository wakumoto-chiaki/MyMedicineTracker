class StaticPagesController < ApplicationController
  skip_before_action :require_login, only: %i[top]
  def top; end

end
 #RUNTEQでは Rubocop というコードチェックツールを使っています
 #Rubocopは、コードの書き方に一定のルールを設けて、読みやすく統一されたコードを保つためのツールです
 #何も処理をしないアクションは1行で書くことで、コードがスッキリして読みやすくなります