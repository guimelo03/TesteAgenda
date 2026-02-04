class ApplicationController < ActionController::Base
  include Pundit::Authorization

  allow_browser versions: :modern
  before_action :set_current_user
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  layout :layout_by_resource

  private

  def set_current_user
    Current.user = current_user
  end

  def user_not_authorized
    raise ActiveRecord::RecordNotFound
  end

  def layout_by_resource
    devise_controller? ? "auth" : "application"
  end
end
