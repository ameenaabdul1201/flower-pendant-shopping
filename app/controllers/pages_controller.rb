class PagesController < ApplicationController 

    def home
        render :home 
    end

    def giftmessage
        render :giftmessage
    end

    def admin_home
        render :adminhome
    end

    def product_details
        @product_details = Product.all
        render :product_details
    end

    def edit
        @product = Product.find(params[:id])
        render :productedit
    end

    def update 
        @product = Product.find(params[:id])
        if @product.update(params.require(:product).permit(:product_price, :quantity))
            flash[:success] = 'Product Updation Successful!'
            redirect_to product_details_url
        else
            flash.now[:error] = 'product updation failed'
            render :edit, status: :unprocessable_entity
        end
    end

    def newproduct
        @product = Product.new 
        render :newproduct
    end

    def createproduct
        @product = Product.new(params.require(:product).permit(:product_name,:product_price,:quantity))
        if @product.save
            flash[:success] = 'Product Creation Successful!'
            redirect_to product_details_url
        else
            flash.now[:error] = 'product creation failed'
            render :newproduct, status: :unprocessable_entity
        end
    end

    def destroy
        @product = Product.find(params[:id])
        @product.destroy
        flash[:success] = 'The item was successfully destroyed.'
        redirect_to product_details_url, status: :see_other
    end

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
    def addbirthmonth 
        @birthmonth = Cart.new(params.require(:birthmonth).permit(:month,:shape,:size,:message))
        if @birthmonth.save 
            flash[:success] = 'Added to Cart'
            redirect_to items_url
        else  
            flash.now[error] = 'error'
            render :birthmonth, status: :unprocessable_entity
        end
end

    def cart 
        render :cart
    end


    def donate
        @donate = Donate.new
        render :donate
    end

    def adddonate
        @donate = Donate.new(params.require(:donate).permit(:name,:feedback, :amount))
        if @donate.save
            flash[:success] = 'Donated Successfully!'
            redirect_to items_url
          else
            flash.now[:error] = 'Donation failed'
            render :donate, status: :unprocessable_entity
        end
    end



    def sizechart
        render :sizechart
    end

end