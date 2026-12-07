# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"

# Lexxy JS package (the gem needs Rails >= 8.0.2, so we use the JS only).
# Consider pinning an exact version instead of @latest.
pin "lexxy", to: "https://esm.sh/@37signals/lexxy@latest"
# Allow Lexxy to upload attachments through Active Storage's Direct Upload protocol.
pin "@rails/activestorage", to: "activestorage.esm.js"
