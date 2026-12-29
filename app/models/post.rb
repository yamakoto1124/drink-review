class Post < ApplicationRecord
  belongs_to :user
  belongs_to :genre

  validates :title, presence: true
  validates :body, presence: true
  validates :sweetness, presence: true, inclusion: { in: 1..5 }
end
