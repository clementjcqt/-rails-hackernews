require 'json'
require 'open-uri'
require 'faker'

Post.destroy_all
User.destroy_all

URL = "https://hacker-news.firebaseio.com/v0/topstories.json"
posts_to_parse = URI.parse(URL).read
posts_parsed = JSON.parse(posts_to_parse)

posts_ids = posts_parsed.slice(0, 30)

posts_ids.each do |post|
  url = "https://hacker-news.firebaseio.com/v0/item/#{post}.json"
  post_serialized = URI.parse(url).read
  post = JSON.parse(post_serialized)
  user = User.create!(
    username: post["by"],
    password: Faker::Internet.password(min_length: 6),
    email: Faker::Internet.email
  )
  Post.create!(
    title: post["title"],
    url: post["url"],
    score: post["score"],
    user: user
  )
  p Post.last
end
