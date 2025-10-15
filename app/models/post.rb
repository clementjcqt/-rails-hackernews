class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  validates :title, presence: true
  # validates :url, presence: true (ne fonctionne pas pour certains posts)
  validates :score, presence: true
end
