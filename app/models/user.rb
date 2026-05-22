class User < ApplicationRecord
  authenticates_with_sorcery!
  #has_secure_password
  has_many :medicines
  validates :first_name,presence: true, length: { maximum: 255}
  validates :last_name,presence: true, length: { maximum: 255 }
  validates :email, presence: true, uniqueness: true
  validates :password, confirmation: true, length: { minimum: 3 }, if: -> { new_record? || changes[:crypted_password]}
  validates :password_confirmation, presence: true, if: -> { new_record? || changes[:crypted_password] }

  #has_secure_password
  #↑これがあると、password と password_confirmation が使えるようになる
  #if: -> { new_record? || changes[:password_digest] } は、どんな時にパスワードのバリデーションを実行するか を制御しています
  #新規レコード作成もしくはpassword_digestカラムが更新される時のみ適用
  
  #has_secure_password → password_digest カラムを使う
  #authenticates_with_sorcery! → crypted_password カラム

  #has_secure_password を User モデルに記述すると、Rails が自動的に password と password_confirmation という 仮想的な属性 を提供してくれます
  #これらは DB のカラムではなく、一時的に値を保持するための属性 です


end
