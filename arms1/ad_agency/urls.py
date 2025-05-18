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
from ad_agency import views
from django.conf import settings
from django.conf.urls.static import static
urlpatterns = [
    path('layout1/', views.layout1, name='layout1'),
    path('add_ad_type/', views.add_ad_type, name='add_ad_type'),
    path('all_ad_type/', views.all_ad_type, name='all_ad_type'),
    path('all_size/', views.all_size, name='all_size'),
    path('add_size_page/', views.add_size_page, name='add_size_page'),
    path('common_form/', views.common_form, name='common_form'),
    path('common_table/', views.common_table, name='common_table'),
    path('deshboard/', views.deshboard, name='deshboard'),
    path('size_edit_page/<int:s_id>/', views.size_edit_page, name='size_edit_page'),
    path('size_delete_page/<int:s_id>/', views.size_delete_page, name='size_delete_page'),
    path('size_edit_action/', views.size_edit_action, name='size_edit_action'),
    path('size_delete_action/', views.size_delete_action, name='size_delete_action'),
    path('order/', views.order, name='order'),
    path('add_size_action/', views.add_size_action, name='add_size_action'),
    path('sign_in/', views.sign_in, name='sign_in'),
    path('adtype_edit_page/<int:a_id>/', views.adtype_edit_page, name='adtype_edit_page'),
    path('adtype_delete_page/<int:a_id>/', views.adtype_delete_page, name='adtype_delete_page'),
    path('adtype_edit_action/', views.adtype_edit_action, name='adtype_edit_action'),
    path('adtype_delete_action/', views.adtype_delete_action, name='adtype_delete_action'),
    path('logoutagency/<int:a_id>/', views.logoutagency, name='logoutagency'),
    path('view_detail_ad_type/<int:a_id>/', views.view_detail_ad_type, name='view_detail_ad_type'),
    path('view_detail_order/<int:o_id>/', views.view_detail_order, name='view_detail_order'),
    path('ad_type/', views.ad_type, name='ad_type'),
]
if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)