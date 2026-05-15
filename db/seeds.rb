Article.destroy_all

200.times do |i|
  Article.create!(
    title: "Article #{i + 1}",
    content: "This is the content for article #{i + 1}. It is a simple fake article generated for testing infinite scroll with Rails, Turbo, and Tailwind CSS.",
    image_url: "https://picsum.photos/seed/article-#{i + 1}/800/500"
  )
end

puts "Created #{Article.count} articles"