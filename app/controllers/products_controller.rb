# ファイル名はスネークケースで、クラス名はキャメルケースで定義することでRailsがコードを自動的に読み込めるようになる。
class ProductsController < ApplicationController
  # set_productアクションをshow, edit, updateアクションの前に実行するように指定する。
  before_action :set_product, only: %i[ show edit update destroy ]

  def index
    # @でインスタンス変数を定義することで、対応するビューからも参照できるようになる。
    @products = Product.all
    # render json: { products: @products }, status: 200
  end

  # 中身が空のアクションは、対応するビューを表示するだけのアクションになる。
  def show
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    redirect_to products_path
  end

  private
    # privateにより以下のメソッドはコントローラー内でしか呼び出せない。
    def set_product
      @product = Product.find(params[:id])
    end

    def product_params
      params.expect(product: [ :name ])
    end
end
