from django.shortcuts import render
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework import status
from item.models import Category, Food
from item.serializers import CategorySerializer, FoodSerializer
from rest_framework.permissions import IsAuthenticated
from rest_framework.authentication import TokenAuthentication
# Views for food

class AddFood(APIView):
    """
    Allows admin to add new food to menu
    
    """
    # authentication_classes = [TokenAuthentication] 

    def post(self, request, *args, **kwargs):
        print("came hhere")
        try:
            user = request.user
            print(user)
            if user.is_authenticated and user.is_staff == False:
                serializer = FoodSerializer(data=request.data, context={'request': request})
                if serializer.is_valid():
                    # Save the validated data
                    serializer.save()
                    return Response({"success": "Food Added Successfully"}, status=status.HTTP_201_CREATED)
                else:
                    print(serializer.errors)
                    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)


class UpdateFood(APIView):
    """
    Allows admin to update food in menu
    
    """
    def post(self, request):
        try:
            user = request.user
            print(request.data)
            if user.is_authenticated and user.is_staff == False:
                food_id = request.data.get('id')
                if not food_id:
                    return Response({"error": "Food ID is required"}, status=status.HTTP_400_BAD_REQUEST)

                try:
                    food = Food.objects.get(id=food_id)
                except Food.DoesNotExist:
                    return Response({"error": "Food not found"}, status=status.HTTP_404_NOT_FOUND)

                serializer = FoodSerializer(food, data=request.data, partial=True, context={'request': request})
                if serializer.is_valid():
                    serializer.save()
                    return Response({"success": "Food Updated Successfully"}, status=status.HTTP_200_OK)
                else:
                    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)


class DeleteFood(APIView):
    """
    Allows admin to delete food from menu
    
    """
    def post(self, request):
        try:
            user = request.user
            if user.is_authenticated and user.is_superuser:
                name = request.data.get('name')
                if not name:
                    return Response({"error": "Food name is required"}, status=status.HTTP_400_BAD_REQUEST)

                try:
                    food = Food.objects.get(name=name)
                    food.delete()
                    return Response({"success": "Food Deleted Successfully"}, status=status.HTTP_204_NO_CONTENT)
                except Food.DoesNotExist:
                    return Response({"error": "Food not found"}, status=status.HTTP_404_NOT_FOUND)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)


class ViewFood(APIView):
    """
    Allows staffs and admin to view food
    
    """
    def post(self, request):
        try:
            user = request.user
            if user.is_authenticated and (user.is_staff or user.is_staff==False)  :
                name = request.data.get('name')
                if name:
                    try:
                        food = Food.objects.get(name=name)
                        serializer = FoodSerializer(food)
                        return Response(serializer.data, status=status.HTTP_200_OK)
                    except Food.DoesNotExist:
                        return Response({"error": "Food not found"}, status=status.HTTP_404_NOT_FOUND)
                else:
                    # Return all food items if no name is provided
                    foods = Food.objects.all()
                    serializer = FoodSerializer(foods, many=True)
                    return Response(serializer.data, status=status.HTTP_200_OK)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)
        

# Views for category


# Category Views

class AddCategory(APIView):
    """
    Allows admin to add a new category to the system
    """
    # authentication_classes = [TokenAuthentication]

    def post(self, request, *args, **kwargs):
        try:
            user = request.user
            if user.is_authenticated and user.is_staff == False:
                serializer = CategorySerializer(data=request.data, context={'request': request})
                if serializer.is_valid():
                    serializer.save(created_by=user)
                    return Response({"success": "Category Added Successfully"}, status=status.HTTP_201_CREATED)
                else:
                    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)


class UpdateCategory(APIView):
    """
    Allows admin to update an existing category
    """
    def post(self, request):
        try:
            user = request.user
            if user.is_authenticated and user.is_staff == False:
                category_id = request.data.get('id')
                if not category_id:
                    return Response({"error": "Category ID is required"}, status=status.HTTP_400_BAD_REQUEST)

                try:
                    category = Category.objects.get(id=category_id)
                except Category.DoesNotExist:
                    return Response({"error": "Category not found"}, status=status.HTTP_404_NOT_FOUND)

                serializer = CategorySerializer(category, data=request.data, partial=True, context={'request': request})
                if serializer.is_valid():
                    serializer.save()
                    return Response({"success": "Category Updated Successfully"}, status=status.HTTP_200_OK)
                else:
                    return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)


class DeleteCategory(APIView):
    """
    Allows admin to delete a category from the system
    """
    def post(self, request):
        try:
            user = request.user
            if user.is_authenticated and user.is_staff==False:
                name = request.data.get('id')
                if not name:
                    return Response({"error": "Category id is required"}, status=status.HTTP_400_BAD_REQUEST)

                try:
                    category = Category.objects.get(id=name)
                    category.delete()
                    return Response({"success": "Category Deleted Successfully"}, status=status.HTTP_204_NO_CONTENT)
                except Category.DoesNotExist:
                    return Response({"error": "Category not found"}, status=status.HTTP_404_NOT_FOUND)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)


class ViewCategory(APIView):
    """
    Allows staff and admin to view categories
    """
    def post(self, request):
        try:
            user = request.user
            if user.is_authenticated:
                name = request.data.get('name')
                if name:
                    try:
                        category = Category.objects.get(name=name)
                        serializer = CategorySerializer(category)
                        return Response(serializer.data, status=status.HTTP_200_OK)
                    except Category.DoesNotExist:
                        return Response({"error": "Category not found"}, status=status.HTTP_404_NOT_FOUND)
                else:
                    # Return all categories if no name is provided
                    categories = Category.objects.all()
                    serializer = CategorySerializer(categories, many=True)
                    return Response(serializer.data, status=status.HTTP_200_OK)
            else:
                return Response({"error": "Unauthorized access"}, status=status.HTTP_403_FORBIDDEN)

        except KeyError as e:
            return Response({"error": f"Missing required field: {str(e)}"}, status=status.HTTP_400_BAD_REQUEST)