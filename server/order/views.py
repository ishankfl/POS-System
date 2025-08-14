from datetime import datetime, timedelta
from time import timezone
from rest_framework import status
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework.permissions import IsAuthenticated

from item.models import Food
from order.serializers import CartSerializer, OrderSerializer
from .models import Cart, Order
from .models import CartItem, Cart
from order.serializers import CartItemSerializer
import random

import random
import string

class MakeOrderView(APIView):
    #     transaction_code = models.CharField(max_length=100)
    # customer_name = models.CharField(max_length=100)
    # status = models.CharField(max_length=50)
    # total_price = models.DecimalField(max_digits=10, decimal_places=2)
    # discounted_price = models.DecimalField(max_digits=10, decimal_places=2)
    # date_time=models.DateTimeField(auto_now=True)
    # permission_classes = [IsAuthenticated]
    def post(self, request , *args, **kwargs):
        
# Define the length of the random string you want to generate
        length_of_string = 10

        # Generate a random string of the specified length
        random_string = ''.join(random.choices(string.ascii_lowercase, k=length_of_string))

        # print()
        # random.choice(['A'])
        try:
            # Get the cart using the provided cart ID
            cart = Cart.objects.get(id=request.data['cartId'])

            # Initialize total price
            total_price = 0

            # Iterate over all cart items associated with this cart
            for item in cart.cart_item.all():  # Use related_name='cart_item' from the CartItem model
                total_price += item.food.price * item.quantity  # Correct the reference to item.food.price

            # Update the grand total of the cart
            cart.grand_total = total_price
            cart.ordered=True
            cart.save()
            discount_percent = int(request.data.get('discount_percent',0))
            discount_price= total_price * discount_percent / 100
            after_discount = total_price - discount_price
            
            orderobj=Order.objects.create(
                cart=cart,
                status='completed',
                customer_name= request.data.get('customer_name', 'Unknown'),
                total_price=after_discount,
                discounted_price=discount_price,
                transaction_code=random_string

            )
            return Response({'success':"Successfully ordered"}, status= status.HTTP_200_OK)
        except Exception as e:
            print(e)
            return Response({"message": "Cart not found"}, status=status.HTTP_404_NOT_FOUND)
            


class CartView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        """
        Retrieve the cart for the authenticated user.
        """
        try:
            cart = Cart.objects.get(cart_user=request.user, ordered=False)

        except Cart.DoesNotExist:
            cart = Cart.objects.create(cart_user=request.user, ordered=False)
            # return Response({"detail": "Cart does not exist"}, status=status.HTTP_404_NOT_FOUND)
        print("cart user ")
        print(cart.cart_user)
        serializer = CartSerializer(cart)
        return Response(serializer.data)

    def post(self, request, *args, **kwargs):
        """
        Create a new cart for the authenticated user.
        """
        if Cart.objects.filter(cart_user=request.user, ordered=False).exists():
            return Response({"detail": "Cart already exists"}, status=status.HTTP_400_BAD_REQUEST)
        
        serializer = CartSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save(cart_user=request.user)
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class CartItemView(APIView):
    permission_classes = [IsAuthenticated]

    # def post(self, request, *args, **kwargs):
    #     """
    #     Add a new item to the cart or update an existing item.
    #     """
    #     cart = Cart.objects.filter(cart_user=request.user, ordered=False).first()
    #     if not cart:
    #         return Response({"detail": "Cart does not exist"}, status=status.HTTP_404_NOT_FOUND)

    #     food_id = request.data.get('food_id')
    #     quantity = request.data.get('quantity', 1)
        
    #     if not quantity or quantity < 1:
    #         return Response({"detail": "Quantity must be at least 1"}, status=status.HTTP_400_BAD_REQUEST)

    #     try:
    #         cart_item, created = CartItem.objects.get_or_create(
    #             cart_no=cart,
    #             food=food_id,
    #             defaults={'quantity': quantity},

    #         )
    #         if not created:
    #             cart_item.quantity += quantity
    #             cart_item.save()
            
    #         serializer = CartItemSerializer(cart_item)
    #         return Response(serializer.data, status=status.HTTP_201_CREATED if created else status.HTTP_200_OK)
    #     except Exception as e:
    #         return Response({"detail": str(e)}, status=status.HTTP_400_BAD_REQUEST)

    # def put(self, request, *args, **kwargs):
    #     """
    #     Update the quantity of an existing cart item.
    #     """
    #     cart_item_id = kwargs.get('pk')
    #     try:
    #         cart_item = CartItem.objects.get(pk=cart_item_id, cart_no__cart_user=request.user)
    #     except CartItem.DoesNotExist:
    #         return Response({"detail": "Cart item not found"}, status=status.HTTP_404_NOT_FOUND)

    #     quantity = request.data.get('quantity', 1)
    #     if quantity < 1:
    #         return Response({"detail": "Quantity must be at least 1"}, status=status.HTTP_400_BAD_REQUEST)

    #     cart_item.quantity = quantity
    #     cart_item.save()
    #     if cart_item.quantity < 1:
    #         cart_item.delete()
        
    #     serializer = CartItemSerializer(cart_item)
    #     return Response(serializer.data)

class CartItemView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request, *args, **kwargs):
        """
        Add a new item to the cart or update an existing item.
        """
        cart = Cart.objects.filter(cart_user=request.user, ordered=False).first()
        print(cart)
        if not cart:
            return Response({"detail": "Cart does not exist"}, status=status.HTTP_404_NOT_FOUND)

        food_id = request.data.get('food_id')
        quantity = request.data.get('quantity', 1)
        
        if not quantity or quantity < 1:
            return Response({"detail": "Quantity must be at least 1"}, status=status.HTTP_400_BAD_REQUEST)

        try:
            cart_item, created = CartItem.objects.get_or_create(
                cart_no=cart,
                food=Food.objects.get(id=food_id),
                defaults={'quantity': quantity},
                
            )
            if not created:
                cart_item.quantity += quantity
                cart_item.save()
            
            serializer = CartItemSerializer(cart_item)
            return Response(serializer.data, status=status.HTTP_201_CREATED if created else status.HTTP_200_OK)
        except Exception as e:
            print(str(e))
            return Response({"detail": str(e)}, status=status.HTTP_400_BAD_REQUEST)
        

    def put(self, request, *args, **kwargs):
        """
        Update the quantity of an existing cart item.
        """
        cart_item_id = request.data.get('cartItemId')
        quantity = request.data.get('quantity')
        
        if not cart_item_id:
            return Response({"detail": "Cart item ID is required"}, status=status.HTTP_400_BAD_REQUEST)
        
        # if quantity < 1:

        #     return Response({"detail": "Quantity must be at least 1"}, status=status.HTTP_400_BAD_REQUEST)
        
        try:
            cart_item = CartItem.objects.get(pk=cart_item_id, cart_no__cart_user=request.user)
        except CartItem.DoesNotExist:
            return Response({"detail": "Cart item not found"}, status=status.HTTP_404_NOT_FOUND)
        
        if(quantity<1):
            cart_item.delete()
        cart_item.quantity = quantity
        cart_item.save()
        
        serializer = CartItemSerializer(cart_item)
        return Response(serializer.data, status=status.HTTP_200_OK)
    def delete(self, request, *args, **kwargs):
        """
        Delete a cart item if its quantity is less than 1.
        """
        cart_item_id = kwargs.get('pk')
        try:
            cart_item = CartItem.objects.get(pk=cart_item_id, cart_no__cart_user=request.user)
        except CartItem.DoesNotExist:
            return Response({"detail": "Cart item not found"}, status=status.HTTP_404_NOT_FOUND)

        if cart_item.quantity < 1:
            cart_item.delete()
            return Response({"detail": "Cart item removed"}, status=status.HTTP_204_NO_CONTENT)
        
        return Response({"detail": "Quantity must be at least 1 to remove item"}, status=status.HTTP_400_BAD_REQUEST)

class OrderView(APIView):
    def get(self, request, *args, **kwargs):
        try:
            order = Order.objects.all().order_by('-date_time')
            serializer = OrderSerializer(order, many=True)
            print(serializer.data)
            return Response(serializer.data, status=status.HTTP_200_OK)
        except Exception as e:
            return Response({"detail": str(e)}, status=status.HTTP_500_INTERNAL_SERVER_ERROR)
        

from django.db.models import Sum, Count

class TotalSoldPerFoodView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        """
        Get the total quantity sold for each food item.
        """
        # Filter CartItems by ordered carts and aggregate total quantity sold per food item
        sold_food_items = (
            CartItem.objects
            .filter(cart_no__ordered=True)  # Only consider items from ordered carts
            .values('food__name','food__image','food__price','food__category')  # Group by food name
            .annotate(total_quantity_sold=Sum('quantity'))  # Sum up quantities
            .order_by('-total_quantity_sold')  # Order by total quantity sold (optional)
        )

        return Response(sold_food_items, status=status.HTTP_200_OK)

class DailyTotalSoldLastWeekView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        """

        Get the daily total sold quantity with day names for the last week from the current date.
        """
        # Calculate the date range for the last 7 days
        today = datetime.now().date()
        last_week = today - timedelta(days=7)

        # Create a dictionary to hold the daily sales data with default values of 0
        days_of_week = [today - timedelta(days=i) for i in range(7)]
        daily_totals = {day: 0 for day in days_of_week}

        # Filter CartItems by ordered carts and the date range
        cart_items = (
            CartItem.objects
            .filter(cart_no__ordered=True, date_time__date__gte=last_week, date_time__date__lte=today)
            .values('date_time__date')
            .annotate(total_quantity_sold=Sum('quantity'))
        )

        # Update the dictionary with actual sales data
        for item in cart_items:
            date_obj = item['date_time__date']
            daily_totals[date_obj] = item['total_quantity_sold']

        # Format the response data
        response_data = []
        for date in days_of_week:
            day_name = date.strftime('%A')  # Get day name (e.g., 'Monday', 'Tuesday')
            response_data.append({
                'date': date.strftime('%Y-%m-%d'),  # Convert date to string format
                'day_name': day_name,
                'total_quantity_sold': daily_totals[date]
            })

        return Response(response_data, status=status.HTTP_200_OK)
    

class HomeView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request, *args, **kwargs):
        """
        Get the daily total sold quantity with day names for the last week from the current date.
        """
        # Calculate the date range for the last 7 days
        today = datetime.now().date()
        last_week = today - timedelta(days=7)

        # Create a dictionary to hold the daily sales data with default values of 0
        days_of_week = [today - timedelta(days=i) for i in range(7)]
        daily_totals = {day: 0 for day in days_of_week}

        # Filter CartItems by ordered carts and the date range
        cart_items = (
            CartItem.objects
            .filter(cart_no__ordered=True, date_time__date__gte=last_week, date_time__date__lte=today)
            .values('date_time__date')
            .annotate(total_quantity_sold=Sum('quantity'))
        )

        # Log raw cart_items for debugging
        print("Raw cart_items:", list(cart_items))

        # Update the dictionary with actual sales data
        for item in cart_items:
            date_obj = item['date_time__date']
            daily_totals[date_obj] = item['total_quantity_sold']

        # Log daily_totals for debugging
        print("Daily totals:", daily_totals)

        # Format the response data
        response_data = []
        for date in days_of_week:
            day_name = date.strftime('%A')  # Get day name (e.g., 'Monday', 'Tuesday')
            response_data.append({
                'date': date.strftime('%Y-%m-%d'),  # Convert date to string format
                'day_name': day_name,
                'total_quantity_sold': daily_totals[date]
            })

        # Log response_data for debugging
        print("Response data:", response_data)

        # Filter CartItems by ordered carts and aggregate total quantity sold per food item
        sold_food_items = (
            CartItem.objects
            .filter(cart_no__ordered=True)
            .values('food__name', 'food__image', 'food__price', 'food__category')
            .annotate(total_quantity_sold=Sum('quantity'))
            .order_by('-total_quantity_sold')
        )

        return Response({'dailySales': response_data, 'foodSalesList': sold_food_items}, status=status.HTTP_200_OK)

