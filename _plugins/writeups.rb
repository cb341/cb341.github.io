require "date"
require "json"
require "open-uri"
require "uri"

module Writeups
  class Generator < Jekyll::Generator
    safe true
    priority :high

    def generate(site)
      config = site.config.fetch("writeups")
      manifest_url = config.fetch("manifest_url")
      source_tree_url = config.fetch("source_tree_url")
      manifest = JSON.parse(read_manifest(manifest_url))
      raise ArgumentError, "Expected a JSON array" unless manifest.is_a?(Array)

      entries = manifest.map do |entry|
        date = Date.iso8601(entry.fetch("date"))
        {
          "title" => entry.fetch("title"),
          "description" => entry["abstract"],
          "date" => Time.local(date.year, date.month, date.day),
          "original_date" => entry["original_date"],
          "original_url" => entry["original_url"],
          "url" => URI.join(manifest_url, entry.fetch("pdf")).to_s,
          "source_url" => URI.join(source_tree_url, entry.fetch("source_path")).to_s,
          "draft" => entry["draft"] == true,
        }
      end

      site.data["writeups"] = entries.sort_by { |entry| [entry.fetch("date"), entry.fetch("url")] }.reverse
    rescue StandardError => error
      raise Jekyll::Errors::FatalException, "Could not load writeups: #{error.message}"
    end

    private

    def read_manifest(url)
      if (path = ENV["WRITEUPS_MANIFEST_FILE"])
        Jekyll.logger.info "Writeups:", "reading #{path}"
        return File.read(path)
      end

      Jekyll.logger.info "Writeups:", "fetching #{url}"
      URI.open(url, "Accept" => "application/json", open_timeout: 10, read_timeout: 15, &:read)
    end
  end
end
