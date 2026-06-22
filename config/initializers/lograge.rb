Rails.application.configure do
  config.lograge.enabled = true
  config.lograge.formatter = Lograge::Formatters::Json.new

  config.lograge.custom_payload do |controller|
    {
      host: controller.request.host,
      ip: controller.request.remote_ip,
      params: controller.request.filtered_parameters.except("controller", "action", "format", "_method", "authenticity_token"),
      user_id: controller.try(:current_user)&.id
    }
  end
end
