class NoticesController < ApplicationController
  before_action :set_notice, only: %i[ show edit update destroy ]

  # GET /notices or /notices.json
  def index

  @notices = Notice.ordered

  # Apply the category filter if the user clicked a category button
  if params[:category].present?
    @notices = @notices.where(category: params[:category])
  end

  # This pulls unique categories from the DB to build your filter UI buttons
  @categories = Notice.pluck(:category).uniq.reject(&:blank?)
  end

  # GET /notices/1 or /notices/1.json
  def show
  end

  # GET /notices/new
  def new
    @notice = Notice.new
  end

  # GET /notices/1/edit
  def edit
  end

  # POST /notices or /notices.json
  def create
    @notice = Notice.new(notice_params)

    respond_to do |format|
      if @notice.save
        format.html { redirect_to @notice, notice: "Notice was successfully posted." }
        format.json { render :show, status: :created, location: @notice }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @notice.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /notices/1 or /notices/1.json
  def update
    respond_to do |format|
      if @notice.update(notice_params)
        format.html { redirect_to @notice, notice: "Notice was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @notice }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @notice.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /notices/1 or /notices/1.json
  def destroy
    @notice.destroy!

    respond_to do |format|
      format.html { redirect_to notices_path, notice: "Notice was successfully deleted.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_notice
      @notice = Notice.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def notice_params
      params.expect(notice: [ :title, :body, :author_name, :category, :pinned ])
    end
end
