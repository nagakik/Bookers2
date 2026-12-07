class ApplicationController < ActionController::Base
  include Authentication
  allow_browser versions: :modern
  stale_when_importmap_changes

  helper_method :current_user

  private

  def current_user
    Current.session&.user
  end

  def after_authentication_url
    user_path(Current.session&.user)
  end
end