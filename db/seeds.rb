# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Post.find_or_create_by!(title: "Hello, Lexxy") do |post|
  post.body = <<~HTML
    <h3>Rich text with Lexxy</h3>
    <p>This post is stored with <strong>Action Text</strong> and edited with <em>Lexxy</em>.</p>
    <ul><li>Real paragraphs</li><li>Markdown shortcuts</li><li>Code blocks</li></ul>
  HTML
end
