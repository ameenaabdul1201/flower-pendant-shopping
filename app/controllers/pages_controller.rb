class PagesController < ApplicationController
    def home
        render :home 
    end
    def giftmessage
        @giftmessage = GiftMessage.new
        render :giftmessage
    end
end
