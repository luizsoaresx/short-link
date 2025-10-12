class LinksController < ApplicationController
  before_action :set_link, only: %i[edit update destroy]
  before_action :correct_user, only: %i[edit update destroy]

  def index
    @links = current_user.links
  end

  def new
    @link = current_user.links.build
  end

  def create
    @link = current_user.links.build(link_params)
    if @link.save
      redirect_to links_path, notice: "Link criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @link.update(link_params)
      if @link.saved_change_to_original_url?
        @link.send(:generate_short_code)  
        @link.save
      end
      redirect_to links_path, notice: "Link atualizado e novo código encurtado gerado!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @link.destroy
    redirect_to links_path, notice: "Link apagado!"
  end

  private

  def set_link
    @link = Link.find(params[:id])
  end

  def link_params
    params.require(:link).permit(:original_url)
  end

  def correct_user
    redirect_to links_path, alert: "Acesso negado!" unless @link.user_id == current_user.id
  end
end
