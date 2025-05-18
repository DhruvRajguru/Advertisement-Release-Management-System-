from django.shortcuts import render,redirect
from django.contrib.auth.models import User
from django.contrib.auth import logout as django_logout
from django.contrib import messages
from ad_agency.models import *
from django.core.files.storage import FileSystemStorage
from django.conf import settings
import os

# Create your views here.


def layout1(request):
    context={}
    return render(request,'ad_agency/common/layout1.html',context)

def add_ad_type(request):
    cat_obj=ad_category.objects.all()
    context={
        'cat_obj':cat_obj
    }
    return render(request,'ad_agency/add_ad_type.html',context)


def all_ad_type(request):
    agency_id=request.session['agency_id']
    agency_obj=ad_agency.objects.get(id=agency_id)
    agency_id=agency_obj.id
    ad_object = adtype.objects.filter(agency_id=agency_id).order_by('-id')
    context={
        'ad_object':ad_object
    }
    return render(request,'ad_agency/all_ad_type.html',context)

def add_size_page(request):
    return render(request,"ad_agency/add_size.html")

def all_size(request):
    agency_id=request.session['agency_id']
    size_obj=customize_size.objects.filter(agency=agency_id).order_by('-id')
    return render(request,"ad_agency/all_size.html",{'size_obj':size_obj})

def add_size_action(request):
    if request.method == "POST":
        size=request.POST.get('size')
        price=request.POST.get('price')
        agency_id=request.session['agency_id']
        agency_obj=ad_agency.objects.get(id=agency_id)
        size_obj=customize_size.objects.filter(size=size,agency=agency_obj)
        if size_obj:
            messages.info(request,"Size already exist")
            return render(request,"ad_agency/add_size.html")
        size_obj=customize_size.objects.create(size=size,price=price,agency=agency_obj)
        size_obj.save()
        return render(request,"ad_agency/add_size.html")
    
def size_edit_page(request,s_id):
    cat_obj=customize_size.objects.get(id=s_id)
    return render(request,"ad_agency/size_edit.html",{'cat_obj':cat_obj})

def size_delete_page(request,s_id):
    cat_obj=customize_size.objects.get(id=s_id)
    return render(request,"ad_agency/size_delete.html",{'cat_obj':cat_obj})

def size_edit_action(request):
    if request.method == "POST":
        size=request.POST.get('size')
        size_id=request.POST.get('size_id')
        price=request.POST.get('price')
        cat_obj=customize_size.objects.get(id=size_id)
        cat_obj.size=size
        cat_obj.price=price
        cat_obj.save()
        messages.success(request,"Size table Updated!!")
        return redirect('size_edit_page', s_id=size_id)
    
def size_delete_action(request):
    if request.method == "POST":
        size_id=request.POST.get('size_id')
        cat_obj=customize_size.objects.get(id=size_id)
        cat_obj.delete()
        
        messages.success(request,"Size record Deleted!!")
        return redirect('all_size')

def common_form(request):
    context={}
    return render(request,'ad_agency/common_form.html',context)

def common_table(request):
    context={}
    return render(request,'ad_agency/common_table.html',context)

def deshboard(request):
    agency_obj=ad_agency.objects.get(id=request.session['agency_id'])
    adtype_object=adtype.objects.filter(agency_id=agency_obj)
    order_obj=Order.objects.filter(ad_agency=agency_obj)
    context={
        'adtype_object':adtype_object,
        'order_obj':order_obj,
        'agency_obj':agency_obj,
    }
    return render(request,'ad_agency/deshboard.html',context)

def adtype_edit_page(request,a_id):
    cat_obj=adtype.objects.get(id=a_id)
    category_obj=ad_category.objects.all()
    return render(request,"ad_agency/adtype_edit.html",{'cat_obj':cat_obj,'category_obj':category_obj})

def adtype_delete_page(request,a_id):
    cat_obj=adtype.objects.get(id=a_id)
    return render(request,"ad_agency/adtype_delete.html",{'cat_obj':cat_obj})

def adtype_edit_action(request):
    if request.method == "POST":
        title=request.POST.get('title')
        size=request.POST.get('size')
        description=request.POST.get('description')
        price=request.POST.get('price')
        category=request.POST.get('category')
        adpage=request.POST.get('adpage')
        oldlogo=request.POST.get('oldlogo')
        newlogo=request.POST.get('newlogo')
        mode=request.POST.get('mode')
        ad_id=request.POST.get('ad_id')
        ad_obj=adtype.objects.get(id=ad_id)
        cat_obj=ad_category.objects.get(category_name=category)
        myfile=request.FILES['newlogo']
        mylocation=os.path.join(settings.MEDIA_ROOT,'ad_type')
        obj=FileSystemStorage(location=mylocation)
        obj.save(myfile.name,myfile)
        ad_obj.title=title
        ad_obj.size=size
        ad_obj.description=description
        ad_obj.price=price
        ad_obj.category=cat_obj
        ad_obj.adpage=adpage
        ad_obj.logo=myfile
        ad_obj.mode=mode
        ad_obj.save()
        messages.success(request,"Ad type table Updated!!")
        return redirect('adtype_edit_page', a_id=ad_id)

def adtype_delete_action(request):
    if request.method == "POST":
        ad_id=request.POST.get('ad_id')
        ad_obj=adtype.objects.get(id=ad_id)
        ad_obj.delete()
        
        messages.success(request,"Adtype record Deleted!!")
        return redirect('all_ad_type')

def order(request):
    agency_obj=ad_agency.objects.get(id=request.session['agency_id'])
    order_obj=Order.objects.filter(ad_agency=agency_obj).order_by('-id')
    context={
        'order_obj':order_obj,
    }
    return render(request,'ad_agency/order.html',context)

def sign_in(request):
    request.session['islogin']=False;
    if request.session['islogin']:
        return render(request,'ad_agency/deshboard.html')
    else:
        if request.method == "POST":
            email=request.POST.get('email')
            password=request.POST.get('password')
            try:
                agency=ad_agency.objects.get(email=email)
                if agency:
                    # print("in agency")
                    if agency.password == password:
                        request.session['agency_name']=agency.agency_name
                        request.session['agency_id']=agency.id
                        request.session['email']=agency.email
                        request.session['islogin']=True
                        messages.info(request,"Login succesfull")
                        # print("in password")
                        agency_obj=ad_agency.objects.get(id=request.session['agency_id'])
                        adtype_object=adtype.objects.filter(agency_id=agency_obj)
                        order_obj=Order.objects.filter(ad_agency=agency_obj)
                        context={
                                'adtype_object':adtype_object,
                                'order_obj':order_obj,
                                'agency_obj':agency_obj,
                        }
                        return render(request,'ad_agency/deshboard.html',context)
                    else:
                        messages.info(request,"Invalid password")
                        return render(request,'ad_agency/sign_in.html')
                else:
                    messages.info(request,"Email not exist")
                    return render(request,'ad_agency/sign_in.html')
            except Exception as e:
                print(e)
    return render(request,'ad_agency/sign_in.html')

def logoutagency(request,a_id):
    django_logout(request)
    return redirect('sign_in')

def view_detail_ad_type(request,a_id):
    ad_object = adtype.objects.get(id=a_id)
    print("logo=",ad_object.logo)
    context={
        'ad_object':ad_object
    }
    return render(request,'ad_agency/view_detail_ad_type.html',context)


def view_detail_order(request,o_id):
    order_obj=Order.objects.get(id=o_id)
    context={
        'order_obj':order_obj,
    }
    return render(request,'ad_agency/view_detail_order.html',context)


def ad_type(request):
    if request.method == "POST":
        mytitle=request.POST.get('title')
        mydescription=request.POST.get('description')
        mysize=request.POST.get('size')
        myprice=request.POST.get('price')
        myadpage=request.POST.get('adpage')
        mylogo=request.POST.get('logo')
        mymode=request.POST.get('mode')
        category=request.POST.get('category')
        cat_obj=ad_category.objects.get(category_name=category)
         
        myfile=request.FILES['logo']
        mylocation=os.path.join(settings.MEDIA_ROOT,'ad_type')
        obj=FileSystemStorage(location=mylocation)
        obj.save(myfile.name,myfile)
        agency_id=request.session['agency_id']
        agency_obj=ad_agency.objects.get(id=agency_id)
        agency_id=agency_obj.id
        ad_type_create=adtype.objects.create(title=mytitle,description=mydescription,size=mysize,price=myprice,adpage=myadpage,logo=myfile,mode=mymode,agency_id=agency_obj,category=cat_obj)
        ad_type_create.save()
        cat_obj=ad_category.objects.all()
        return render(request,"ad_agency/add_ad_type.html",{'cat_obj':cat_obj})
        
