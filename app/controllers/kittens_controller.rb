class KittensController < ApplicationController
  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html { render :index }
      format.json { render json: @kittens }
    end
  end

  def show
    @kitten = Kitten.find(params[:id])
  end

  def new
    @kitten = Kitten.new
  end

    def edit
      @kitten = Kitten.find(params[:id])
    end


  def create
    @kitten = Kitten.new(kitten_params)

    if @kitten.save
      flash[:success] = "Kitten created successfully."
      redirect_to @kitten

    else
      flash.now[:alert] = "Error creating kitten. Please check the form and try again."
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @kitten = Kitten.find(params[:id])
    if @kitten.update(kitten_params)
      flash[:notice] = "Kitten updated successfully."
      redirect_to @kitten
    else
      flash.now[:alert] = "Error updating kitten. Please check the form and try again."
      render :edit, status: :unprocessable_entity
    end
  end

    def destroy
      @kitten = Kitten.find(params[:id])
      @kitten.destroy
      flash[:notice] = "Kitten #{@kitten.name} is deleted"
      redirect_to root_path
    end


  private
    def kitten_params
      params.expect(kitten: [ :name, :age, :cuteness, :softness ])
    end
end
