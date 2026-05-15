class ArticlesController < ApplicationController
  include Pagy::Backend

  def index
    @pagy, @articles = pagy(Article.order(created_at: :desc), limit: 12)

    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end

  def show
    @article = Article.find(params[:id])
  end
end
