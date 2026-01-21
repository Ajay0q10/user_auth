class UsersController < ApplicationController

def create  #this is for signup
    user = User.new(user_params)
if user.save
    render json:{
        user: user, message: "user created sucessfully"
    }
else 
    render json:{
        message: "not created",
        errors: user.errors.full_messagees
    }
end
end


def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
        render json:{
            user: user,
            message: "logged in sucessfully"
        }
    else
        render json:{
            message: "invalid email or password",
            errors: login.errors.full_messagees
        }
    end
end




private
 def user_params
    params.require(:user).permit(:email, :password, :password_conformation)
 end

 

end
