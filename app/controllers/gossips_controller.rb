class GossipsController < ApplicationController

  def index
    @gossips = Gossip.all
  end

  def show
    @gossip = Gossip.find(params[:id])
  end

  def new
    @gossip = Gossip.new
  end

  def create
    anonymous = User.find_by(email: "anonymous@bigproject.com")
    @gossip = Gossip.new(title: params[:title], content: params[:content], user: anonymous)

    if @gossip.save
      flash[:notice] = "Le potin \"#{@gossip.title}\" a bien été créé !"
      redirect_to gossips_path
    else
      flash.now[:alert] = @gossip.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

end