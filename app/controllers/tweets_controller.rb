class TweetsController < ApplicationController

   before_action :authenticate_user!, only: [:new, :create]
  
    def index

    if params[:tag_ids].present? && params[:tag_ids].values.include?("1")
      @tweets = []
      params[:tag_ids].each do |key, value|
        @tweets += Tag.find_by(name: key).tweets if value == "1"
      end
      @tweets.uniq!
   
    elsif user_signed_in?
      @tweets = current_user.tweets
    
    else
      @tweets = Tweet.none
    end

    if params[:tag]
      Tag.create(name: params[:tag])
    end
    start_date = params.fetch(:start_date, Date.today).to_date
    @tweets = @tweets.select { |t| t.start_time.present? && start_date.all_month.cover?(t.start_time.to_date) }

  end
   
 
  def new
    @tweet = Tweet.new(start_time: params[:start_time])
  end

  def create
    tweet = Tweet.new(tweet_params)
    tweet.user_id = current_user.id 

    if tweet.save!
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
  end
  
  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to :action => "show", :id => tweet.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :index
  end

  private
  def tweet_params
    params.require(:tweet).permit(:title, :about, :start_time, :overall, tag_ids: [])
  end
end
