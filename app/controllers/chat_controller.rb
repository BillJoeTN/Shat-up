class ChatController < ApplicationController
  before_action :require_login
  def index
     @messages = Message.includes(:user).order(created_at: :asc).last(50)
    @message = Message.new
  end

  private

  def require_login
    redirect_to login_path unless session[:user_id]
  end
end
