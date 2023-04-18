<<<<<<< HEAD
class PagesController < ApplicationController
<<<<<<< HEAD
=======
<<<<<<< HEAD
=======
class PagesController < ApplicationController 
    def home
        render :home 
    end

    def giftmessage
        @giftmessage = GiftMessage.new
        render :giftmessage
    end

<<<<<<< HEAD
>>>>>>> 796758f06df0f71f28472421f7124de758fd2221
def admin_home
=======
    def admin_home
>>>>>>> 7def8cf46bd3bde5bcbd1284de6e77d4df1ab5e7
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
  
<<<<<<< HEAD
def items
=======
<<<<<<< HEAD
>>>>>>> 275291f115c89012317b82471d1e04d6f55b6de3
=======
>>>>>>> 796758f06df0f71f28472421f7124de758fd2221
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
<<<<<<< HEAD
<<<<<<< HEAD
=======
end
>>>>>>> 796758f06df0f71f28472421f7124de758fd2221

=======
>>>>>>> 7def8cf46bd3bde5bcbd1284de6e77d4df1ab5e7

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
<<<<<<< HEAD
=======

>>>>>>> 796758f06df0f71f28472421f7124de758fd2221
