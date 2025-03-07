class CommentsController < ApplicationController
    before_action :authenticate_user!
    def create
        @tweet = Tweet.find(params[:tweet_id])
        @comment = @tweet.comments.build(comment_params)
        @comment.user_id = current_user.id
      
        if @comment.save
          respond_to do |format|
            format.json { render json: { success: true, comment: @comment } }
          end
        else
          respond_to do |format|
            format.json { render json: { success: false, errors: @comment.errors.full_messages }, status: :unprocessable_entity }
          end
        end
      end
      
  
    private
  
    def comment_params
      params.require(:comment).permit(:content, :vote_volume)
    end
  end
  