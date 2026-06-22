class SentryTestController < ApplicationController
  skip_before_action :authenticate_user

  def index
    raise "Sentry is working!"
  end
end
