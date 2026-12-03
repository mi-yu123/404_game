class UsersController < ApplicationController
  def index
    @users = user_list
  end

  def show
    @user = user_list.find { |user| user[:id] == params[:id] }
  
    raise ActiveRecord::RecordNotFound unless @user
  
    if @user[:id] == "user_001"
      session[:viewed_user_001] = true
    end
  end

  private

  def user_list
    [
      {
        id: "guest_013",
        status: "ACTIVE",
        last_login: "2026-11-28 22:10:00"
      },
      {
        id: "anonymous",
        status: "ACTIVE",
        last_login: "2026-11-29 01:15:00"
      },
      {
        id: "user_001",
        status: "UNKNOWN",
        last_login: "03:33:33"
      },
      {
        id: "guest_027",
        status: "OFFLINE",
        last_login: "2026-11-30 18:42:00"
      }
    ]
  end
end
