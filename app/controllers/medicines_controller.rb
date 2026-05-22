class MedicinesController < ApplicationController
  
  
  def index
    @medicines = Medicine.all
  end

  def show
    @medicine = Medicine.find(params[:id])
  end
  # URLからid（例：3)を取得。そのidを使って、Medicineモデルから該当する1件のデータを検索。
  # 見つけたデータを @medicine に格納

  def new
    @medicine = Medicine.new
    # Medicine.new は、空の Medicine オブジェクトを作る
  end

  def create
    @medicine = Medicine.new(medicine_params)
    if @medicine.save
      redirect_to medicines_path, notice: "新規登録に成功しました"
      # 一覧ページへリダイレクト
    else
      flash.now[:alert] = "新規登録に失敗しました"
      render :new, status: :unprocessable_entity
    end
  end
  # Medicine.new(medicine_params) は、パラメータを渡して Medicine オブジェクトを作る。これはuser_idは設定されていない状態。以下①に変更。
  # redirect_to → 新しいページに移動する（入力内容が消える）
  # render → 同じページを再表示する（入力内容が残る）
  # redirect_to の時 → notice: や alert: をそのまま使える
  # render の時 → flash.now[:alert] を使う（または省略してもOK）

  #①belongs_to :user がある場合、Rails は デフォルトで user が必須 になります。↓
  # Medicine.new → current_user.medicines.build に変更。自動的に user_id が設定される ようになります！


  def edit
    @medicine = Medicine.find(params[:id])
  end

  def update
    @medicine = Medicine.find(params[:id])  # 既存のデータを探す
    if @medicine.update(medicine_params)
      redirect_to medicine_path(@medicine), notice: "更新に成功しました"
     # 詳細ページへリダイレクト
    else
      flash.now[:alert] = "更新に失敗しました"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @medicine = Medicine.find(params[:id])
    @medicine.destroy
    redirect_to medicines_path, notice: "削除しました"
  end

  private

  def medicine_params
    params.require(:medicine).permit(:medicine_name, :dosage, :dosage_time)
  end

end





#ローカル変数：コントローラーのアクション内でのみ有効
#インスタンス変数：コントローラーから ビューに渡すことができる
#複数のデータ を扱うから@medicinesと複数系。Medicine.all で取得されるデータは複数件だから。
