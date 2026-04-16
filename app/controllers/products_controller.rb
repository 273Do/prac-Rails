# ファイル名はスネークケースで、クラス名はキャメルケースで定義することでRailsがコードを自動的に読み込めるようになる。
class ProductsController < ApplicationController
  # set_productアクションをshow, edit, updateアクションの前に実行するように指定する。
  before_action :set_product, only: %i[ show edit update destroy ]

  # 認証なしのアクセスも許可
  allow_unauthenticated_access only: %i[ index show ]

  # API時にCSRF対策をスキップ
  skip_before_action :verify_authenticity_token

  def index
    # @でインスタンス変数を定義することで、対応するビューからも参照できるようになる。
    @products = Product.all
    # render json: { products: @products }, status: :ok
  end

  # 中身が空のアクションは、対応するビューを表示するだけのアクションになる。
  def show
    # render json: { product: @products }, status: :ok
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
      # render json: { product: @product }, status: :ok
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @product.update(product_params)
      render json: { product: @product }, status: :ok
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @product.destroy
    # redirect_to products_path
    render json: @product, status: :ok
    # head :ok # 200のみ返す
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
