class Admin::SessionsController < ApplicationController
  def new
  end

  def create
    admin = Administrator.find_by(email: params[:email])
    if admin&.authenticate(params[:password])
      session[:admin_id] = admin.id
      redirect_to admin_categories_index_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new
    end
  end

  def destroy
    session[:admin_id] = nil
    redirect_to admin_sessions_new_path, notice: "Logged out."
  end
end
