class ApplicationController < ActionController::Base
  helper_method :current_admin, :admin_logged_in?, :current_administrator

  def current_admin
    @current_admin ||= Administrator.find_by(id: session[:admin_id]) if session[:admin_id]
  end

  def current_administrator
    current_admin
  end

  def admin_logged_in?
    !!current_admin
  end

  def authenticate_administrator!
    unless admin_logged_in?
      redirect_to '/admin/login', alert: "Please log in as admin."
    end
  end

  def require_admin
    unless admin_logged_in?
      redirect_to '/admin/login', alert: "Please log in as admin."
    end
  end
end
