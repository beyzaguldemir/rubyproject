module Api
  module V1
    class HelloController < ApplicationController
      def index
        render json: {
          message: "Hello! Blog API'ye hoş geldiniz!",
          version: "1.0",
          models: ["User", "Article", "Comment", "Category", "Tag"],
          extra_info: "5 model ile geliştirilmiş Ruby on Rails API projesi"
        }
      end
    end
  end
end

