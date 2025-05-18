from django.shortcuts import render,redirect
from django.contrib.auth.models import User
from django.contrib.auth import authenticate,login,logout
from django.contrib import messages
from .models import *
from django.core.files.storage import FileSystemStorage
from django.conf import settings
from urllib.parse import urlencode
import os

# Create your views here.

def layout1(request):
    context={}
    return render(request,'myadmin/common/layout1.html',context)

def deshboard(request):
    agency_obj=ad_agency.objects.all()
    user_obj=customer.objects.all()
    order_obj=Order.objects.all()
    context={
        'agency_obj':agency_obj,
        'user_obj':user_obj,
        'order_obj':order_obj,
    }
    return render(request,'myadmin/deshboard.html',context)

def common_form(request):
    context={}
    return render(request,'myadmin/common_form.html',context)

def common_table(request):
    context={}
    return render(request,'myadmin/common_table.html',context)

def add_agency(request):
    context={}
    return render(request,'myadmin/add_agency.html',context)



def all_agency(request):
    agency_obj = ad_agency.objects.order_by('-id')
    context={
        'agency_obj':agency_obj
    }
    return render(request,'myadmin/all_agency.html',context)

def all_customer(request):
    customer_obj=customer.objects.order_by('-id')
    context={
        'customer_obj':customer_obj,
    }
    return render(request,'myadmin/all_customer.html',context)

def feedback_page(request):
    feedback_obj=feedback.objects.order_by('-id')
    context={ 
        'feedback_obj':feedback_obj,
    }
    return render(request,'myadmin/feedback.html',context)

def inquiry_page(request):
    inquiry_obj = inquiry.objects.order_by('-id')
    context={
        'inquiry_obj':inquiry_obj,
    }
    return render(request,'myadmin/inquiry.html',context)

def order(request):
    order_obj=Order.objects.order_by('-id')
    context={
        'order_obj':order_obj,
    }
    return render(request,'myadmin/order.html',context)

def register_agency(request):
    if request.method == "POST":
        aname=request.POST.get('name')
        email=request.POST.get('email')
        contact=request.POST.get('contact')
        address=request.POST.get('address')
        e_year=request.POST.get('year')
        staff_member=request.POST.get('staff')
        owner_name=request.POST.get('ownername')
        gstno=request.POST.get('gstno')
        regno=request.POST.get('regno')
        reg_date=request.POST.get('regdate')
        password=request.POST.get('password')
        cpassword=request.POST.get('cpassword')

        agency_obj=ad_agency.objects.filter(email=email)

        if agency_obj:
            messages.info(request,"Agency already exist")
            return render(request,"myadmin/add_agency.html")
        else:
            if password == cpassword:
                myfile=request.FILES['image']
                mylocation=os.path.join(settings.MEDIA_ROOT,'agencies')
                obj=FileSystemStorage(location=mylocation)
                obj.save(myfile.name,myfile)
                agency_create=ad_agency.objects.create(agency_name=aname,email=email,contact=contact,address=address,e_year=e_year,staff_member=staff_member,image=myfile,owner_name=owner_name,gst_no=gstno,reg_no=regno,reg_date=reg_date,password=password)
                agency_create.save()
                agency_obj=ad_agency.objects.all()
                user_obj=customer.objects.all()
                order_obj=Order.objects.all()
                context={
                    'agency_obj':agency_obj,
                    'user_obj':user_obj,
                    'order_obj':order_obj,
                }
                return render(request,"myadmin/deshboard.html",context)
            else:
                messages.info(request,"Password and confirm password must be same")
                return render(request,"myadmin/add_agency.html")
    return render(request,"myadmin/add_agency.html")

def sign_in(request):
    try:
        if request.user.is_authenticated:
            agency_obj=ad_agency.objects.all()
            user_obj=customer.objects.all()
            order_obj=Order.objects.all()
            context={
                'agency_obj':agency_obj,
                'user_obj':user_obj,
                'order_obj':order_obj,
            }
            return render(request,'myadmin/deshboard.html',context)
        else:
            if request.method == 'POST':
                username=request.POST.get('username')
                password=request.POST.get('password')
                user_obj=User.objects.filter(username=username)
                if not user_obj.exists():
                    messages.info(request,"")
                    return render(request,'myadmin/sign_in.html')
                
                user_obj=authenticate(username=username,password=password)
                if user_obj and user_obj.is_superuser:
                    login(request,user_obj)
                    request.session['username']=user_obj.username
                    agency_obj=ad_agency.objects.all()
                    user_obj=customer.objects.all()
                    order_obj=Order.objects.all()
                    context={
                        'agency_obj':agency_obj,
                        'user_obj':user_obj,
                        'order_obj':order_obj,
                    }
                    return render(request,'myadmin/deshboard.html',context)
                messages.info(request,"Invalid password")
                return render(request,'myadmin/sign_in.html')
            return render(request,'myadmin/sign_in.html')
    except Exception as e:
        print(e)
    return render(request,'myadmin/sign_in.html')

def logoutuser(request):
    logout(request)
    return redirect('admin_sign_in')

def add_ad_category(request):
    context={}
    return render(request,'myadmin/add_ad_category.html',context)

def ad_category_action(request):
    if request.method == "POST":
        cat_name=request.POST.get('name')
        cat_obj=ad_category.objects.filter(category_name=cat_name)
        if cat_obj:
            messages.info(request,"Category already exist")
            return render(request,"myadmin/add_ad_category.html")
        cat_obj=ad_category.objects.create(category_name=cat_name)
        cat_obj.save()
        return render(request,"myadmin/add_ad_category.html")
    


def ad_category_edit_page(request,c_id):
    cat_obj=ad_category.objects.get(id=c_id)
    return render(request,"myadmin/ad_category_edit.html",{'cat_obj':cat_obj})

def ad_category_delete_page(request,c_id):
    cat_obj=ad_category.objects.get(id=c_id)
    return render(request,"myadmin/ad_category_delete.html",{'cat_obj':cat_obj})

def add_state_page(request):
    return render(request,"myadmin/add_state.html")

def add_city_page(request):
    state_obj=state.objects.all()
    return render(request,"myadmin/add_city.html",{'state_obj':state_obj})

def add_state_action(request):
    if request.method == "POST":
        state_name=request.POST.get('state')
        state_obj=state.objects.filter(state_name=state_name)
        if state_obj:
            messages.error(request,"State name already exist")
            return redirect('add_state_page')
        state_obj=state.objects.create(state_name=state_name)
        state_obj.save()
        messages.success(request,"State name added!")
        return redirect('add_state_page')
    
def add_city_action(request):
    if request.method == "POST":
        city_name=request.POST.get('city')
        state_name=request.POST.get('state')
        city_obj=city.objects.filter(city_name=city_name)
        if city_obj:
            messages.error(request,"City name already exist")
            return redirect('add_city_page')
        state_obj=state.objects.get(state_name=state_name)
        city_obj=city.objects.create(city_name=city_name,state=state_obj)
        city_obj.save()
        messages.success(request,"City name added!")
        return redirect('add_city_page')

def all_locations(request):
    state_obj=state.objects.all()
    return render(request,"myadmin/all_locations.html",{'state_obj':state_obj})

def view_detail_city(request):
    s_id=request.POST.get('s_id')
    state_obj=state.objects.get(id=s_id)
    city_obj=city.objects.filter(state=state_obj)
    return render(request,"myadmin/view_detail_city.html",{'city_obj':city_obj})



def ad_category_delete_action(request):
    if request.method == "POST":
        cat_id=request.POST.get('cat_id')
        cat_obj=ad_category.objects.get(id=cat_id)
        cat_obj.delete()
        
        messages.success(request,"Category Deleted!!")
        return redirect('all_ad_category')

def ad_category_edit_action(request):
    if request.method == "POST":
        cat_name=request.POST.get('name')
        cat_id=request.POST.get('cat_id')
        check_cat=ad_category.objects.filter(category_name=cat_name)
        if check_cat:
            messages.error(request,"Category name already exist.")
            return redirect('ad_category_edit_page', c_id=cat_id)
        cat_obj=ad_category.objects.get(id=cat_id)
        cat_obj.category_name=cat_name
        cat_obj.save()
        messages.success(request,"Category Updated!!")
        return redirect('ad_category_edit_page', c_id=cat_id)


def all_ad_category(request):
    cat_obj=ad_category.objects.all()
    return render(request,"myadmin/all_ad_category.html",{'cat_obj':cat_obj})

def view_detail_order(request,o_id):
    order_obj=Order.objects.get(id=o_id)
    context={
        'order_obj':order_obj,
    }
    return render(request,'myadmin/view_detail_order.html',context)

def view_detail_agency(request,a_id):
    agency_obj = ad_agency.objects.get(id=a_id)
    context={
        'agency_obj':agency_obj
    }
    return render(request,'myadmin/view_detail_agency.html',context)

def view_detail_user(request,c_id):
    customer_obj=customer.objects.get(id=c_id)
    context={
        'customer_obj':customer_obj,
    }
    return render(request,'myadmin/view_detail_user.html',context)

def view_detail_inquiry(request,i_id):
    inquiry_obj = inquiry.objects.get(id=i_id)
    context={
        'inquiry_obj':inquiry_obj,
    }
    return render(request,'myadmin/view_detail_inquiry.html',context)

def view_detail_feedback(request,f_id):
    feedback_obj = feedback.objects.get(id=f_id)
    context={
        'feedback_obj':feedback_obj,
    }
    return render(request,'myadmin/view_detail_feedback.html',context)


