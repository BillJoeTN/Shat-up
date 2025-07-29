class MessagesController < ApplicationController
  def create
    @message = current_user.messages.build(message_params)

    if @message.save
      # No need to manually broadcast
    end

    redirect_to chat_path
  end

  private

  def current_user
    @current_user ||= User.find(session[:user_id])
  end

  def message_params
    params.require(:message).permit(:content, :file)
  end
end
