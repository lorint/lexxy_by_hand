Rails.application.config.after_initialize do
  # ActionText::ContentHelper.allowed_tags =
  #   (ActionText::ContentHelper.allowed_tags + %w[video audio source]).uniq

  # ActionText::ContentHelper.allowed_attributes =
  #   (ActionText::ContentHelper.allowed_attributes + %w[controls preload poster type]).uniq
end
