class ChangeUserIdNullInMedicines < ActiveRecord::Migration[7.2]
  def change
    change_column_null :medicines, :user_id, true
  end
end

#ログイン機能をまだ実装していないから、作成するまでuser_idのNULLを許可するためのファイル
#change_column_null は、カラムの NULL 制約を変更するメソッドです
#:medicines はテーブル名
#:user_id はカラム名
#true は「NULL を許可する」という意味です