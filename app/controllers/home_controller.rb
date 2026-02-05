class HomeController < ApplicationController
  skip_before_action :authenticate_user!, raise: false

  def index
    if user_signed_in?
      redirect_to agendas_path
    else
      redirect_to new_user_session_path
    end
  end
end
