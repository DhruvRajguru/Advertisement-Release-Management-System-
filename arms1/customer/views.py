from django.shortcuts import render,redirect,HttpResponseRedirect
from myadmin.models import *
from ad_agency.models import *
from django.core.exceptions import ObjectDoesNotExist
from django.contrib.auth import logout as django_logout
from django.conf import settings
from django.core.mail import send_mail
from django.core.files.storage import FileSystemStorage
from django.conf import settings
import os
from random import randint
from django.db.models.functions import Trim
from django.urls import reverse
from django.contrib.auth.hashers import make_password,check_password

def layout(request):
	context = {}
	return render(request,'customer/layout.html',context)

def header(request):
	context = {}
	return render(request,'customer/common/header.html',context)

def footer(request):
	context = {}
	return render(request,'customer/common/footer.html',context)

def login(request):
	context = {}
	return render(request,'customer/login.html',context)

def invoice_page(request):
	user_obj=customer.objects.get(id=request.session['customer_id'])
	return render(request,"customer/invoice.html",{'user_obj':user_obj})

def invoice_action(request,o_id):
    order_obj=Order.objects.get(id=o_id)
    user_obj=customer.objects.get(id=request.session['customer_id'])
    data={
        'order_obj':order_obj,
        'user_obj':user_obj
    }
    return render(request,"customer/invoice.html",data)

def cancle_confirm_page(request,order_id):
    # print("order id === ",order_id)
    return render(request,"customer/cancle_confirm.html",{'order_id':order_id})

def cancel_reason_page(request,order_id):
    return render(request,"customer/cancel_reason.html",{'order_id':order_id})

def confirm_msg_page(request):
    order_id = request.POST.get('order_id')
    reason = request.POST.get('reason')
    
    order_obj = Order.objects.get(id=order_id)
    order_obj.is_canceled = True
    order_obj.cancel_reason = reason
    order_obj.save()
    
    sendEmail(request.session['email'], order_id)  # Assuming email sending works
    return render(request, "customer/confirm_msg.html")

def sendEmail(e_mail,order_id):
    subject="Order Cancellation!!"
    message = f"Dear customer, This is from arms LTD., Your order has been canceled successfully! Order id was {order_id}."
    from_email=settings.EMAIL_HOST_USER
    recipient_list = [e_mail]
    send_mail(subject,message,from_email,recipient_list,fail_silently=False)


def contact(request):
	if request.session.get('islogin', False):
		customer_obj = customer.objects.get(id=request.session['customer_id'])
		context = {
			'customer_obj': customer_obj,
		}
		return render(request, 'customer/contact.html', context)
	return render(request, 'customer/contact.html')

def paymentsuccessfullPage(request):
	return render(request,"customer/paymentsuccessfull.html")

def paymentPage(request):
	return render(request,'customer/payment.html')

def newslist(request):
	agency_obj=ad_agency.objects.all()
	agency_array=[]
	for i in agency_obj:
		agency_array.append(i.agency_name)
	context = {
		'agency_array':agency_array
	}
	return render(request,'customer/newslist.html',context)

def cart(request):
	context = {}
	return render(request,'customer/cart.html',context)

def newsdetail(request):
	context = {}
	return render(request,'customer/newsdetail.html',context)

def readmore1(request):
	context = {}
	return render(request,'customer/readmore1.html',context)

def readmore2(request):
	context = {}
	return render(request,'customer/readmore2.html',context)

def readmore3(request):
	context = {}
	return render(request,'customer/readmore3.html',context)


def feedback_page(request):
	context = {}
	return render(request,'customer/feedback.html',context)


def reg1(request):
	state_obj=state.objects.all()
	city_obj=city.objects.all()
	context = {
		'state_obj':state_obj,
		'city_obj':city_obj
	}
	return render(request,'customer/reg1.html',context)

def select_img(request):
	context = {}
	return render(request, 'customer/select_img.html', context)

def emailPage(request):
	return render(request,"customer/email.html")

def resetotpPage(request):
	return render(request,"customer/resetotp.html")

def forgotpassword_action(request):
	if request.method == 'POST':
		email = request.POST.get('email')
		request.session['email']=email
		# print("user email = ",email)
		try:
			user = customer.objects.get(email = request.session['email'])
			if user:
				otp = resetOtp(email)
				request.session["otp"] = otp
				return render(request, 'customer/resetotp.html',{'email':email})
		except ObjectDoesNotExist:
			message = 'email does not exist.'
			return render(request, 'customer/email.html', {'msg2': message})

def resetOtp(email):
	subject = "OTP Verification!!!"
	otp = randint(1000,9999)
	message = f"dear customer, Your one-time verification code for reset password is {otp}."
	from_email = settings.EMAIL_HOST_USER
	recipient_list = [email]
	send_mail(subject,message,from_email,recipient_list,fail_silently=False)
	return otp

def verify_resetotp(request):
	uotp = int(request.POST.get('otp'))
	if int(request.session["otp"]) == uotp:
		return render(request,'customer/forgotpassword.html')
	else:
		massage='OTP is invalid.'
		return render(request,'customer/resetotp.html',{'msg2':massage,'email':request.session['email']})
	
def forgot_password(request):
	password=request.POST.get('newpassword')
	c_password=request.POST.get('confirmpassword')
	if password==c_password:
		user = customer.objects.get(email = request.session['email'])
		hash_pass=make_password(password)
		user.password=hash_pass
		user.save()
		message="Password reset successfully!"
		return render(request,'customer/login.html',{'message':message,'success':True})
	else:
		message='password and confirm password must be same'
		return render(request,'customer/forgotpassword.html',{'msg':message,'error':True})

def change_password_page(request):
	 return render(request,"customer/change_password.html")

def change_password_action(request):
	current_pass=request.POST.get('currentpassword')
	new_pass=request.POST.get('newpassword')
	confirm_pass=request.POST.get('confirmpassword')
	userid=request.session.get('customer_id')
	getUser=customer.objects.get(id=userid)
	checkpassword=check_password(current_pass,getUser.password)
   
	if checkpassword:
		if new_pass == current_pass:
			messages="New password must be different from your old password!"
			return render(request,"customer/change_password.html",{'msg':messages,'error':True})

		elif new_pass == confirm_pass:
			hash_password=make_password(new_pass)   
			getUser.password=hash_password
			getUser.save()
			messages="Your Password changed successfully!"
			django_logout(request)
			# return HttpResponseRedirect(reverse('login') + f'?msg1={messages}')
			return render(request,"customer/login.html",{'message':messages,'success':True})
		else:
			messages="New password and confirm password should be same!"
			return render(request,"customer/change_password.html",{'msg':messages,'error':True})
	else:
		messages="Your old password is wrong! Please try again."
		return render(request,"customer/change_password.html",{'msg':messages,'error':True})

def ad(request):
	agency_obj = ad_agency.objects.all()
	ad_obj=adtype.objects.filter(agency_id=14)
	size_obj=customize_size.objects.all()
	context = {
		'agency_obj': agency_obj,
		'ad_obj':ad_obj,
		'size_obj':size_obj
	}
	return render(request, 'customer/ad.html', context)

def selected_ad_types(request):
	current_size = request.POST['size']
	current_page_no = request.POST['pageno']
	current_mode = request.POST['mode']

	request.session['size'] = current_size
	request.session['pageno'] = current_page_no
	request.session['mode'] = current_mode

	result = adtype.objects.filter(size=current_size)
	context = {'result' : result}
	return render(request, 'customer/select_img.html', context)

def selected_ad_home(request, a_id):
	ad_obj = adtype.objects.get(id=a_id)
	ad_name = ad_obj.title
	ad_obj = adtype.objects.filter(title=ad_name)
	context = {'result': ad_obj}
	return render(request, 'customer/select_img.html', context)

def custome_order(request):
	if request.method == "POST":
		title = request.POST.get('title')
		agency = request.POST.get('agency')
		size = request.POST.get('size')
		pageno = request.POST.get('pageno')
		mode = request.POST.get('mode')
		
		agency_obj=ad_agency.objects.get(agency_name=agency)
		size_obj=customize_size.objects.get(size=size,agency=agency_obj)
		price=size_obj.price

		request.session['size'] = size
		request.session['pageno'] = pageno
		request.session['title'] = title
		request.session['agency'] = agency
		request.session['mode'] = mode
		request.session['price'] = price
		# print("agency = ",request.session['agency'])

	return render(request, 'customer/order.html')


def confirm_order_page(request):
	  return render(request,"customer/order_confirm.html")

def order(request):
	id = request.POST.get('id')
	result = adtype.objects.get(pk=id)
	co_id = result.agency_id.id
	# company_id = Company.objects.get(user_id=co_id)
	# cid = company_id.idf
	request.session['agency_id'] = co_id
	context = {'result' : result}
	return render(request,'customer/order.html',context)

def order_store(request, id):
	result = adtype.objects.get(pk=id)

	image = request.FILES['image']
	mylocation = os.path.join(settings.MEDIA_ROOT, 'user_ads')
	obj = FileSystemStorage(location=mylocation)
	obj.save(image.name, image)

	size=request.POST.get('size')
	page_no=request.POST.get('pageno')
	mode=request.POST.get('mode')
	orderdate = request.POST['date']
	subject = request.POST['subject']
	description = request.POST['description']

	co_id = result.agency_id.id
	agency = ad_agency.objects.get(id=co_id)

	cid = request.session['customer_id']
	cus_id = customer.objects.get(id=cid)
	price = int(result.price)
	request.session['price'] = price

	Order.objects.create(
		size=size,
		page_no=page_no,
		mode=mode,
		publish_date=orderdate,
		subject=subject,
		description=description,
		image=image,
		price=price,
		ad_agency=agency,
		customers=cus_id
	)

	return render(request, "customer/payment.html")

def custome_order_store(request):
	size = request.session['size']
	page_no = request.session['pageno']
	mode = request.session['mode']
	title=request.session['title']
	agency=request.session['agency']
	price=request.session['price']

	image = request.FILES['image']
	mylocation = os.path.join(settings.MEDIA_ROOT, 'user_ads')
	obj = FileSystemStorage(location=mylocation)
	obj.save(image.name, image)

	orderdate = request.POST['date']
	subject = request.POST['subject']
	description = request.POST['description']

	
	agency = ad_agency.objects.get(agency_name=request.session['agency'])

	cid = request.session['customer_id']
	cus_id = customer.objects.get(id=cid)
	price=request.session['price']
	price = int(price)
	request.session['price'] = price


	Order.objects.create(
		size=size,
		page_no=page_no,
		mode=mode,
		publish_date=orderdate,
		subject=subject,
		description=description,
		image=image,
		price=price,
		ad_agency=agency,
		customers=cus_id
	)

	return render(request, "customer/payment.html")

def payment_process(request):
	fname=request.session['fname']
	lname=request.session['lname']
	email=request.session['email']
	email_subject = "Order Placed!!"
	email_message = f"Hello {fname} {lname},\n\nThis is from arms. Your order has been placed successfully. Thank you for giving an order!!"
	from_email = settings.EMAIL_HOST_USER
	recipient_list = [email]
	send_mail(email_subject, email_message, from_email, recipient_list, fail_silently=False)
	return render(request,"customer/paymentsuccessfull.html")

def booking(request):
	context = {}
	return render(request,'customer/booking.html',context)

def myorder_page(request):
	customer_obj = customer.objects.get(id=request.session['customer_id'])
	order_obj = Order.objects.filter(customers=customer_obj).order_by('-id')
	current_date=datetime.datetime.now()

	context = {
		'order_obj': order_obj,
		'current_date':current_date
	}
	return render(request, 'customer/myorder.html', context)

def success(request):
	context = {}
	return render(request,'customer/success.html',context)

def profile_edit_page(request):
	customer_obj=customer.objects.get(id=request.session['customer_id'])
	return render(request,"customer/edit.html",{'customer_obj':customer_obj})

def edit_action(request):
	fname=request.POST.get('fname')
	lname=request.POST.get('lname')
	email=request.POST.get('email')
	phone=request.POST.get('phone')
	address1=request.POST.get('address1')
	address2=request.POST.get('address2')

	customer_obj=customer.objects.get(id=request.session['customer_id'])
	customer_obj.firstname=fname
	customer_obj.lastname=lname
	customer_obj.phone=phone
	customer_obj.address1=address1
	customer_obj.save()
	request.session['fname']=fname
	request.session['lname']=lname
	request.session['phone']=phone
	request.session['address1']=address1
	request.session['address2']=address2

	message="Your profile has been edited!"
	return render(request,"customer/profile.html",{'customer_obj':customer_obj,'msg':message})


def index(request):
	agency_obj=ad_agency.objects.all()
	agency_array=[]
	for i in agency_obj:
		agency_array.append(i.agency_name)
	
	ad_obj = adtype.objects.filter(agency_id=14)
	agency_obj1=ad_agency.objects.all()
	cat_obj=ad_category.objects.all()
	context = {
		'agency_array':agency_array,
		'ad_obj': ad_obj,
		'agency_obj1':agency_obj1,
		'cat_obj':cat_obj,
	}
	return render(request, 'customer/index.html', context)

def select_cateogry(request,c_id):
	agency_obj=ad_agency.objects.all()
	cat_obj=ad_category.objects.all()
	ad_obj=adtype.objects.filter(category=c_id,agency_id=14)
	context={
		  'agency_obj':agency_obj,
		  'ad_obj':ad_obj,
		  'cat_obj':cat_obj,
		  'scroll_to_about':True
	 }
	return render(request,"customer/ad_category.html",context)

def register_customer(request):
	message = None
	
	if request.method == "POST":
		firstname = request.POST.get('fname')
		lastname = request.POST.get('lname')
		email = request.POST.get('email')
		phone = request.POST.get('phone')
		address1 = request.POST.get('address1')
		address2 = request.POST.get('address2')
		city_name = request.POST.get('city')
		state_name = request.POST.get('state')
		zipcode = request.POST.get('zipcode')
		password = request.POST.get('password')
		cpassword = request.POST.get('cpassword')

		request.session['fname'] = firstname
		request.session['lname'] = lastname
		request.session['email'] = email
		request.session['phone'] = phone
		request.session['address1'] = address1
		request.session['address2'] = address2
		request.session['state'] = state_name
		request.session['city'] = city_name
		request.session['zipcode'] = zipcode
		state_obj=state.objects.all()
		city_obj=city.objects.all()
		user_obj = customer.objects.filter(email=email)
		if user_obj:
			message = "Email id already exists"
			context = {
				'message': message,
				'state_obj':state_obj,
				'city_obj':city_obj
			}
			return render(request, "customer/reg1.html", context)
		else:
			if password == cpassword:
				otp = sendOtp(request.session["email"])
				request.session['otp'] = otp
				hash_password = make_password(password)
				request.session['password'] = hash_password
				message = "Registration successful!!, Please login here."
				return render(request, "customer/otpverify.html", {'email':email})
			else:
				message = "Password and confirm password must be the same"
				return render(request, "customer/reg1.html", {'message': message,'state_obj':state_obj,'city_obj':city_obj})
	return render(request, "customer/reg1.html", {'message': message,'state_obj':state_obj,'city_obj':city_obj})

def sendOtp(e_mail):
    subject="OTP Verification!!"
    otp=randint(1000,9999)
    message = f"Dear customer, This is from arms, Thank you for registering in our website!!Your one-time verification code is {otp}."
    from_email=settings.EMAIL_HOST_USER
    recipient_list = [e_mail]
    send_mail(subject,message,from_email,recipient_list,fail_silently=False)
    return otp

def optVerify(request):
    uotp = int(request.POST['otp'])
    if int(request.session["otp"]) == uotp:
        user_obj2 = customer.objects.create(firstname=request.session['fname'], lastname=request.session['lname'], email=request.session['email'], phone=request.session['phone'], address1=request.session['address1'], address2=request.session['address2'], city=request.session['city'], state=request.session['state'], zipcode=request.session['zipcode'], password=request.session['password'])
        user_obj2.save()
        message1 = "OTP Verify successfully!"
        return render(request, "customer/login.html", {'message': message1, 'success': True})
    else:
        message2 = "OTP is incorrect"
        return render(request, "customer/otpverify.html", {'msg2': message2,'email':request.session['email']})


def loginUser(request):
    if request.method == "POST":
        email = request.POST['email']
        password = request.POST['password']

        try:
            customer_obj = customer.objects.get(email=email)
            if customer_obj:
                hash_password = check_password(password, customer_obj.password)
                if hash_password:
                    request.session['customer_id'] = customer_obj.id
                    request.session['fname'] = customer_obj.firstname
                    request.session['lname'] = customer_obj.lastname
                    request.session['email'] = customer_obj.email
                    request.session["islogin"] = True
                    message = "Login Successful!"
                    return redirect('/')
                else:
                    message = "Password does not match"
                    return render(request, "customer/login.html", {'message': message, 'error': True})
            else:
                message = "User does not exist"
                return render(request, "customer/login.html", {'message': message, 'error': True})
        except ObjectDoesNotExist:
            message = "User does not exist"
            return render(request, "customer/login.html", {'message': message, 'error': True})

    return render(request, "customer/login.html")



def logoutUser(request):
	django_logout(request)
	return redirect('loginUser')

def profile(request):
	customer_obj=customer.objects.get(id=request.session['customer_id'])
	context = {
		 'customer_obj':customer_obj
	}
	return render(request,'customer/profile.html',context)


def feedback_action(request):
	if request.method == 'POST':
		rating = request.POST.get('star')
		feedback_message = request.POST.get('message')
		# print("rating=",rating)
		user_object = customer.objects.get(id=request.session['customer_id'])
		feedback_object = feedback.objects.create(message = feedback_message,rating = rating,user_id = user_object)
		feedback_object.save()
		fname = user_object.firstname
		lname = user_object.lastname 
		subject = "Feedback and Rating"
		email_message = f"Thank You {fname} {lname} for giving your valuable feedback and ratings!! keep touch with us"
		from_email = settings.EMAIL_HOST_USER
		message = "Your feedback and rating sent successfully"
		recipient_list = [user_object.email]
		send_mail(subject,email_message,from_email,recipient_list,fail_silently=False)
		return render(request,'customer/feedback.html',{'msg':message})
	return render(request,'customer/feedback.html')

def contactus_action(request):
    if request.method == 'POST':
        myname = request.POST.get('name')
        myemail = request.POST.get('email')
        mycontact = request.POST.get('contact')
        mymessage = request.POST.get('message')
        if request.session.get('islogin', False):
            customer_id = request.session['customer_id']
            c_obj = customer.objects.get(id=customer_id)
            result = inquiry.objects.create(name=myname, email=myemail, contact=mycontact, message=mymessage, User_object=c_obj)
        else:
            result = inquiry.objects.create(name=myname, email=myemail, contact=mycontact, message=mymessage)
        msg = "inquiry send successfully"
        context = {
            'msg': msg
        }
        result.save()
        return render(request, 'customer/contact.html', context)
    return render(request, 'customer/contact.html')
