"""
URL configuration for arms2 project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/5.0/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path,include
from customer import views
from middlewares.auth import auth_middleware

urlpatterns = [
    path('customer/layout/', views.layout, name='layout'),
    path('customer/header/', views.header, name='header'),
    path('customer/footer/', views.footer, name='footer'),
    path('customer/invoice_page/', views.invoice_page, name='invoice_page'),
    path('customer/cancle_confirm_page/<int:order_id>/', views.cancle_confirm_page, name='cancle_confirm_page'),
    path('confirm_msg_page/',views.confirm_msg_page,name='confirm_msg_page'),
    path('cancel_reason_page/<int:order_id>/',views.cancel_reason_page,name='cancel_reason_page'),
    path('customer/invoice_action/<int:o_id>/', views.invoice_action, name='invoice_action'),
    path('customer/login/', views.login, name='login'),
    path('customer/contact/', views.contact, name='contact'),
    path('customer/newslist/', views.newslist, name='newslist'),
    path('customer/cart/', views.cart, name='cart'),
    path('customer/newsdetail/', views.newsdetail, name='newsdetail'),
    path('customer/feedback/', views.feedback_page, name='feedback'),
    path('customer/change_password_page/', views.change_password_page, name='change_password_page'),
    path('customer/change_password_action/', views.change_password_action, name='change_password_action'),
    path('customer/reg1/', views.reg1, name='reg1'),
    path('customer/optVerify/', views.optVerify, name='optVerify'),
    path('customer/ad/', views.ad, name='ad'),
    path('customer/payment_process/', views.payment_process, name='payment_process'),
    path('customer/paymentPage/', views.paymentPage, name='paymentPage'),
    path('customer/paymentsuccessfullPage/', views.paymentsuccessfullPage, name='paymentsuccessfullPage'),
    path('customer/custome_order_store/', views.custome_order_store, name='custome_order_store'),
    path('customer/forgot_password/', views.forgot_password, name='forgot_password'),
    path('customer/resetotpPage/', views.resetotpPage, name='resetotpPage'),
    path('customer/forgotpassword_action/', views.forgotpassword_action, name='forgotpassword_action'),
    path('customer/verify_resetotp/', views.verify_resetotp, name='verify_resetotp'),
    path('customer/emailPage/', views.emailPage, name='emailPage'),
    path('customer/booking/', views.booking, name='booking'),
    path('customer/myorder_page/', views.myorder_page, name='myorder_page'),
    path('customer/selected_ad_home/<int:a_id>/', views.selected_ad_home, name='selected_ad_home'),
    path('customer/success/', views.success, name='success'),
    path('customer/register_customer/', views.register_customer, name='register_customer'),
    path('customer/loginUser/', views.loginUser, name='loginUser'),
    path('customer/logoutUser/', views.logoutUser, name='logoutUser'),
    path('customer/select_img/', views.select_img, name='select_img'),
    path('customer/select_cateogry/<int:c_id>/', views.select_cateogry, name='select_cateogry'),
    path('customer/confirm_order_page/', views.confirm_order_page, name='confirm_order_page'),
    path('customer/selected_ad_types/', views.selected_ad_types, name='selected_ad_types'),
    path('customer/order/',  auth_middleware(views.order), name='order'),
    path('customer/order_store/<int:id>', views.order_store, name='order_store'),
    path('', views.index, name='index'),
    path('customer/custome_order/', views.custome_order, name='custome_order'),
    path('customer/profile/', views.profile, name='profile'),
    path('customer/readmore1/', views.readmore1, name='readmore1'),
    path('customer/readmore2/', views.readmore2, name='readmore2'),
    path('customer/readmore3/', views.readmore3, name='readmore3'),
    path('customer/profile_edit_page/',views.profile_edit_page,name='profile_edit_page'),
    path('customer/edit_action/',views.edit_action,name='edit_action'),
    path('customer/feedback_action/', views.feedback_action, name='feedback_action'),
    path('customer/contactus_action/', views.contactus_action, name='contactus_action')
]

