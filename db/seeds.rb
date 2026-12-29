# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# ジャンルの初期データ
["お茶", "ジュース", "コーヒー", "炭酸"].each do |name|
  Genre.find_or_create_by!(name: name)
end

# テスト用ユーザーの作成
User.find_or_create_by!(email: "test@example.com") do |user|
  user.name = "テストユーザー"
  user.password = "password123"
  user.password_confirmation = "password123"
end