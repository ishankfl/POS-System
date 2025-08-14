from account.serializers import RegisterSerializer
from .utils import send_email, send_otp
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
from django.contrib.auth import authenticate
from rest_framework_simplejwt.tokens import RefreshToken, AccessToken
from django.contrib.auth.models import update_last_login
from account.models import MobileToken, User
from rest_framework_simplejwt.authentication import JWTAuthentication
from rest_framework.permissions import IsAuthenticated
import pyotp  # type: ignore



class Login(APIView):
    """
    Lets user login into the system with correct email and password and saves the mobile token with the logged status into the database
    """
    def post(self, request):
            phone_key = request.data['phone_key'] 
            device_name = request.data['device_name']
            email = request.data['email']
            password = request.data['password']

            print(email, password)

            #authenticating using our custom authentication file
            user = authenticate(request, username=email, password=password)

            print(user)


            if user is not None:
                refresh = RefreshToken.for_user(user)
                refresh_token = str(refresh)
                access_token = str(refresh.access_token)
                update_last_login(user, user) #updating the last login date of the user

                try:
                    #if user has already logged before form this device, the logged status token of the device will be set to True
                    mobile_token = MobileToken.objects.get(phone_key = phone_key, user = user)
                    mobile_token.is_logged_in = True
                    mobile_token.save()
                except MobileToken.DoesNotExist:
                    #if the device token doesnot exist (this is a new device that user has not logged before), new token is created with logged status true
                    mobile_token = MobileToken.objects.create(phone_key= phone_key, device_name= device_name, user= user, is_logged_in= True)

                return Response({ 'refresh_token':refresh_token, 'access_token': access_token,'user_type': "staff" if user.is_staff else "admin" }, status=status.HTTP_200_OK)

            else:
                return Response({'error': 'Invalid username or password'}, status=status.HTTP_401_UNAUTHORIZED)


class Logout(APIView):
    """
    logs out of the device setting the logged status of the device as false

    """
    def post(self, request):
        phone_key = request.data['phone_key']
        mobile_token = MobileToken.objects.filter(phone_key = phone_key)
        for each in mobile_token:
            each.is_logged_in = False
            each.save()

        return Response({'success': 'Success'}, status=status.HTTP_200_OK)


class LogoutView(APIView):
    """
    logs out of the device setting the logged status of the device as false

    """
    def post(self, request):
        phone_key = request.data['phone_key']
        mobile_token = MobileToken.objects.filter(phone_key = phone_key)
        for each in mobile_token:
            each.is_logged_in = False
            each.save()

        return Response({'success': 'Success'}, status=status.HTTP_200_OK)

class AddStaff(APIView):
    """
    Registers new user into the system

    """
    def post(self, request):
        # print("Userrrrrrrrrrrr ", request.user)
        # print("isstaffff",request.user.is_staff)
        # if request.user.is_staff == True:
        #     print( 'You are not allowed to register new user')
        #     return Response({'error': 'You are not allowed to register new user'}, status=status.HTTP_401_UNAUTHORIZED)
        # print(request.data)
        # if request.data['user_type'] == 'staff':
        #     request.data['is_staff'] = True
        # else:
        #     request.data['is_staff'] = False
# Inside your post method
        print("Userrrrrrrrrrrr ", request.user)
        print("isstaffff", request.user.is_staff)

        if request.user.is_staff:
            print('You are not allowed to register new user')
            return Response({'error': 'You are not allowed to register new user'}, status=status.HTTP_401_UNAUTHORIZED)

        # Make a mutable copy of request.data
        data = request.data.copy()  # This creates a mutable copy of request.data

        if data['user_type'] == 'staff':
            data['is_staff'] = True
        else:
            data['is_staff'] = False
        serializer = RegisterSerializer(data=data)

        if serializer.is_valid():
            user = serializer.save()
            user.is_active = True 
            user.set_password(serializer.validated_data['password']) # Hash the password
            user.save()
            


            
            
            return Response({'message': "Staff or admin added successfully","success":1 },status=status.HTTP_200_OK)
        else:
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
        

class ViewProfile(APIView):
    """
    Allows user to visit and view their profile

    """
    def get(self, request):
        pass


class UpdateStaff(APIView):
    """
    Allows user to update their profile
    
    """
    def post(self, request):
        pass


class ChangePassword(APIView):
    """
    Allows user to update their password
    
    """
    def post(self, request):
        pass


class HomeView(APIView):
    """
    Returns all the data required to display in the home page
    """
    def get(self, request):
        pass