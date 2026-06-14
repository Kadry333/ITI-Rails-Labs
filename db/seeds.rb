# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

user = User.create!(
  name: "Karim",
  email: "karim@test2.com",
  dob: Date.new(2000, 1, 1),
  phone_number: "01000000000",
  address: "Mansoura"
)

editor1 = Editor.create!(
  name: "Editor One",
  email: "editor1@test.com"
)

editor2 = Editor.create!(
  name: "Editor Two",
  email: "editor2@test.com"
)

post = Post.create!(
  title: "First Post",
  content: "Hello Rails",
  creator: user
)

EditorsPost.create!(post: post, editor: editor1)
EditorsPost.create!(post: post, editor: editor2)
