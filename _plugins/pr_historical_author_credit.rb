# Approved historical author credits are scoped to exact published URLs.
# From the approved cutover, attribute new Economy, Business and Technology
# posts carrying the default desk credit to Kamran. Named overrides remain intact.
require "time"

module Jekyll
  class PrHistoricalAuthorCredit < Generator
    safe true
    priority :highest

    NEW_AUTHOR_START = Time.iso8601("2026-12-28T00:00:00+05:00")
    KAMRAN_BEATS = %w[economy business technology].freeze

    def generate(site)
      profile = site.data.fetch("pr_kamran")
      paths = profile.fetch("approved_historical_paths").to_h { |url| [url, true] }
      default_author = site.config.fetch("author").fetch("name")
      matched = 0
      new_matched = 0

      site.posts.docs.each do |post|
        if paths[post.url]
          post.data["author"] = profile.fetch("name")
          matched += 1
          next
        end

        next unless post.date >= NEW_AUTHOR_START

        category = (post.data["category"] || Array(post.data["categories"]).first).to_s.strip.downcase
        author = post.data["author"].to_s.strip
        next unless KAMRAN_BEATS.include?(category)
        next unless author.empty? || author == default_author || author == "Editorial Desk"

        post.data["author"] = profile.fetch("name")
        new_matched += 1
      end

      Jekyll.logger.info "Author credits:", "#{matched} of #{paths.size} approved historical articles; #{new_matched} new articles credited to #{profile.fetch('name')}"
      if matched != paths.size
        Jekyll.logger.warn "Author credits:", "Some approved URLs are absent from this build; inspect the archive."
      end
    end
  end
end
