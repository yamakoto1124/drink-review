class PostCommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])
    @post_comment = current_user.post_comments.build(post_comment_params)
    @post_comment.post_id = @post.id

    if @post_comment.save
      redirect_to post_path(@post), notice: "コメントを投稿しました。"
    else
      redirect_to post_path(@post), alert: "コメントを入力してください。"
    end
  end

  def destroy
    @post = Post.find(params[:post_id])
    @post_comment = @post.post_comments.find(params[:id])

    if @post_comment.user == current_user
      @post_comment.destroy
      redirect_to post_path(@post), notice: "コメントを削除しました。", status: :see_other
    else
      redirect_to post_path(@post), alert: "他のユーザーのコメントは削除できません。"
    end
  end

  private

  def post_comment_params
    params.require(:post_comment).permit(:body)
  end
end