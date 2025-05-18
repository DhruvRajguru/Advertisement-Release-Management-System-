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
from myadmin import views
from django.conf import settings
from django.conf.urls.static import static

urlpatterns = [
    path('layout1/', views.layout1, name='layout1'),
    path('deshboard/', views.deshboard, name='deshboard'),
    path('common_form/', views.common_form, name='common_form'),
    path('common_table/', views.common_table, name='common_table'),
    path('add_agency/', views.add_agency, name='add_agency'),
    path('add_ad_category/', views.add_ad_category, name='add_ad_category'),
    path('all_ad_category/', views.all_ad_category, name='all_ad_category'),
    path('ad_category_action/', views.ad_category_action, name='ad_category_action'),
    path('ad_category_edit_page/<int:c_id>/', views.ad_category_edit_page, name='ad_category_edit_page'),
    path('ad_category_delete_page/<int:c_id>/', views.ad_category_delete_page, name='ad_category_delete_page'),
    path('ad_category_edit_action/', views.ad_category_edit_action, name='ad_category_edit_action'),
    path('ad_category_delete_action/', views.ad_category_delete_action, name='ad_category_delete_action'),
    path('all_agency/', views.all_agency, name='all_agency'),
    path('all_locations/', views.all_locations, name='all_locations'),
    path('all_customer/', views.all_customer, name='all_customer'),
    path('add_state_page/', views.add_state_page, name='add_state_page'),
    path('add_city_page/', views.add_city_page, name='add_city_page'),
    path('view_detail_city/', views.view_detail_city, name='view_detail_city'),
    path('add_state_action/', views.add_state_action, name='add_state_action'),
    path('add_city_action/', views.add_city_action, name='add_city_action'),
    path('feedback/', views.feedback_page, name='feedback'),
    path('order/', views.order, name='order'),
    path('inquiry/', views.inquiry_page, name='inquiry'),
    path('sign_in/', views.sign_in, name='admin_sign_in'),
    path('logoutuser/', views.logoutuser, name='logoutuser'),
    path('view_detail_order/<int:o_id>/', views.view_detail_order, name='view_detail_order'),
    path('view_detail_agency/<int:a_id>/', views.view_detail_agency, name='view_detail_agency'),
    path('view_detail_user/<int:c_id>/', views.view_detail_user, name='view_detail_user'),
    path('view_detail_inquiry/<int:i_id>/', views.view_detail_inquiry, name='view_detail_inquiry'),
    path('view_detail_feedback/<int:f_id>/', views.view_detail_feedback, name='view_detail_feedback'),
    path('register_agency/', views.register_agency, name='register_agency'),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)