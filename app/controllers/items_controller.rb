class ItemsController < ApplicationController
  def index
    @items = current_user.items
  end

  def new
    if current_user.hourly_rate.nil? || current_user.hours_per_day.nil?
      redirect_to edit_user_path, alert: "Configure sua taxa horária e horas por dia antes de adicionar itens."
      return
    end
    @item = current_user.items.new(item_type: params[:item_type] || "project")
  end

  def create
    if current_user.hourly_rate.nil? || current_user.hours_per_day.nil?
      redirect_to edit_user_path, alert: "Configure sua taxa horária e horas por dia antes de adicionar itens."
      return
    end

    @item = current_user.items.new(item_params)

    if @item.save
      redirect_to items_path, notice: "Item criado com sucesso!"
    else
      render :new
    end
  end

  private

  def item_params
    params.require(:item).permit(:name, :price, :item_type)
  end
end
