class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :authenticate_user!, unless: :devise_controller?

  def after_sign_in_path_for(resource)
    if resource.hourly_rate.nil? || resource.hours_per_day.nil?
      edit_user_path
    else
      items_path
    end
  end

  def after_sign_up_path_for(resource)
    edit_user_path
  end
end
