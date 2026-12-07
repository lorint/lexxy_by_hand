module LexxyHelper
  # Renders a <lexxy-editor> element. It takes `name` and `value` attributes
  # and submits the HTML as a normal form field, which Action Text accepts.
  def lexxy_rich_textarea_tag(name, rich_text = nil, **options)
    value = rich_text.respond_to?(:body) ? rich_text.body&.to_html : rich_text

    options[:name] ||= name
    options[:value] ||= value.to_s
    options[:class] ||= "lexxy-content"
    options[:data] = {
      direct_upload_url: rails_direct_uploads_url,
      blob_url_template: rails_service_blob_url(":signed_id", ":filename")
    }.merge(options[:data] || {})

    content_tag("lexxy-editor", "", options)
  end
end
