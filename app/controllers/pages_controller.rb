class PagesController < ApplicationController

    def items
        @items = Product.all
        render :items
    end

    def show
        @page = Product.find(params[:id])
        render :show
    end

    def birthmonth
        render :birthmonth
    end

    def cart 
        render :cart

    end


    def donate
        @donate = Donate.new
        render :donate
    end


    def sizechart
        render :sizechart
    end
end
