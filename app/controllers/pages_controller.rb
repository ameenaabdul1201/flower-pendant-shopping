class PagesController < ApplicationController 
    before_action :authenticate_user!, except: [:home]
    
    def home
        render :home 
    end 

    def giftmessage
        @giftmessage = GiftMessage.new
        render :giftmessage
    end 

    def admin_home
        render :adminhome
    end 

    def product_details
        @product_details = Product.all
        render :product_details
    end

    def customer_details
        @customer_details = User.all 
        render :customer_details
    end 

    def destroyuser
        @user = User.find(params[:id])
        @user.destroy
        flash[:success] = 'The User was successfully removed.'
        redirect_to customer_details_url, status: :see_other
    end 

    def donation_details
        @donation_details = Donate.all 
        render :donation_details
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
        @product = Product.new(params.require(:product).permit(:product_name,:product_price,:quantity, :product_image))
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
        @product = Request.new
        render :customize
    end

    def createrequest 
        @product = Request.new(params.permit(:fullname,:flower,:shape,:size))
        if @product.save
            flash[:success] = 'Request Sent to admin'
            redirect_to customize_url
        else  
            flash.now[:error] = 'Request failed'
            render :customize, status: :unprocessable_entity
        end 
    end

    def request_admin 
        @request = Request.all
        render :request_admin
    end

    def edit_request
        @request = Request.find(params[:id])
        render :edit_request
    end

    def update_request 
        @request = Request.find(params[:id])
        if @request.update(params.require(:request).permit(:comment))
            flash[:success] = 'Request Updated!'
            redirect_to request_admin_url
        else
            flash.now[:error] = 'Updation failed'
            render :edit_request, status: :unprocessable_entity
        end
    end

    def destroy_request
        @request = Request.find(params[:id])
        @request.destroy
        flash[:success] = 'Request was successfully destroyed.'
        redirect_to request_admin_url, status: :see_other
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

    def items
        @items = Product.all
        render :items
    end

    def show
        @pages = Product.find(params[:id])
        render :show
    end

        
    def birthmonth
        @birthmonth = BirthMonth.new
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

    def cart
        @cart = current_user.cart
        render :cart
    end

    def addcart
        @cart = current_user.cart
        @product = Product.find(params[:id])
        @cart.products << @product
        flash[:success] = 'Added to cart!'
        redirect_to cart_url
    end
    
    
    def remove_from_cart
        @cart = current_user.cart
        @product = Product.find(params[:id])
        @cart.products.delete(@product) 
        flash[:error] = 'Product was successfully deleted from cart.'
        redirect_to cart_url
    end
end
    


