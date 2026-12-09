class UsersController < ApplicationController
  allow_unauthenticated_access only: [:new, :create]
  before_action :ensure_correct_user, only: [:edit, :update]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      start_new_session_for @user
      redirect_to user_path(@user), notice: "User was successfully created."
    else
      flash.now[:alert] = "There was an error with your sign up."
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @users = User.all
    @book = Book.new
  end

  def show
    @user = User.find(params[:id])
    @books = @user.books
    @book = Book.new
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to user_path(@user), notice: "You have updated user successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def followings
    @user = User.find(params[:id])
    @users = @user.followings
  end

  def followers
    @user = User.find(params[:id])
    @users = @user.followers
  end


  
  private

  def ensure_correct_user
    @user = User.find(params[:id])
    unless @user == Current.user
      redirect_to user_path(Current.user)
    end
  end

  def user_params
    params.require(:user).permit(:name, :introduction, :profile_image, :email_address, :password, :password_confirmation)
  end
end


