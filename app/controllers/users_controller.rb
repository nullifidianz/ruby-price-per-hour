class UsersController < ApplicationController
  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(user_params)
      redirect_to items_path, notice: "Perfil atualizado com sucesso!"
    else
      render :edit
    end
  end

  private

  def user_params
    params.require(:user).permit(:hourly_rate, :hours_per_day)
  end
end
