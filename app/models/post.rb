class Post < ApplicationRecord
  belongs_to :creator, class_name: "User"

  has_many :editors_posts
  has_many :editors, through: :editors_posts
end