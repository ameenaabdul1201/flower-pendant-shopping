class PagesController < ApplicationController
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