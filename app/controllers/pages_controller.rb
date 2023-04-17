class PagesController < ApplicationController
<<<<<<< HEAD
    def customize
        render :customize
    end

    def wishlist
        render :wishlist
    end

    def payment
        @payment = Payment.new
        render :payment
    end

    def createpayment
        @payment = Payment.new(params.permit(:card_number,:cardholder_name, :expiration_date, :security_number))
        if @payment.save
            flash[:success] = 'Payment Success!'
            redirect_to items_url
          else
            flash.now[:error] = 'Payment failed'
            render :payment, status: :unprocessable_entity
        end
    end

    def previousorders
        render :previousorders
    end
end
=======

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
>>>>>>> a57e58c1364e48a1822682c79c11fd17af55d98a
