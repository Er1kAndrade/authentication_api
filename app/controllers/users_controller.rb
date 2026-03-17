class UsersController < ApplicationController
 
   def index
    users = User.all
    render json: users.as_json(only: [:id, :name, :email]), status: :ok
  end

end
