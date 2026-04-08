class Product < ApplicationRecord
  # バリデーション
  validates :name, presence: true
end
