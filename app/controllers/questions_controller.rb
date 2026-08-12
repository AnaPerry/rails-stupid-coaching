class QuestionsController < ApplicationController
  def ask
  end

  def answer
    @question = params[:question]

    case
    when @question.blank?
      @answer = "Type your question..."
    when @question.end_with?("?")
      @answer = "Silly question, get dressed and go to work!"
    when @question.downcase == "i am going to work"
      @answer = "Great!"
    else
      @answer = "I don't care, get dressed and go to work!"
    end
  end
end
