# Sentry.init do |config|
#   config.dsn = 'https://24bb95a8211ab28568dd271270998799@o4511495448690688.ingest.us.sentry.io/4511495453081600'
#   config.breadcrumbs_logger = [:active_support_logger, :http_logger]

#   # Add data like request headers and IP for users,
#   # see https://docs.sentry.io/platforms/ruby/data-management/data-collected/ for more info
#   config.send_default_pii = true

#   # Enable sending logs to Sentry
#   config.enable_logs = true
#   # Patch Ruby logger to forward logs
#   config.enabled_patches = [:logger]
# end

Sentry.init do |config|
  config.dsn = ENV.fetch("SENTRY_DSN", nil)

  config.breadcrumbs_logger = [ :active_support_logger ]
  config.traces_sample_rate = 0.1

  config.send_default_pii = true
  config.enabled_patches = [ :logger ]
end
