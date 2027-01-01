class PostsController < ApplicationController
 before_action :authenticate_user!,except: [:index, :show]
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :ensure_correct_user, only: [:edit, :update, :destroy]
 
  def index
    @posts = Post.includes(:user, :genre).order(created_at: :desc)
  end

  def show
    @post_comment = PostComment.new
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to @post, notice: "レビューを投稿しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "レビューを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "レビューを削除しました。", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def ensure_correct_user
    return if @post.user == current_user

    redirect_to posts_path, alert: "他のユーザーの投稿は編集・削除できません。"
  end

  def post_params
    params.require(:post).permit(:title, :body, :sweetness, :genre_id)
  end
end