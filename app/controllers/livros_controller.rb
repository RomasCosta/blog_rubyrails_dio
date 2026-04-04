class LivrosController < ApplicationController
  before_action :set_livro, only: %i[ show edit update destroy ]

  def index
    @livros = Livro.all
  end

  def show
  end

  def new
    @livro = Livro.new
  end

  def create
    @livro = Livro.new(livro_params)
    if @livro.save
      redirect_to @livro
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @livro.update(livro_params)
      redirect_to @livro
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @livro.destroy
    redirect_to livros_path
  end

  private
    def set_livro
      @livro = Livro.find(params[:id])
    end

    def livro_params
      params.expect(livro: [ :name ])
    end

end
