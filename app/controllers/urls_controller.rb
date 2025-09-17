class UrlsController < ApplicationController
  def new
    @url = Url.new
  end

  def create
    @url = Url.find_or_initialize_by(long_url: url_params[:long_url])
    if @url.save
      redirect_to url_path(@url) 
    else
      flash.now[:alert] = @url.errors.full_messages.to_sentence
      render :new
    end
  end

  def show
    @url = Url.find(params[:id])
  end

  def redirect
    @url = Url.find_by!(short_code: params[:short_code])
    redirect_to @url.long_url, allow_other_host: true
  end

  private

  def url_params
    params.require(:url).permit(:long_url)
  end
end
