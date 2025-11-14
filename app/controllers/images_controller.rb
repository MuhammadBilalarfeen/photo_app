class ImagesController < ApplicationController
  before_action :set_image, only: %i[ show edit update destroy ]

  # GET /images
  def index
    # Optional: show only the current user's images
    @images = current_user.images
  end

  # GET /images/1
  def show
  end

  # GET /images/new
  def new
    @image = Image.new
  end

  # GET /images/1/edit
  def edit
  end

  # POST /images
  def create
    # Associate to the logged-in user
    @image = current_user.images.build(image_params)

    respond_to do |format|
      if @image.save
        format.html { redirect_to @image, notice: "Image was successfully created." }
        format.json { render :show, status: :created, location: @image }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @image.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /images/1
  def update
    respond_to do |format|
      if @image.update(image_params)
        format.html { redirect_to @image, notice: "Image was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @image }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @image.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /images/1
  def destroy
    @image.destroy!

    respond_to do |format|
      format.html { redirect_to images_path, notice: "Image was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Scope finds to the current user to prevent accessing others' images
    def set_image
      # If you want public show, use Image.find(params[:id]) in show only.
      @image = current_user.images.find(params[:id])
    end

    # Strong parameters: do NOT permit :user_id from the client
    def image_params
      params.require(:image).permit(:name, :picture)
    end
end