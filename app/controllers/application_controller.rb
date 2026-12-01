class ApplicationController < ActionController::Base
  include Authentication
  allow_browser versions: :modern
  stale_when_importmap_changes

  private

  def after_authentication_url
    user_path(Current.session&.user)
  end
end