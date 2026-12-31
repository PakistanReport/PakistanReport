# Pakistan Report's approved author credit applies to the complete archive
# and all future posts in the Economy, Business and Technology desks.
# Other categories retain their existing author values.
module Jekyll
  class PrHistoricalAuthorCredit < Generator
    safe true
    priority :highest

    KAMRAN_BEATS = %w[economy business technology].freeze

    def generate(site)
      profile = site.data.fetch("pr_kamran")
      author = profile.fetch("name")
      counts = Hash.new(0)

      site.posts.docs.each do |post|
        category = post.data["category"].to_s.strip.downcase
        if category.empty?
          category = Array(post.data["categories"]).first.to_s.strip.downcase
        end
        next unless KAMRAN_BEATS.include?(category)

        post.data["author"] = author
        counts[category] += 1
      end

      summary = KAMRAN_BEATS.map { |category| "#{category}: #{counts[category]}" }.join(", ")
      Jekyll.logger.info "Author credits:", "#{author} — #{summary}"
    end
  end
end
