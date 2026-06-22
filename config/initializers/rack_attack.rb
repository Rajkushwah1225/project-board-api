class Rack::Attack
  REQUEST_LIMIT = ENV.fetch("RACK_ATTACK_REQUEST_LIMIT", 60).to_i

  throttle("requests per ip", limit: REQUEST_LIMIT, period: 1.minute) do |req|
    req.ip
  end

  throttle("logins per ip", limit: 5, period: 1.minute) do |req|
    req.ip if req.path == "/api/v1/login" && req.post?
  end
end
