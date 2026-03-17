import datetime
import smtplib
from email.mime.text import MIMEText

from django.core.files.storage import FileSystemStorage
from django.db.models import Q
from django.http import HttpResponse, JsonResponse
from django.shortcuts import render, redirect

# Create your views here.
from my_app.models import *
from .AI import sentiment_scores

def login(request):
    return render(request,'loginindex.html')

def login_post(request):
    name=request.POST['textfield']
    password=request.POST['textfield2']
    user = login_table.objects.filter(user_name=name, password=password)

    if user.exists():
        user1=login_table.objects.get(user_name=name,password=password)
        request.session['login'] = 1
        if user1.type == 'admin':
            return redirect('/admin_home')
        else:
            return HttpResponse('''<script> alert('Incorrect Username or Password');window.location='/';</script>''')
    else:
        return HttpResponse('''<script> alert('Incorrect Username or Password ');window.location='/';</script>''')


def logout(request):
    request.session['login'] = 0
    print("llllog",request.session['login'])
    return redirect('/')


def view_complaint(request):

    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')

    request.session['head'] = "COMPLAINTS"


    a=complaint_table.objects.all()
    return render(request,'administration/complaint.html',{'data':a})

def admin_home(request):
    a=jobprovider_table.objects.all()
    cc=a.count()
    request.session['jp']=cc


    b=jobseeker_table.objects.all()
    dd=b.count()
    request.session['js']=dd


    c=complaint_table.objects.all()
    ee=c.count()
    request.session['ct'] = ee

    d = jobvaccancy_table.objects.all()
    ff = d.count()
    request.session['jv'] = ff
    return render(request,'administration/admin_home.html',{'jp':cc,'js':dd,'ct':ee,'jv':ff})


def job_history(request):
    request.session['head'] = "JOB HISTORY"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a=jobvaccancy_table.objects.all()
    return  render(request,'administration/job_history.html',{'data':a})

def feedback(request):
    request.session['head'] = "FEEDBACK"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a=feedback_table.objects.all()
    return render(request,'administration/feedback.html',{'data':a})


def appfeedback(request):
    request.session['head'] = "APP FEEDBACK"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a=appfeedback_table.objects.all()
    return render(request,'administration/appfeedback.html',{'data':a})

def send_reply(request,id):
    request.session['head'] = "SEND REPLAY"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a=complaint_table.objects.get(id=id)
    return render(request,'administration/send_reply.html',{'data':a})

def send_reply_post(request):
    id=request.POST['id']
    reply=request.POST['textarea']

    a=complaint_table.objects.get(id=id)
    a.reply=reply
    a.save()
    return HttpResponse('''<script> alert('Replied Succesfull');window.location='/view_complaint';</script>''')


def upload_license(request):
    request.session['head'] = "UPLOAD LICENSE"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    return render(request,'administration/upload_license.html')

def verify_provider(request):
    request.session['head'] = "VERIFY PROVIDER"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a=jobprovider_table.objects.all()
    return render(request,'administration/verify.html',{'data':a})


def accept_job_provider(request,id):
    a=login_table.objects.filter(id=id).update(type="jobprovider")

    b=jobprovider_table.objects.filter(LOGIN_id=id).update(status="approved")
    return HttpResponse('''<script> alert('Approved');window.location='/verify_provider';</script>''')


def reject_job_provider(request, id):
    a = login_table.objects.filter(id=id).update(type="pending")

    b = jobprovider_table.objects.filter(LOGIN_id=id).update(status="rejected")
    return HttpResponse('''<script> alert('Rejected');window.location='/verify_provider';</script>''')



def verify_jobseeker(request):
    request.session['head'] = "SEEKER"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a = jobseeker_table.objects.all()
    return render(request,'administration/verify seeker.html',{'data':a})


def block_seeker(request, id):
    a = login_table.objects.filter(id=id).update(type="block")

    b = jobseeker_table.objects.filter(LOGIN_id=id).update(status="Block")
    return HttpResponse('''<script> alert('Blocked');window.location='/verify_jobseeker';</script>''')


def unblock_seeker(request, id):
    a = login_table.objects.filter(id=id).update(type="jobseeker")

    b = jobseeker_table.objects.filter(LOGIN_id=id).update(status="UnBlock")
    return HttpResponse('''<script> alert('UnBlocked');window.location='/verify_jobseeker';</script>''')


def verify_provider_block__unblock(request):
    request.session['head'] = "BLOCK AND UNCLOCK"
    if request.session['login'] == 0:
        return HttpResponse('''<script> alert('session expired please login ');window.location='/';</script>''')
    a = jobprovider_table.objects.all()
    return render(request,'administration/block_or_unblock_provider.html',{'data':a})



def block_provider(request,id):
    a = login_table.objects.filter(id=id).update(type="block")

    b = jobprovider_table.objects.filter(LOGIN_id=id).update(status="Block")
    return HttpResponse('''<script> alert('Blocked');window.location='/verify_provider';</script>''')

def unblock_provider(request,id):
    a = login_table.objects.filter(id=id).update(type="jobprovider")

    b = jobprovider_table.objects.filter(LOGIN_id=id).update(status="jobprovider")
    return HttpResponse('''<script> alert('UnBlocked');window.location='/verify_provider';</script>''')



def view_app_feedback(request):
    try:
        feedback_list = appfeedback_table.objects.all().order_by('-date')

        feedback_data = [
            {
                'id': feedback.id,
                'user': feedback.LOGIN.user_name,  # Assuming LOGIN model has a 'username' field
                'feedback': feedback.feedback,
                'type': feedback.type,
                'date': feedback.date.strftime('%Y-%m-%d'),
            }
            for feedback in feedback_list
        ]

        return render(request, 'administration/appfeedback.html', {'feedbacks': feedback_data})

    except Exception as e:
        return JsonResponse({'status': 'error', 'message': str(e)})




#____________________________job provider--------------------------------


def JobproviderRegistrationcode(request):
    name=request.POST["name"]
    email=request.POST["email"]
    phone=request.POST["phone"]
    pin=request.POST["pin"]
    place=request.POST["place"]

    uname=request.POST["uname"]
    passw=request.POST["password"]

    license = request.FILES["license"]
    fs=FileSystemStorage()
    fsave=fs.save(license.name,license)

    logo=request.FILES["logo"]
    fs1 = FileSystemStorage()
    fsave1 = fs1.save(logo.name, logo)

    print(logo, "ggggggggg====================")
    ob=login_table()
    ob.user_name=uname
    ob.password=passw
    ob.type="pending"
    ob.save()

    obb=jobprovider_table()
    obb.LOGIN=ob
    obb.name=name
    obb.email=email
    obb.phone=phone

    obb.pin=pin
    obb.logo=fsave1
    obb.status='pending'
    obb.place=place
    obb.license=fsave

    obb.save()
    return JsonResponse({"task":"ok","pid":obb.id})

    # ____________________________job seeker--------------------------------

#-----------------------------------------------------------------------------------------------------------------------


def jobseerker_registration(request):
    name=request.POST["name"]
    email=request.POST["email"]
    phone=request.POST["phone"]
    qualification=request.POST["qualificataion"]
    experience= request.POST["experience"]
    place = request.POST["place"]
    age = request.POST["age"]
    proof = request.FILES["proof"]
    photo = request.FILES["photo"]
    uname = request.POST["uname"]
    passw = request.POST["passw"]
    status = "pending"

    proof = request.FILES["proof"]
    fs = FileSystemStorage()
    fsave = fs.save(proof.name, proof)

    photo = request.FILES["photo"]
    fs1 = FileSystemStorage()
    fsave1 = fs1.save(photo.name, photo)


    ob = login_table()
    ob.user_name = uname
    ob.password = passw
    ob.type = "jobseeker"
    ob.save()

    obb = jobseeker_table()
    obb.LOGIN = ob
    obb.name = name
    obb.place=place
    obb.email = email
    obb.phone = phone
    obb.qualification = qualification
    obb.experience = experience
    obb.status = status
    obb.age = age
    obb.proof = fsave
    obb.photo = fsave1
    obb.save()

    return JsonResponse({"task": "valid"})


def android_login(request):
    name = request.POST['username']
    password = request.POST['psw']

    user = login_table.objects.filter(user_name=name, password=password)
    if user.exists():
        user1 = login_table.objects.get(user_name=name, password=password,)
        if user1.type == 'jobseeker':
            obj = jobseeker_table.objects.get(LOGIN__id=user1.id)
            return JsonResponse({"status": "ok","type":user1.type,'lid':str(user1.id),"sid":str(obj.id),"img":obj.photo.url})

        elif user1.type == 'jobprovider':
            obj=jobprovider_table.objects.get(LOGIN__id=user1.id)

            return JsonResponse({"status": "ok","type":user1.type,'lid':str(user1.id),"jid":str(obj.id),"img":obj.logo.url})
        else:
            return JsonResponse({"status": "no"})


    else:
        return JsonResponse({"status": "no"})

# def Jobprovider_addvaccancy(request):
#     print (request.POST)
#     jpid = request.POST['jpid']
#     print(jpid,"ikk")
#
#     jobdescription = request.POST['jobdescription']
#     jobtimefrom = request.POST['jobtimefrom']
#     jobtimeto = request.POST['jobtimeto']
#
#
#     salary = request.POST['salary']
#     lattitude = request.POST['lattitude']
#     longitude = request.POST['longitude']
#     datefrom = request.POST['datefrom']
#     dateto = request.POST['dateto']
#
#     ob=jobvaccancy_table()
#     ob.JOB_PROVIDERS_id=jobprovider_table.objects.get(LOGIN_id=jpid)
#     ob.jobdescription=jobdescription
#     ob.jobtimefrom=jobtimefrom
#     ob.jobtimeto=jobtimeto
#     ob.status="avilable"
#     ob.salary=salary
#     ob.lattitude=lattitude
#     ob.longitude=longitude
#     ob.datefrom=datefrom
#     ob.dateto=dateto
#     ob.save()
#     return JsonResponse({"task": "ok"})
#


def Jobprovider_addvaccancy(request):
    print(request.POST)
    jpid = request.POST.get('jpid')
    if not jpid:
        return JsonResponse({"error": "Invalid jpid"}, status=400)

    try:
        job_provider = jobprovider_table.objects.get(LOGIN_id=jpid)
    except jobprovider_table.DoesNotExist:
        return JsonResponse({"error": "Job provider not found"}, status=404)

    jobdescription = request.POST.get('jobdescription', '')
    jobtimefrom = request.POST.get('jobtimefrom', '')
    jobtimeto = request.POST.get('jobtimeto', '')
    salary = request.POST.get('salary', '')
    noof_vaccancy = request.POST.get('noof_vaccancy', '')
    jobnumber = request.POST.get('jobnumber', '')
    datefrom = request.POST.get('datefrom', '')
    dateto = request.POST.get('dateto', '')

    ob = jobvaccancy_table()
    ob.JOB_PROVIDERS_id = job_provider.id  # Assign the primary key
    ob.jobdescription = jobdescription
    ob.jobtimefrom = jobtimefrom
    ob.jobtimeto = jobtimeto
    ob.status = "available"
    ob.salary = salary
    ob.noof_vaccancy = noof_vaccancy
    ob.jobnumber = jobnumber
    ob.datefrom = datefrom
    ob.dateto = dateto
    ob.save()

    return JsonResponse({"task": "ok"})




# def viewjob(request):
#     lid=request.POST['lid']
#     print(lid,"hjjjjjjjjjj")
#     from django.utils import timezone
#     from datetime import timedelta
#     current_time = datetime.datetime.now().today()
#     print(current_time,"llllllll")
#     formatted_time = current_time.strftime("%Y-%m-%d")
#     print(current_time, "llllllll")
#     ob = jobvaccancy_table.objects.filter(
#         JOB_PROVIDERS__id=lid,
#         datefrom__lte=formatted_time,
#         dateto__gte=formatted_time
#     )
#     print(len(ob),"hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh")
#
#     # ob=jobvaccancy_table.objects.filter(JOB_PROVIDERS__id=lid)
#     print(ob,"hhhhhhhhhhhhhhhh")
#     mdata=[]
#     for i in ob:
#         data={'jobdescription':i.jobdescription,'jobtimefrom':i.jobtimefrom,'jobtimeto':i.jobtimeto,'dateto':i.dateto,'salary':i.salary,'lattitude':i.lattitude,'id':i.id,'longitude':i.longitude, 'status':i.status,'datefrom':i.datefrom}
#         mdata.append(data)
#         print(mdata,"kkkkkkkk")
#         print(mdata)
#     return JsonResponse({"status":"ok","data":mdata})



# def viewjob(request):
#     lid=request.POST['lid']
#     print(lid,"hjjjjjjjjjj")
#     date=datetime.datetime.now().today()
#     print(date)
#
#
#     a=jobvaccancy_table.objects.filter(Q(JOB_PROVIDERS__LOGIN_id=lid,datefrom=date)|Q(JOB_PROVIDERS__LOGIN_id=lid,dateto__gte=date))
#     print(a,'providerrrrr')
#
#     l=[]
#     for i in a:
#         l.append({'jobdescription': i.jobdescription, 'jobtimefrom': i.jobtimefrom, 'jobtimeto': i.jobtimeto,
#                 'dateto': i.dateto, 'salary': i.salary, 'lattitude': i.lattitude, 'id': i.id, 'longitude': i.longitude,
#                 'status': i.status, 'datefrom': i.datefrom})
#     print(l)
#     return JsonResponse({"status": "ok", "data": l})



from django.http import JsonResponse
from django.db.models import Q
import datetime


def viewjob(request):
    from datetime import datetime
    # Get the 'lid' (job provider ID) from the POST request
    lid = request.POST['lid']
    aa=jobprovider_table.objects.get(LOGIN_id=lid)
    print(aa,'providerrrrr')
    print(lid, "hjjjjjjjjjj")

    today = datetime.today()
    print(today)

    vacancies = jobvaccancy_table.objects.filter(
        Q(JOB_PROVIDERS__LOGIN_id=lid, datefrom__gte=today) |
        Q(JOB_PROVIDERS__LOGIN_id=lid, dateto__gte=today)
    )


    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'jobdescription': vacancy.jobdescription,
            'jobtimefrom': vacancy.jobtimefrom,
            'jobtimeto': vacancy.jobtimeto,
            'dateto': vacancy.dateto,
            'salary': vacancy.salary,
            'noof_vaccancy': vacancy.noof_vaccancy,
            'id': vacancy.id,
            'jobnumber': vacancy.jobnumber,
            'status': vacancy.status,
            'datefrom': vacancy.datefrom
        })

    print(vacancy_list)

    # Return the response in JSON format
    return JsonResponse({"status": "ok", "data": vacancy_list})


def user_view_profile(request):
    lid=request.POST['lid']
    i=jobprovider_table.objects.get(LOGIN__id=lid)

    return JsonResponse({'status':'ok','name': i.name, 'photo': i.logo.url, 'email': i.email, 'phone': i.phone,
        'pin': i.pin, 'id': i.id, "place": i.place})


def Jobprovider_addvaccancy_long(request):
    jobdescription = request.POST['jobdescription']
    jobtimefrom = request.POST['jobtimefrom']
    jobtimeto = request.POST['jobtimeto']
    salary = request.POST['salary']
    noof_vaccancy = request.POST['noof_vaccancy']
    jobnumber = request.POST['jobnumber']
    datefrom = request.POST['datefrom']
    dateto = request.POST['dateto']
    experience = request.POST['experience']
    qualification = request.POST['qualification']
    job_provider=jobprovider_table.objects.get(id=request.POST['jpid'])
    ob = joblongterm_table()
    ob.JOB_PROVIDERS_id = job_provider.id
    ob.jobdescription = jobdescription
    ob.jobtimefrom = jobtimefrom
    ob.jobtimeto = jobtimeto
    ob.status = "avilable"
    ob.salary = salary
    ob.noof_vaccancy = noof_vaccancy
    ob.jobnumber = jobnumber
    ob.datefrom = datefrom
    ob.dateto = dateto
    ob.experience = experience
    ob.qualification = qualification
    ob.save()

    return JsonResponse({"status":"ok"})


def forgot_password(request):
    print(request.POST)
    try:
        print("1")
        print(request.POST)
        email = request.POST['email']
        print(email)
        s=login_table.objects.get(user_name=email)
        # qry = "SELECT `login`.`password` FROM `student`  JOIN `login` ON `login`.`L_id` = `student`.`L_id` WHERE email=%s"
        # s = selectone(qry, email)
        print(s, "=============")
        if s is None:

            return JsonResponse({'task': 'invalid email'})
        else:
            try:
                gmail = smtplib.SMTP('smtp.gmail.com', 587)
                gmail.ehlo()
                gmail.starttls()
                gmail.login(''
                            'arshannizarkp@gmail.com', 'qzdh avud pvht wfcg')
                print("login=======")
            except Exception as e:
                print("Couldn't setup email!!" + str(e))
            msg = MIMEText("Your new password id : " + str(s.password))
            print(msg)
            msg['Subject'] = 'Partime'
            msg['To'] = email
            msg['From'] = 'arshannizarkp@gmail.com.com'

            print("ok====")

            try:
                gmail.send_message(msg)
                print("success")
            except Exception as e:
                print("invalid...",e)
                return JsonResponse({'task': 'invalid email'})
            return JsonResponse({'task': 'valid'})
    except Exception as e:
        print(e)
        return JsonResponse({'task': 'invalid'})

# def edit_jobpost(request):
#         id=request.POST["id"]
#         ob=jobvaccancy_table.objects.get(id=id)
#
#         jobdescription=request.POST["jobdescription"]
#         ob.jobdescription=jobdescription
#         jobtimefrom = request.POST["jobtimefrom"]
#         ob.jobtimefrom = jobtimefrom
#         jobtimeto = request.POST["jobtimeto"]
#         ob.jobtimeto = jobtimeto
#         salary = request.POST["salary"]
#         ob.salary = salary
#         lattitude = request.POST["lattitude"]
#         ob.lattitude = lattitude
#         longitude = request.POST["longitude"]
#         ob.longitude = longitude
#         datefrom = request.POST["datefrom"]
#         ob.datefrom = datefrom
#         dateto = request.POST["dateto"]
#         ob.dateto = dateto
#         ob.save()
#         return JsonResponse({'status':'ok'})

from django.utils.timezone import now
from datetime import datetime, timedelta
from django.http import JsonResponse


def edit_jobpost(request):
    id = request.POST["id"]
    ob = jobvaccancy_table.objects.get(id=id)

    # Extract job start time and date
    jobtimefrom_str = request.POST["jobtimefrom"]  # "02:30 PM" or "14:30"
    datefrom_str = request.POST["datefrom"]  # "YYYY-MM-DD"

    # Convert jobtimefrom to a time object (handles 12-hour AM/PM format)
    if "AM" in jobtimefrom_str or "PM" in jobtimefrom_str:
        job_time_from = datetime.strptime(jobtimefrom_str, "%I:%M %p").time()
    else:
        job_time_from = datetime.strptime(jobtimefrom_str, "%H:%M").time()

    # Convert datefrom string to a date object
    date_from = datetime.strptime(datefrom_str, "%Y-%m-%d").date()

    # Combine date and time to form a full datetime object
    job_start_datetime = datetime.combine(date_from, job_time_from)

    # Get the current datetime (timezone-aware)
    current_datetime = datetime.strptime(str(now()).split(".")[0], "%Y-%m-%d %H:%M:%S")

    # Check if editing is allowed (must be at least 6 hours before job start time)
    if current_datetime > job_start_datetime - timedelta(hours=6):
        return JsonResponse({'status': 'error', 'message': 'Job cannot be edited within 6 hours of starting.'})

    # Update job details
    ob.jobdescription = request.POST["jobdescription"]
    ob.jobtimefrom = jobtimefrom_str
    ob.jobtimeto = request.POST["jobtimeto"]
    ob.salary = request.POST["salary"]
    ob.noof_vaccancy = request.POST["noof_vaccancy"]
    ob.jobnumber = request.POST["jobnumber"]
    ob.datefrom = datefrom_str
    ob.dateto = request.POST["dateto"]

    ob.save()
    return JsonResponse({'status': 'ok'})



from django.utils.timezone import now
from datetime import datetime, timedelta
from django.http import JsonResponse

def delete_jobpost(request):
    id = request.POST["id"]
    ob = jobvaccancy_table.objects.get(id=id)

    # Extract job start time and date
    jobtimefrom_str = ob.jobtimefrom  # Example: "02:30 PM" or "14:30"
    datefrom = ob.datefrom  # Example: "2025-03-14"

    # Convert jobtimefrom to a time object (handles both 12-hour and 24-hour formats)
    if "AM" in jobtimefrom_str or "PM" in jobtimefrom_str:
        job_time_from = datetime.strptime(jobtimefrom_str, "%I:%M %p").time()
    else:
        job_time_from = datetime.strptime(jobtimefrom_str, "%H:%M").time()

    # Combine date and time to form a full datetime object
    job_start_datetime = datetime.combine(datefrom, job_time_from)

    # Get current time
    current_datetime = datetime.strptime(str(now()).split(".")[0], "%Y-%m-%d %H:%M:%S")

    # Check if deletion is allowed (must be at least 6 hours before job start time)
    if current_datetime > job_start_datetime - timedelta(hours=6):
        return JsonResponse({'status': 'error', 'message': 'Job cannot be deleted within 6 hours of starting.'})

    # Proceed with deletion
    ob.delete()
    return JsonResponse({'status': 'ok'})





import datetime

def viewlongjob(request):
    from datetime import datetime
    # Get the 'lid' (job provider ID) from the POST request
    lid = request.POST['lid']
    aa=jobprovider_table.objects.get(LOGIN_id=lid)
    print(aa,'providerrrrr')
    print(lid, "hjjjjjjjjjj")

    today = datetime.today()
    print(today)

    vacancies = joblongterm_table.objects.filter(
        Q(JOB_PROVIDERS__LOGIN_id=lid, datefrom__gte=today) |
        Q(JOB_PROVIDERS__LOGIN_id=lid, dateto__gte=today)
    )


    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'jobdescription': vacancy.jobdescription,
            'jobtimefrom': vacancy.jobtimefrom,
            'jobtimeto': vacancy.jobtimeto,
            'dateto': vacancy.dateto,
            'salary': vacancy.salary,
            'noof_vaccancy': vacancy.noof_vaccancy,
            'id': vacancy.id,
            'jobnumber': vacancy.jobnumber,
            'status': vacancy.status,
            'datefrom': vacancy.datefrom,
            'qualification':vacancy.qualification,
            'experience':vacancy.experience
        })

    print(vacancy_list)

    # Return the response in JSON format
    return JsonResponse({"status": "ok", "data": vacancy_list})



def edit_longterm_jobpost(request):
        id = request.POST["id"]
        ob = joblongterm_table.objects.get(id=id)
        jobdescription = request.POST["jobdescription"]
        ob.jobdescription = jobdescription

        jobtimefrom = request.POST["jobtimefrom"]
        ob.jobtimefrom = jobtimefrom

        jobtimeto = request.POST["jobtimeto"]
        ob.jobtimeto = jobtimeto

        salary = request.POST["salary"]
        ob.salary = salary

        noof_vaccancy = request.POST["noof_vaccancy"]
        ob.noof_vaccancy = noof_vaccancy

        jobnumber = request.POST["jobnumber"]
        ob.jobnumber = jobnumber

        datefrom = request.POST["datefrom"]
        ob.datefrom = datefrom

        dateto = request.POST["dateto"]
        ob.dateto = dateto

        experience = request.POST["experience"]
        ob.experience = experience

        qualification = request.POST["qualification"]
        ob.qualification = qualification

        ob.save()
        return JsonResponse({'status': 'ok'})



def delete_long_jobpost(request):
    id = request.POST["id"]
    ob = joblongterm_table.objects.get(id=id)
    ob.delete()
    return JsonResponse({'status': 'ok'})



def job_history_all(request):
    # Get the 'lid' (job provider ID) from the POST request
    lid = request.POST['lid']
    aa = jobprovider_table.objects.get(LOGIN_id=lid)
    print(aa, 'providerrrrr')
    print(lid, "hjjjjjjjjjj")

    # Fetch all vacancies for the job provider, without filtering by date
    vacancies = jobvaccancy_table.objects.filter(JOB_PROVIDERS__LOGIN_id=lid)

    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'jobdescription': vacancy.jobdescription,
            'jobtimefrom': vacancy.jobtimefrom,
            'jobtimeto': vacancy.jobtimeto,
            'dateto': vacancy.dateto,
            'salary': vacancy.salary,
            'noof_vaccancy': vacancy.noof_vaccancy,
            'id': vacancy.id,
            'jobnumber': vacancy.jobnumber,
            'status': vacancy.status,
            'datefrom': vacancy.datefrom
        })

    print(vacancy_list)
    return JsonResponse({"status": "ok", "data": vacancy_list})

def job_history_long(request):
    lid = request.POST['lid']
    aa = jobprovider_table.objects.get(LOGIN_id=lid)
    print(aa, 'providerrrrr')
    print(lid, "hjjjjjjjjjj")

    # Fetch all vacancies for the job provider, without filtering by date
    vacancies = joblongterm_table.objects.filter(JOB_PROVIDERS__LOGIN_id=lid)

    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'jobdescription': vacancy.jobdescription,
            'jobtimefrom': vacancy.jobtimefrom,
            'jobtimeto': vacancy.jobtimeto,
            'dateto': vacancy.dateto,
            'salary': vacancy.salary,
            'noof_vaccancy': vacancy.noof_vaccancy,
            'id': vacancy.id,
            'jobnumber': vacancy.jobnumber,
            'status': vacancy.status,
            'datefrom': vacancy.datefrom,
            'qualification': vacancy.qualification,
            'experience': vacancy.experience
        })

    print(vacancy_list)
    return JsonResponse({"status": "ok", "data": vacancy_list})


#=================================Jobseeker=====================================#

# import datetime

def view_short_long_home_search(request):
    lid = request.POST['lid']
    type =request.POST['type']

    print(request.POST)
    if type == 'shortterm':

        today = datetime.now().today()
        print(today)

        vacancies = jobvaccancy_table.objects.filter(
            Q(JOB_PROVIDERS__LOGIN_id=lid, datefrom__gte=today) |
            Q(JOB_PROVIDERS__LOGIN_id=lid, dateto__gte=today)
        )

        vacancy_list = []
        for vacancy in vacancies:
            vacancy_list.append({
                'jobdescription': vacancy.jobdescription,
                'jobtimefrom': vacancy.jobtimefrom,
                'jobtimeto': vacancy.jobtimeto,
                'dateto': vacancy.dateto,
                'salary': vacancy.salary,
                'id': vacancy.id,
                'status': vacancy.status,
                'datefrom': vacancy.datefrom,
            })

        print(vacancy_list,"---")
        return JsonResponse({"status": "ok","data": vacancy_list})
    elif type == 'longterm':

        today = datetime.now().date()
        print(today)

        vacancies = joblongterm_table.objects.filter(
            Q(JOB_PROVIDERS__LOGIN_id=lid, datefrom__gte=today) |
            Q(JOB_PROVIDERS__LOGIN_id=lid, dateto__gte=today)
        )

        vacancy_list = []
        for vacancy in vacancies:
            vacancy_list.append({
                'jobdescription': vacancy.jobdescription,
                'jobtimefrom': vacancy.jobtimefrom,
                'jobtimeto': vacancy.jobtimeto,
                'dateto': vacancy.dateto,
                'salary': vacancy.salary,
                'id': vacancy.id,
                'status': vacancy.status,
                'datefrom': vacancy.datefrom,
            })

        print("888888")
        return JsonResponse({"status": "ok","data": vacancy_list})
    else:
        return JsonResponse({"status": "no"})

def seekerview_shortjobs(request):
    from datetime import datetime
    today = datetime.today()
    print(today)

    # vacancies = jobvaccancy_table.objects.filter(
    #     Q(datefrom__gte=today) |
    #     Q( dateto__gte=today)
    # )
    #
    # vacancy_list = []
    # for vacancy in vacancies:
    #     vacancy_list.append({
    #         'cname': vacancy.JOB_PROVIDERS.name,
    #         'logo': str(vacancy.JOB_PROVIDERS.logo.url),
    #         'jobdescription': vacancy.jobdescription,
    #         'jobtimefrom': vacancy.jobtimefrom,
    #         'jobtimeto': vacancy.jobtimeto,
    #         'dateto': vacancy.dateto,
    #         'salary': vacancy.salary,
    #         'id': vacancy.id,
    #         'status': vacancy.status,
    #         'datefrom': vacancy.datefrom,
    #         'lattitude': vacancy.lattitude,
    #         'longitude':vacancy.longitude
    #     })

    # print(vacancy_list, "---")


    lat1 = float(request.POST['lat'])
    lon1 = float(request.POST['lon'])

    print(request.POST)
    from math import sin, cos, sqrt, atan2, radians
    # vacancies = joblongterm_table.objects.filter(
    #     Q(datefrom__gte=today) |
    #     Q(dateto__gte=today)
    # )


    job = jobprovider_table.objects.all()
    vacancy_list = []


    for i in job:
        lat2 = float(i.lattitude)
        lon2 = float(i.longitude)

        print("lat=", lat2, "lon", lon1)
        # Approximate radius of earth in km
        R = 6373.0

        # lat1 = radians(lat1)
        # lon1 = radians(lon1)
        # lat2 = radians(lat2)
        # lon2 = radians(lon2)

        dlon = lon2 - lon1
        dlat = lat2 - lat1

        a = sin(dlat / 2) ** 2 + cos(lat1) * cos(lat2) * sin(dlon / 2) ** 2
        c = 2 * atan2(sqrt(a), sqrt(1 - a))

        distance = R * c
        if distance < 6000:
            vacancies = jobvaccancy_table.objects.filter(
                Q(datefrom__gte=today) |
                Q(dateto__gte=today),JOB_PROVIDERS=i.id
            )


            for vacancy in vacancies:
                vacancy_list.append({
                    'cname': vacancy.JOB_PROVIDERS.name,
                    'logo': str(vacancy.JOB_PROVIDERS.logo.url),
                    'jobdescription': vacancy.jobdescription,
                    'jobtimefrom': vacancy.jobtimefrom,
                    'jobtimeto': vacancy.jobtimeto,
                    'dateto': vacancy.dateto,
                    'salary': vacancy.salary,
                    'id': vacancy.id,
                    'status': vacancy.status,
                    'datefrom': vacancy.datefrom,
                    'noof_vaccancy': vacancy.noof_vaccancy,
                    'jobnumber': vacancy.jobnumber
                })

    return JsonResponse({"status": "ok", "data": vacancy_list})

    # return JsonResponse({"status": "ok", "data": vacancy_list})

def seekerview_longjobs(request):
        # today = datetime.today()
        # print(today)
        #
        # vacancies = joblongterm_table.objects.filter(
        #     Q(datefrom__gte=today) |
        #     Q(dateto__gte=today)
        # )
        #
        # vacancy_list = []
        # for vacancy in vacancies:
        #     vacancy_list.append({
        #         'cname': vacancy.JOB_PROVIDERS.name,
        #         'logo': str(vacancy.JOB_PROVIDERS.logo.url),
        #         'jobdescription': vacancy.jobdescription,
        #         'jobtimefrom': vacancy.jobtimefrom,
        #         'jobtimeto': vacancy.jobtimeto,
        #         'dateto': vacancy.dateto,
        #         'salary': vacancy.salary,
        #         'id': vacancy.id,
        #         'status': vacancy.status,
        #         'datefrom': vacancy.datefrom,
        #         'lattitude': vacancy.lattitude,
        #         'longitude': vacancy.longitude,
        #         'qualification': vacancy.qualification,
        #         'experience': vacancy.experience
        #     })

        today = datetime.today()
        print(today)

        # vacancies = joblongterm_table.objects.filter(
        #     Q(datefrom__gte=today) |
        #     Q(dateto__gte=today)
        # )

        lat1 = float(request.POST['lat'])
        lon1 = float(request.POST['lon'])

        print(request.POST)
        from math import sin, cos, sqrt, atan2, radians
        # vacancies = joblongterm_table.objects.filter(
        #     Q(datefrom__gte=today) |
        #     Q(dateto__gte=today)
        # )


        job=jobprovider_table.objects.all()
        vacancy_list = []
        for i in job :
            lat2 = float(i.lattitude)
            lon2 = float(i.longitude)

            print("lat=", lat2, "lon", lon1)
            # Approximate radius of earth in km
            R = 6373.0

            # lat1 = radians(lat1)
            # lon1 = radians(lon1)
            # lat2 = radians(lat2)
            # lon2 = radians(lon2)

            dlon = lon2 - lon1
            dlat = lat2 - lat1

            a = sin(dlat / 2) ** 2 + cos(lat1) * cos(lat2) * sin(dlon / 2) ** 2
            c = 2 * atan2(sqrt(a), sqrt(1 - a))

            distance = R * c
            if distance < 50000:
                vacancies_li = joblongterm_table.objects.filter(
                    Q(datefrom__gte=today) |
                    Q(dateto__gte=today),JOB_PROVIDERS=i.id
                )
                # ob = rescue_team_table.objects.get(LOGIN=i.LOGIN.id)
                # row = {'id': i.id, 'msg': i.emergency, 'date': i.date, 'lat': i.lat, 'lon': i.lon, 'status': i.status}
                # r.append(row)
                # print(r)
                for vacancy in vacancies_li:
                    vacancy_list.append({
                        'cname': vacancy.JOB_PROVIDERS.name,
                        'logo': str(vacancy.JOB_PROVIDERS.logo.url),
                        'jobdescription': vacancy.jobdescription,
                        'jobtimefrom': vacancy.jobtimefrom,
                        'jobtimeto': vacancy.jobtimeto,
                        'dateto': vacancy.dateto,
                        'salary': vacancy.salary,
                        'id': vacancy.id,
                        'status': vacancy.status,
                        'datefrom': vacancy.datefrom,
                        'noof_vaccancy': vacancy.noof_vaccancy,
                        'jobnumber': vacancy.jobnumber,
                        'qualification': vacancy.qualification,
                        'experience': vacancy.experience
                    })
        return JsonResponse({"status": "ok", "data": vacancy_list})

        # return JsonResponse({"status": "ok", "data": vacancy_list})


def view_requestedjobs(request):
    id = request.POST["id"]

    print(id,"============")
    vacancies = request_table.objects.filter(JOB_SEEKER__LOGIN__id=id)
    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'cname': vacancy.JOB_VACCANCY.JOB_PROVIDERS.name,
            'logo': str(vacancy.JOB_VACCANCY.JOB_PROVIDERS.logo.url),
            'jobdescription': vacancy.JOB_VACCANCY.jobdescription,
            'jobtimefrom': vacancy.JOB_VACCANCY.jobtimefrom,
            'jobtimeto': vacancy.JOB_VACCANCY.jobtimeto,
            'dateto': vacancy.JOB_VACCANCY.dateto,
            'salary': vacancy.JOB_VACCANCY.salary,
            'id': vacancy.id,
            'status': vacancy.status,
            'datefrom': vacancy.JOB_VACCANCY.datefrom,
            'noof_vaccancy': vacancy.JOB_VACCANCY.noof_vaccancy,
            'jobnumber': vacancy.JOB_VACCANCY.jobnumber
        })

    print(vacancy_list, "---")
    return JsonResponse({"status": "ok", "data": vacancy_list})

def view_requestedjobs_long(request):
    lid = request.POST["lid"]

    print(id,"============")
    vacancies = requestlongterm_table.objects.filter(JOB_SEEKER__LOGIN__id=lid)
    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'cname': vacancy.JOB_LONGTERM.JOB_PROVIDERS.name,
            'logo': str(vacancy.JOB_LONGTERM.JOB_PROVIDERS.logo.url),
            'jobdescription': vacancy.JOB_LONGTERM.jobdescription,
            'jobtimefrom': vacancy.JOB_LONGTERM.jobtimefrom,
            'jobtimeto': vacancy.JOB_LONGTERM.jobtimeto,
            'dateto': vacancy.JOB_LONGTERM.dateto,
            'salary': vacancy.JOB_LONGTERM.salary,
            'id': vacancy.id,
            'status': vacancy.status,
            'datefrom': vacancy.JOB_LONGTERM.datefrom,
            'noof_vaccancy': vacancy.JOB_LONGTERM.noof_vaccancy,
            'jobnumber': vacancy.JOB_LONGTERM.jobnumber,
            'qualification': vacancy.JOB_LONGTERM.qualification,
            'experience': vacancy.JOB_LONGTERM.experience

        })

    print(vacancy_list, "---")
    return JsonResponse({"status": "ok", "data": vacancy_list})



# def viewjobrequestfromuser(request):
#     id = request.POST["id"]
#
#     print(id,"============")
#     vacancies = request_table.objects.filter(JOB_VACCANCY__JOB_PROVIDERS__LOGIN__id=id,status='pending')
#     vacancy_list = []
#     for vacancy in vacancies:
#         ar=0
#         obr=feedback_table.objects.filter(JOB_SEEKER__id=vacancy.JOB_SEEKER.id)
#         avgrating_list = []
#         for avgrating in obr:
#             avgrating_list.append({
#                 'rating': avgrating.rating
#             })
#         vacancy_list.append({
#             'cname': vacancy.JOB_SEEKER.name,
#             'logo': str(vacancy.JOB_SEEKER.photo.url),
#             'jobdescription': vacancy.JOB_SEEKER.email,
#             'jobtimefrom': vacancy.JOB_VACCANCY.jobtimefrom,
#             'jobtimeto': vacancy.JOB_VACCANCY.jobtimeto,
#             'dateto': vacancy.JOB_VACCANCY.dateto,
#             'salary': vacancy.JOB_SEEKER.age,
#             'id': vacancy.id,
#             'status': vacancy.status,
#             'datefrom': vacancy.JOB_VACCANCY.datefrom,
#             'lattitude': vacancy.JOB_SEEKER.place,
#         })
#
#     print(vacancy_list, "---")
#     return JsonResponse({"status": "ok", "data": vacancy_list})

from django.db.models import Avg
from django.http import JsonResponse


def viewjobrequestfromuser(request):
    id = request.POST["id"]

    print(id, "============")
    vacancies = request_table.objects.filter(JOB_VACCANCY__JOB_PROVIDERS__LOGIN__id=id, status='pending')
    vacancy_list = []

    for vacancy in vacancies:
        # Calculate average rating
        avg_rating = \
        feedback_table.objects.filter(JOB_SEEKER__id=vacancy.JOB_SEEKER.id).aggregate(avg_rating=Avg('rating'))[
            'avg_rating']
        avg_rating = avg_rating if avg_rating is not None else 0  # Handle no ratings case

        vacancy_list.append({
            'cname': vacancy.JOB_SEEKER.name,
            'amount': vacancy.amount,
            'logo': str(vacancy.JOB_SEEKER.photo.url),
            'jobdescription': vacancy.JOB_SEEKER.email,
            'jobtimefrom': vacancy.JOB_VACCANCY.jobtimefrom,
            'jobtimeto': vacancy.JOB_VACCANCY.jobtimeto,
            'dateto': vacancy.JOB_VACCANCY.dateto,
            'noof_vaccancy': vacancy.JOB_VACCANCY.noof_vaccancy,
            'jobnumber': vacancy.JOB_VACCANCY.jobnumber,
            'salary': vacancy.JOB_SEEKER.age,
            'id': vacancy.id,
            'status': vacancy.status,
            'datefrom': vacancy.JOB_VACCANCY.datefrom,
            'lattitude': vacancy.JOB_SEEKER.place,
            'average_rating': avg_rating , # Add average rating here
             # Add average rating here
        })

    print(vacancy_list, "---")
    return JsonResponse({"status": "ok", "data": vacancy_list})


def view_long_jobrequestfromuser(request):
    id = request.POST["id"]

    print(id,"============")
    vacancies = requestlongterm_table.objects.filter(JOB_LONGTERM__JOB_PROVIDERS__LOGIN__id=id,status='pending')
    vacancy_list = []
    for vacancy in vacancies:
        vacancy_list.append({
            'cname': vacancy.JOB_SEEKER.name,
            'logo': str(vacancy.JOB_SEEKER.photo.url),
            'jobdescription': vacancy.JOB_SEEKER.email,
            'jobtimefrom': vacancy.JOB_LONGTERM.jobtimefrom,
            'jobtimeto': vacancy.JOB_LONGTERM.jobtimeto,
            'dateto': vacancy.JOB_LONGTERM.dateto,
            'salary': vacancy.JOB_SEEKER.age,
            'id': vacancy.id,
            'status': vacancy.status,
            'datefrom': vacancy.JOB_LONGTERM.datefrom,
            'lattitude': vacancy.JOB_SEEKER.place,
            'qualification': vacancy.JOB_SEEKER.qualification,
            'experience': vacancy.JOB_SEEKER.experience,

        })

    print(vacancy_list, "---")
    return JsonResponse({"status": "ok", "data": vacancy_list})



def send_request(request):
    from datetime import datetime
    print(request.POST)
    vaccacyid = request.POST["vaccacyid"]
    lid = request.POST["lid"]
    amt = request.POST["amount"]

    obx=request_table.objects.filter(JOB_SEEKER__LOGIN=lid,JOB_VACCANCY=vaccacyid)

    if len(obx)>0:

        return JsonResponse({"status": "exist"})
    else:
        ob = request_table()
        ob.JOB_VACCANCY_id = vaccacyid
        ob.JOB_SEEKER = jobseeker_table.objects.get(LOGIN=lid)
        ob.status = "pending"
        ob.date = datetime.today()
        ob.amount = amt
        ob.save()
        return JsonResponse({"status": "ok"})

def send_request_long(request):
    print(request.POST)
    vaccacyid = request.POST["vaccacyid"]
    lid = request.POST["lid"]

    obx=requestlongterm_table.objects.filter(JOB_SEEKER__LOGIN=lid,JOB_LONGTERM=vaccacyid)

    if len(obx)>0:

        return JsonResponse({"status": "exist"})
    else:
        ob = requestlongterm_table()
        ob.JOB_LONGTERM_id = vaccacyid
        ob.JOB_SEEKER = jobseeker_table.objects.get(LOGIN=lid)
        ob.status = "pending"
        ob.date = datetime.today()
        ob.save()
        return JsonResponse({"status": "ok"})


# from django.http import JsonResponse
#
#
# def job_provider_view_requests(request):
#     type = request.POST.get('type')  # Use POST.get to avoid potential errors
#     lid = request.POST.get('lid')
#
#     if not lid or not type:
#         return JsonResponse({"status": "error", "message": "Invalid parameters"})
#
#     try:
#         provider = jobprovider_table.objects.get(LOGIN=lid)
#         req = request_table.objects.filter(JOB_VACCANCY__JOB_PROVIDERS=provider)
#         data = []
#
#         for i in req:
#             request_data = {
#                 'id': i.id,
#                 'name': i.JOB_SEEKER.name,
#                 'email': i.JOB_SEEKER.email,
#                 'status': i.JOB_SEEKER.status,
#                 'age': i.JOB_SEEKER.age,  # Fixed incorrect key 'status' repeated for 'age'
#                 'photo': i.JOB_SEEKER.photo,
#                 'place': i.JOB_SEEKER.place,
#             }
#
#             if type == 'long':
#                 request_data.update({
#                     'qualification': i.JOB_SEEKER.qualification,  # Fixed incorrect field
#                     'experience': i.JOB_SEEKER.experience,  # Fixed incorrect field
#                 })
#
#             data.append(request_data)
#
#         return JsonResponse({"status": "ok" if type == 'short' else "okk", "data": data})
#
#     except jobprovider_table.DoesNotExist:
#         return JsonResponse({"status": "error", "message": "Provider not found"})
#     except Exception as e:
#         return JsonResponse({"status": "error", "message": str(e)})
#


from django.http import JsonResponse


def job_provider_view_requests(request):
    lid = request.POST.get('lid')

    if not lid:
        return JsonResponse({"status": "error", "message": "Invalid parameters"})

    try:
        provider = jobprovider_table.objects.get(LOGIN=lid)
        req = request_table.objects.filter(JOB_VACCANCY__JOB_PROVIDERS=provider)
        data = []

        for i in req:
            request_data = {
                'id': i.id,
                'name': i.JOB_SEEKER.name,
                'email': i.JOB_SEEKER.email,
                'status': i.JOB_SEEKER.status,
                'age': i.JOB_SEEKER.age,
                'photo': i.JOB_SEEKER.photo,
                'place': i.JOB_SEEKER.place,
            }
            data.append(request_data)

        return JsonResponse({"status": "ok", "data": data})

    except jobprovider_table.DoesNotExist:
        return JsonResponse({"status": "error", "message": "Provider not found"})
    except Exception as e:
        return JsonResponse({"status": "error", "message": str(e)})




# def job_provider_view_long_requests(request):
#     type = request.POST.get('type')  # Use POST.get to avoid potential errors
#     lid = request.POST.get('lid')
#
#     if not lid or not type:
#         return JsonResponse({"status": "error", "message": "Invalid parameters"})
#
#     try:
#         provider = jobprovider_table.objects.get(LOGIN=lid)
#         req = requestlongterm_table.objects.filter(JOB_LONGTERM__JOB_PROVIDERS=provider)
#         data = []
#
#         for i in req:
#             request_data = {
#                 'id': i.id,
#                 'name': i.JOB_SEEKER.name,
#                 'email': i.JOB_SEEKER.email,
#                 'status': i.JOB_SEEKER.status,
#                 'age': i.JOB_SEEKER.age,  # Fixed incorrect key 'status' repeated for 'age'
#                 'photo': i.JOB_SEEKER.photo,
#                 'place': i.JOB_SEEKER.place,
#
#                     'qualification': i.JOB_SEEKER.qualification,  # Fixed incorrect field
#                     'experience': i.JOB_SEEKER.experience,  # Fixed incorrect field
#                 }
#
#             data.append(request_data)
#
#         return JsonResponse({"status": "ok" if type == 'short' else "okk", "data": data})
#
#     except jobprovider_table.DoesNotExist:
#         return JsonResponse({"status": "error", "message": "Provider not found"})
#     except Exception as e:
#         return JsonResponse({"status": "error", "message": str(e)})



def job_provider_view_longterm_requests(request):
    lid = request.POST.get('lid')

    if not lid:
        return JsonResponse({"status": "error", "message": "Invalid parameters"})

    try:
        provider = jobprovider_table.objects.get(LOGIN=lid)
        # Filter requests related to long-term jobs
        req = requestlongterm_table.objects.filter(JOB_LONGTERM__JOB_PROVIDERS=provider)
        data = []

        for i in req:
            request_data = {
                'id': i.id,
                'name': i.JOB_SEEKER.name,
                'email': i.JOB_SEEKER.email,
                'status': i.JOB_SEEKER.status,
                'age': i.JOB_SEEKER.age,
                'photo': i.JOB_SEEKER.photo,
                'place': i.JOB_SEEKER.place,
                'qualification': i.JOB_SEEKER.qualification,
                'experience': i.JOB_SEEKER.experience,
            }
            data.append(request_data)

        return JsonResponse({"status": "ok", "data": data})

    except jobprovider_table.DoesNotExist:
        return JsonResponse({"status": "error", "message": "Provider not found"})
    except Exception as e:
        return JsonResponse({"status": "error", "message": str(e)})


def seeker_view_profile(request):
    lid=request.POST['lid']
    i=jobseeker_table.objects.get(LOGIN__id=lid)

    return JsonResponse({'status':'ok','name': i.name, 'photo': i.photo.url, 'email': i.email, 'phone': i.phone,
     'id': i.id, "place": i.place,})

def cancel_request_short(request):

    nid = request.POST["id"]
    ob = request_table.objects.get(id=nid)
    ob.delete()
    return JsonResponse({'status': 'ok'})


def cancel_request_long(request):
    nid = request.POST["id"]
    ob = requestlongterm_table.objects.get(id=nid)
    ob.delete()
    return JsonResponse({'status': 'ok'})

def seeker_cancel_request_short(request):
    nid = request.POST["id"]
    ob = request_table.objects.get(id=nid)
    ob.delete()
    return JsonResponse({'status': 'ok'})

def seeker_cancel_request_long(request):
    nid = request.POST["id"]
    ob = requestlongterm_table.objects.get(id=nid)
    ob.delete()
    return JsonResponse({'status': 'ok'})

# def accept_request_short(request):
#     nid = request.POST["id"]
#
#     sid = request_table.objects.get(id = nid).JOB_SEEKER.id
#
#     ob = request_table.objects.get(id=nid)
#     ob.status='accepted'
#     obb = ob.JOB_VACCANCY
#     obb.status = 'unavailable'
#     obb.save()
#     ob.save()
#
#     amount1 = wallet_table.objects.get(JOB_SEEKER = sid).Amount
#     print("annn",amount1)
#
#     wallet_table.objects.filter(JOB_SEEKER=sid).update(Amount = float(amount1)- 100  )
#
#
#
#     return JsonResponse({'status': 'ok'})



# def accept_request_short(request):
#     try:
#         nid = request.POST.get("id")  # Get request ID
#
#         # Fetch job request object
#         ob = request_table.objects.get(id=nid)
#
#         # Check if the request is already accepted
#         if ob.status == 'accepted':
#             return JsonResponse({'status': 'error', 'message': 'Already Accepted!'})
#
#         sid = ob.JOB_SEEKER.id
#
#         # Get wallet balance and convert to float
#         wallet = wallet_table.objects.get(JOB_SEEKER=sid)
#         wallet_amount = float(wallet.Amount)  # Convert to float for proper comparison
#
#         # Check if wallet has at least 100 rupees
#         if wallet_amount < 100:
#             return JsonResponse({'status': 'error', 'message': 'Insufficient balance'})
#
#         # Accept the request
#         ob.status = 'accepted'
#         ob.save()
#
#         # Deduct 100 from wallet
#         wallet.Amount = str(wallet_amount - 100)  # Convert back to string if required
#         wallet.save()
#
#         # Check if job vacancy should be marked unavailable
#         job_vacancy = ob.JOB_VACCANCY
#         accepted_count = request_table.objects.filter(JOB_VACCANCY=job_vacancy, status='accepted').count()
#
#         if accepted_count >= job_vacancy.noof_vaccancy:
#             job_vacancy.status = 'unavailable'
#             job_vacancy.save()
#
#         return JsonResponse({'status': 'ok'})
#
#     except request_table.DoesNotExist:
#         return JsonResponse({'status': 'error', 'message': 'Request not found'})
#     except wallet_table.DoesNotExist:
#         return JsonResponse({'status': 'error', 'message': 'Wallet not found'})
#     except Exception as e:
#         return JsonResponse({'status': 'error', 'message': str(e)})




def accept_request_short(request):
    try:
        nid = request.POST.get("id")
        ob = request_table.objects.get(id=nid)
        if ob.status == 'accepted':
            return JsonResponse({'status': 'error', 'message': 'Already Accepted!'})

        sid = ob.JOB_SEEKER.id

        wallet = wallet_table.objects.get(JOB_SEEKER=sid)
        wallet_amount = float(wallet.Amount)
        if wallet_amount < 100:
            return JsonResponse({'status': 'error', 'message': 'Insufficient balance'})

        ob.status = 'accepted'
        ob.save()

        wallet.Amount = str(wallet_amount - 100)
        wallet.save()
        job_vacancy = ob.JOB_VACCANCY
        accepted_count = request_table.objects.filter(JOB_VACCANCY=job_vacancy, status='accepted').count()

        if accepted_count >= job_vacancy.noof_vaccancy:
            job_vacancy.status = 'unavailable'
            job_vacancy.save()

        return JsonResponse({'status': 'ok'})

    except request_table.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Request not found'})
    except wallet_table.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Wallet not found'})
    except Exception as e:
        return JsonResponse({'status': 'error', 'message': str(e)})


# chatgpt code to avoid overlaping request in given time and date


# import datetime

# def accept_request_short(request):
#     try:
#         nid = request.POST.get("id")  # Get request ID
#
#         # Fetch job request object
#         ob = request_table.objects.get(id=nid)
#
#         # Check if the request is already accepted
#         if ob.status == 'accepted':
#             return JsonResponse({'status': 'error', 'message': 'Already Accepted!'})
#
#         sid = ob.JOB_SEEKER.id
#
#         wallet = wallet_table.objects.get(JOB_SEEKER=sid)
#         wallet_amount = float(wallet.Amount)  # Convert to float for proper comparison
#
#         # Check if wallet has at least 100 rupees
#         if wallet_amount < 100:
#             return JsonResponse({'status': 'error', 'message': 'Insufficient balance'})
#
#         # Accept the request
#         ob.status = 'accepted'
#         ob.save()
#
#         # Deduct 100 from wallet
#         wallet.Amount = str(wallet_amount - 100)  # Convert back to string if required
#         wallet.save()
#
#         import datetime
#         # Get job vacancy details
#         job_vacancy = ob.JOB_VACCANCY
#         job_date_from = job_vacancy.datefrom
#         job_date_to = job_vacancy.dateto
#         job_time_from = datetime.strptime(job_vacancy.jobtimefrom, "%H:%M")  # Convert to time format
#         job_time_to = datetime.strptime(job_vacancy.jobtimeto, "%H:%M")
#
#         # Cancel other conflicting job requests for the same seeker
#         conflicting_requests = request_table.objects.filter(
#             JOB_SEEKER=sid
#         ).exclude(id=nid)
#
#         for req in conflicting_requests:
#             req_vacancy = req.JOB_VACCANCY
#             req_date_from = req_vacancy.datefrom
#             req_date_to = req_vacancy.dateto
#             req_time_from = datetime.strptime(req_vacancy.jobtimefrom, "%H:%M")
#             req_time_to = datetime.strptime(req_vacancy.jobtimeto, "%H:%M")
#
#             # Check for date overlap
#             if (job_date_from <= req_date_to and job_date_to >= req_date_from):
#                 # Check for time overlap
#                 if (job_time_from <= req_time_to and job_time_to >= req_time_from):
#                     req.status = "canceled"
#                     req.save()
#
#         # Check if job vacancy should be marked unavailable
#         accepted_count = request_table.objects.filter(JOB_VACCANCY=job_vacancy, status='accepted').count()
#
#         if accepted_count >= job_vacancy.noof_vaccancy:
#             job_vacancy.status = 'unavailable'
#             job_vacancy.save()
#
#         return JsonResponse({'status': 'ok'})
#
#     except request_table.DoesNotExist:
#         return JsonResponse({'status': 'error', 'message': 'Request not found'})
#     except wallet_table.DoesNotExist:
#         return JsonResponse({'status': 'error', 'message': 'Wallet not found'})
#     except Exception as e:
#         return JsonResponse({'status': 'error', 'message': str(e)})
#     from datetime import datetime
#
#     def accept_request_short(request):
#         try:
#             nid = request.POST.get("id")  # Get request ID
#
#             # Fetch job request object
#             ob = request_table.objects.get(id=nid)
#
#             # Check if the request is already accepted
#             if ob.status == 'accepted':
#                 return JsonResponse({'status': 'error', 'message': 'Already Accepted!'})
#
#             sid = ob.JOB_SEEKER.id
#
#             wallet = wallet_table.objects.get(JOB_SEEKER=sid)
#             wallet_amount = float(wallet.Amount)  # Convert to float for proper comparison
#
#             # Check if wallet has at least 100 rupees
#             if wallet_amount < 100:
#                 return JsonResponse({'status': 'error', 'message': 'Insufficient balance'})
#
#             # Accept the request
#             ob.status = 'accepted'
#             ob.save()
#
#             # Deduct 100 from wallet
#             wallet.Amount = str(wallet_amount - 100)  # Convert back to string if required
#             wallet.save()
#
#             # Get job vacancy details
#             job_vacancy = ob.JOB_VACCANCY
#             job_date_from = job_vacancy.datefrom
#             job_date_to = job_vacancy.dateto
#             job_time_from = datetime.strptime(job_vacancy.jobtimefrom, "%H:%M")  # Convert to time format
#             job_time_to = datetime.strptime(job_vacancy.jobtimeto, "%H:%M")
#
#             # Cancel other conflicting job requests for the same seeker
#             conflicting_requests = request_table.objects.filter(
#                 JOB_SEEKER=sid
#             ).exclude(id=nid)
#
#             for req in conflicting_requests:
#                 req_vacancy = req.JOB_VACCANCY
#                 req_date_from = req_vacancy.datefrom
#                 req_date_to = req_vacancy.dateto
#                 req_time_from = datetime.strptime(req_vacancy.jobtimefrom, "%H:%M")
#                 req_time_to = datetime.strptime(req_vacancy.jobtimeto, "%H:%M")
#
#                 # Check for date overlap
#                 if (job_date_from <= req_date_to and job_date_to >= req_date_from):
#                     # Check for time overlap
#                     if (job_time_from <= req_time_to and job_time_to >= req_time_from):
#                         req.status = "canceled"
#                         req.save()
#
#             # Check if job vacancy should be marked unavailable
#             accepted_count = request_table.objects.filter(JOB_VACCANCY=job_vacancy, status='accepted').count()
#
#             if accepted_count >= job_vacancy.noof_vaccancy:
#                 job_vacancy.status = 'unavailable'
#                 job_vacancy.save()
#
#             return JsonResponse({'status': 'ok'})
#
#         except request_table.DoesNotExist:
#             return JsonResponse({'status': 'error', 'message': 'Request not found'})
#         except wallet_table.DoesNotExist:
#             return JsonResponse({'status': 'error', 'message': 'Wallet not found'})
#         except Exception as e:
#             return JsonResponse({'status': 'error', 'message': str(e)})


def accept_request_long(request):
    nid = request.POST["id"]
    ob = requestlongterm_table.objects.get(id=nid)
    ob.status='accepted'
    ob.save()
    return JsonResponse({'status': 'ok'})


def view_accepted_short(request):
    lid = request.POST['lid']
    provider = jobprovider_table.objects.get(LOGIN=lid)
    accepted_jobs = request_table.objects.filter(JOB_VACCANCY__JOB_PROVIDERS=provider).exclude(status='pending')
    l = []
    for i in accepted_jobs:
        l.append({
            'id':i.JOB_SEEKER.id,
            'status1':i.status,
            'seeker_name':i.JOB_SEEKER.name,
            'photo':request.build_absolute_uri(i.JOB_SEEKER.photo.url),
            'age':i.JOB_SEEKER.age,
            'date':str(i.date),
            'jobtimefrom':i.JOB_VACCANCY.jobtimefrom,
            'jobtimeto':i.JOB_VACCANCY.jobtimeto,
            # 'salary':i.JOB_VACCANCY.salary,
            'salary':i.amount,
            'datefrom':i.JOB_VACCANCY.datefrom,
            'dateto':i.JOB_VACCANCY.dateto,
            'vid':i.id
        })
    return JsonResponse({'status':'ok','data':l})

def view_complaint_reply(request):
    request_id = request.POST['request_id']
    print(request.POST,"++++============+++++++")
    provider = complaint_table.objects.filter(JOB_REQUEST_id =request_id,LOGIN__id =request.POST['lid'])
    l = []
    for i in provider:
        l.append({
            'id':i.id,
            'complaint':i.complaint,
            'date':str(i.date),
            'user':i.user.name,
            'reply':i.reply,
        })
    return JsonResponse({'status':'ok','data':l})

# def view_complaint_reply_long(request):
#     request_id = request.POST['request_id']
#     print(request.POST,"++++============+++++++")
#     provider = complaint_table.objects.filter(LONG_REQUEST_id =request_id,LOGIN__id =request.POST['lid'])
#     l = []
#     for i in provider:
#         l.append({
#             'id':i.id,
#             'complaint':i.complaint,
#             'date':str(i.date),
#             'user':i.user.name,
#             'reply':i.reply,
#         })
#     return JsonResponse({'status':'ok','data':l})


# chatgpt

from django.http import JsonResponse


def view_complaint_reply_long(request):
    request_id = request.POST['request_id']
    lid = request.POST['lid']
    request_id = int(request_id)
    lid = int(lid)

    provider = complaint_table.objects.filter(LONG_REQUEST_id=request_id, LOGIN_id=lid)
    l=[]
    for i in provider:
        l.append(
            {
                'id': i.id,
                'complaint': i.complaint,
                'date': str(i.date),
                'user': i.user.name,
                'reply': i.reply,
            }
        )
    print(l)




    return JsonResponse({'status': 'ok', 'data': l})



# def sent_complaint(request):
#     print(request.POST,"+++++============")
#     from datetime import datetime
#     lid=request.POST['lid']
#     sid=request.POST['sid']
#     request_id=request.POST['request_id']
#     complaint = request.POST['complaint']
#
#     a=complaint_table()
#     a.LOGIN=login_table.objects.get(id=lid)
#     a.user=jobseeker_table.objects.get(id=sid)
#     a.complaint=complaint
#     a.JOB_REQUEST_id=request_id
#     a.LONG_REQUEST_id = 1
#     a.type = "shortterm"
#     a.reply='pending'
#     a.date=datetime.now()
#     a.save()
#     return JsonResponse({'statusstatus':'ok'})




def sent_complaint(request):
    print(request.POST, "+++++============")

    lid = request.POST['lid']
    sid = request.POST['sid']
    request_id = request.POST['request_id']
    complaint = request.POST['complaint']

    # Fetch the correct LONG_REQUEST_id
    try:
        long_request = requestlongterm_table.objects.get(id=request_id)
        long_request_id = long_request.id  # Assign the correct ID
    except requestlongterm_table.DoesNotExist:
        long_request_id = None  # If not found, set as NULL

    a = complaint_table()
    a.LOGIN = login_table.objects.get(id=lid)
    a.user = jobseeker_table.objects.get(id=sid)
    a.complaint = complaint
    a.JOB_REQUEST_id = request_id
    a.LONG_REQUEST_id = long_request_id  # Assign the correct ID or NULL
    a.type = "shortterm"
    a.reply = 'pending'
    a.date = datetime.now()
    a.save()

    return JsonResponse({'status': 'ok'})


def sendpayment(request):
        vid = request.POST['vid']
        lid = request.POST['lid']
        amount = request.POST['amount']
        print("vid",vid)


        job = request_table.objects.get(id=vid)  # Fetch job vacancy
        payment = salary_table(
            REQUESTTABLE=job,
            transactiondetails='Paid',
            totalamtrecieved=int(amount)
        )
        payment.save()

        return JsonResponse({'status': 'ok', 'message': 'Payment recorded successfully'})








def view_accepted_long(request):
    lid = request.POST['lid']
    provider = jobprovider_table.objects.get(LOGIN=lid)
    accepted_jobs = requestlongterm_table.objects.filter(JOB_LONGTERM__JOB_PROVIDERS=provider,status='accepted')
    l = []
    for i in accepted_jobs:
        l.append({
            'id':i.id,
            'seekerid':str(i.JOB_SEEKER.id),
            'seeker_name':i.JOB_SEEKER.name,
            'photo':str(i.JOB_SEEKER.photo.url),
            'age':i.JOB_SEEKER.age,
            'date':str(i.date),
            'jobtimefrom':i.JOB_LONGTERM.jobtimefrom,
            'jobtimeto':i.JOB_LONGTERM.jobtimeto,
            'salary':i.JOB_LONGTERM.salary,
            'datefrom':i.JOB_LONGTERM.datefrom,
            'dateto':i.JOB_LONGTERM.dateto,
        })
    return JsonResponse({'status':'ok','data':l})



def delete_accepted_job(request):
    print(request.POST)
    job_id = request.POST['job_id']
    status = request.POST['reason']


    job = request_table.objects.get(id=job_id)
    sta = job.JOB_VACCANCY

    jobtimefrom = sta.jobtimefrom
    datefrom=sta.datefrom
    job_time_to = datetime.strptime(jobtimefrom, "%I:%M %p").time()

    # Combine date and time to create a full datetime object
    job_end_datetime = datetime.combine(datefrom, job_time_to)

    # Get the current datetime
    current_datetime = datetime.strptime(str( now()).split(".")[0], "%Y-%m-%d %H:%M:%S")
    dd=job_end_datetime - timedelta(hours=6)
    print(dd,"===================")
    print(current_datetime,"==================")
    print(type(current_datetime),"===================")
    print(type(dd),"===================")
    # Check if deletion is allowed (6 hours before job end time)
    if current_datetime > job_end_datetime - timedelta(hours=6):
        return JsonResponse({'status': 'error', 'message': 'Job cannot be deleted within 6 hours of ending.'})

    job.message = status
    job.status = 'deleted'
    job.save()
    sta.status = 'available'
    sta.save()
    sta.save()
    return JsonResponse({'status':'ok'})




def seeker_view_acceptedjobs_short(request):
    lid = request.POST['lid']
    seeker = jobseeker_table.objects.get(LOGIN=lid)
    accepted_jobs = request_table.objects.filter(JOB_SEEKER=seeker).exclude(status='pending')
    l = []
    for vacancy in accepted_jobs:
        l.append({
            'cid': vacancy.JOB_VACCANCY.JOB_PROVIDERS.id,
            'cname': vacancy.JOB_VACCANCY.JOB_PROVIDERS.name,
            'logo': str(vacancy.JOB_VACCANCY.JOB_PROVIDERS.logo.url),
            'jobdescription': vacancy.JOB_VACCANCY.jobdescription,
            'jobtimefrom': vacancy.JOB_VACCANCY.jobtimefrom,
            'jobtimeto': vacancy.JOB_VACCANCY.jobtimeto,
            'dateto': vacancy.JOB_VACCANCY.dateto,
            'salary': vacancy.amount,
            'id': vacancy.id,
            'status': vacancy.status,
            'datefrom': vacancy.JOB_VACCANCY.datefrom,
            'noof_vaccancy': vacancy.JOB_VACCANCY.noof_vaccancy,
            'jobnumber': vacancy.JOB_VACCANCY.jobnumber,
        })
    return JsonResponse({'status':'ok', 'data':l})


def seeker_view_acceptedjobs_long(request):
    lid = request.POST['lid']
    seeker = jobseeker_table.objects.get(LOGIN=lid)
    accepted_jobs = requestlongterm_table.objects.filter(JOB_SEEKER=seeker,status='accepted')
    l = []
    for vacancy in accepted_jobs:
        l.append({
            'cname': vacancy.JOB_LONGTERM.JOB_PROVIDERS.name,
            'logo': str(vacancy.JOB_LONGTERM.JOB_PROVIDERS.logo.url),
            'jobdescription': vacancy.JOB_LONGTERM.jobdescription,
            'jobtimefrom': vacancy.JOB_LONGTERM.jobtimefrom,
            'jobtimeto': vacancy.JOB_LONGTERM.jobtimeto,
            'dateto': vacancy.JOB_LONGTERM.dateto,
            'salary': vacancy.JOB_LONGTERM.salary,
            'id': vacancy.id,
            'status': vacancy.status,
            'datefrom': vacancy.JOB_LONGTERM.datefrom,
            'lattitude': vacancy.JOB_LONGTERM.lattitude,
            'longitude': vacancy.JOB_LONGTERM.longitude,
        })
    return JsonResponse({'status':'ok', 'data':l})

import datetime
def sent_feedback(request):
    print(request.POST,'++++++++++++++++++================================++++++++++++++++++++++++++++++')
    lid=request.POST['lid']
    sid=request.POST['sid']
    feedback=request.POST['feedback']
    rating=request.POST['rating']

    a=feedback_table()
    a.JOB_PROVIDERS=jobprovider_table.objects.get(LOGIN_id=lid)
    a.JOB_SEEKER=jobseeker_table.objects.get(id=sid)
    a.feedback=feedback
    rating= (float(rating)+ sentiment_scores(feedback))/2
    a.rating=rating
    a.date=datetime.now()
    a.type = "shortterm"
    a.save()
    return JsonResponse({'task': 'ok'})









# def sent_complaint_seeker(request):
#         print(request.POST,'lllllllllllllllll')
#         lid = request.POST.get('lid') # Provider login id
#         pid = request.POST.get('sid')  # Seeker Id
#         complaint = request.POST.get('complaint')
#
#         # Check if job seeker exists
#         try:
#             job_seeker = jobseeker_table.objects.get(LOGIN_id=lid)
#         except jobseeker_table.DoesNotExist:
#             return JsonResponse({'status': 'error', 'message': 'Job seeker not found'})
#
#         # Check if login ID exists
#         try:
#             login_user = login_table.objects.get(id=pid)
#         except login_table.DoesNotExist:
#             return JsonResponse({'status': 'error', 'message': 'Login ID not found'})
#
#         # Save complaint
#         a = complaint_table(
#             user=job_seeker,
#             LOGIN=login_user,
#             complaint=complaint,
#             JOB_REQUEST_id=pid,
#             date=datetime.now(),
#             reply='pending',
#             type = 'shortterm'
#
#         )
#         a.save()
#
#         return JsonResponse({'status': 'ok'})


# chatgpt


def sent_complaint_seeker(request):
    print(request.POST, 'lllllllllllllllll')

    lid = request.POST.get('lid')  # Provider login ID
    pid = request.POST.get('sid')  # Seeker ID
    complaint = request.POST.get('complaint')
    complaint_type = request.POST.get('type')  # shortterm or longterm

    # Check if job seeker exists
    try:
        job_seeker = jobseeker_table.objects.get(LOGIN_id=lid)
    except jobseeker_table.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Job seeker not found'})

    # Check if login ID exists
    try:
        login_user = login_table.objects.get(id=pid)
    except login_table.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Login ID not found'})

    if complaint_type == 'longterm':
        try:
            long_request = requestlongterm_table.objects.get(JOB_SEEKER=job_seeker)
        except requestlongterm_table.DoesNotExist:
            return JsonResponse({'status': 'error', 'message': 'Long-term request not found'})
        long_request_instance = long_request
    else:
        # Fetch a default entry or create one
        long_request_instance, _ = requestlongterm_table.objects.get_or_create(
            JOB_SEEKER=job_seeker,
            defaults={'status': 'default', 'date': datetime.now()}
        )
        # No long-term request for short-term complaints

    # Save complaint
    complaint_entry = complaint_table(
        user=job_seeker,
        LOGIN=login_user,
        complaint=complaint,
        JOB_REQUEST_id=pid,
        LONG_REQUEST=long_request_instance,  # Fix: Assign instance or None
        date=datetime.now(),
        reply='pending',
        type=complaint_type
    )
    complaint_entry.save()

    return JsonResponse({'status': 'ok'})


# def view_complaint_reply_seeker(request):
#     print(request.POST)
#     lid = request.POST['lid']
#     sid = request.POST['sid']
#     provider = complaint_table.objects.filter(user__LOGIN_id=lid,JOB_REQUEST__id=sid)
#     l = []
#     for i in provider:
#         l.append({
#             'id':i.id,
#             'complaint':i.complaint,
#             'date':str(i.date),
#             'provider':i.LOGIN.user_name,
#             'reply':i.reply,
#         })
#     return JsonResponse({'status':'ok','data':l})

# chatgpt




def view_complaint_reply_seeker(request):
    print(request.POST)
    lid = request.POST['lid']
    sid = request.POST['sid']

    complaints = complaint_table.objects.filter(user__LOGIN_id=lid, JOB_REQUEST__id=sid)

    l = []
    for i in complaints:
        provider_name = "Unknown Provider"  # Default in case of missing data

        if i.JOB_REQUEST and i.JOB_REQUEST.JOB_VACCANCY:
            job_vacancy = i.JOB_REQUEST.JOB_VACCANCY

            if job_vacancy.JOB_PROVIDERS:  # Ensure provider exists
                provider_name = job_vacancy.JOB_PROVIDERS.name  # Get provider name

        l.append({
            'id': i.id,
            'complaint': i.complaint,
            'date': str(i.date),
            'provider': provider_name,  # Corrected provider name
            'reply': i.reply,
        })

    return JsonResponse({'status': 'ok', 'data': l})


import datetime
def sent_feedback_long(request):
    print(request.POST,'++++++++++++++++++================================++++++++++++++++++++++++++++++')
    lid=request.POST['lid']
    sid=request.POST['sid']
    feedback=request.POST['feedback']
    rating=request.POST['rating']

    a=feedback_table()
    a.JOB_PROVIDERS=jobprovider_table.objects.get(LOGIN_id=lid)
    a.JOB_SEEKER=jobseeker_table.objects.get(id=sid)
    a.feedback=feedback
    a.rating=rating
    a.type = "longterm"
    a.date=datetime.now()
    a.save()
    return JsonResponse({'task':'ok'})

# import datetime
# def sent_complaint_long_new(request):
#     lid=request.POST['lid']
#     sid=request.POST['sid']
#     complaint = request.POST['complaint']
#
#     a=complaint_table()
#     a.LOGIN=login_table.objects.get(id=lid)
#     a.user=jobseeker_table.objects.get(id=sid)
#     a.complaint=complaint
#     a.date=datetime.now()
#     a.type = "longterm"
#     a.reply='pending'
#     a.save()
#     return JsonResponse({'status':'ok'})


from django.http import JsonResponse

# def sent_complaint_long_new(request):
#     import datetime
#     lid = request.POST.get('lid')  # Provider login id
#     sid = request.POST.get('sid')  # Seeker id
#     complaint = request.POST.get('complaint')
#
#     print("llid",lid)
#     print("sid",sid)
#
#     # Ensure login (provider) and job seeker exist
#     login_user = login_table.objects.get(id=lid).id
#     job_seeker = jobseeker_table.objects.get(id=sid).id
#
#     # Create complaint object
#     a = complaint_table()
#     a.LOGIN_id = login_user
#     a.user_id = job_seeker
#     a.complaint = complaint
#     a.date = datetime.datetime.now()
#     a.type = "longterm"
#     a.reply = 'pending'
#     a.JOB_REQUEST_id = 1
#     a.LONG_REQUEST_id = sid
#     # Ensure this field is populated
#
#     a.save()

    #
    #
    # return JsonResponse({'status': 'ok'})

    # except login_table.DoesNotExist:
    #     return JsonResponse({'status': 'error', 'message': 'Login ID not found'})
    # except jobseeker_table.DoesNotExist:
    #     return JsonResponse({'status': 'error', 'message': 'Job seeker not found'})
    # except Exception as e:
    #     return JsonResponse({'status': 'error', 'message': str(e)})



# def sent_complaint_long_new(request):
#     if request.method == 'POST':
#         long_request_id = request.POST.get('sid')  # This is `LONG_REQUEST_id`
#         complaint_text = request.POST.get('complaint')
#         login_id = request.POST.get('lid')
#
#         # Ensure LONG_REQUEST_id exists
#         if not requestlongterm_table.objects.filter(id=long_request_id).exists():
#             return JsonResponse({'status': 'error', 'message': 'Invalid LONG_REQUEST_id'})
#
#         # Insert complaint
#         complaint = complaint_table(
#             LOGIN_id=login_id,
#             LONG_REQUEST_id=long_request_id,
#             complaint=complaint_text,
#             date=datetime.date.today(),
#             reply="Pending",
#             type="Long Term"
#         )
#         complaint.save()
#
#         return JsonResponse({'status': 'ok'})
#
#     return JsonResponse({'status': 'error', 'message': 'Invalid request'})


def sent_complaint_long_new(request):
    print(request.POST, "+++++============")

    lid = request.POST['lid']
    sid = request.POST['sid']
    request_id = request.POST['request_id']
    complaint = request.POST['complaint']

    # Fetch the correct LONG_REQUEST_id
    try:
        long_request = requestlongterm_table.objects.get(id=request_id)
        long_request_id = long_request.id  # Assign the correct ID
    except requestlongterm_table.DoesNotExist:
        long_request_id = None  # If not found, set as NULL

    a = complaint_table()
    a.LOGIN = login_table.objects.get(id=lid)
    a.user = jobseeker_table.objects.get(id=sid)
    a.complaint = complaint
    a.JOB_REQUEST_id = request_id
    a.LONG_REQUEST_id = long_request_id  # Assign the correct ID or NULL
    a.type = "longtherm"
    a.reply = 'pending'
    a.date = datetime.now()
    a.save()
    return JsonResponse({'status': 'ok'})



    # if request.method == 'POST':
    #     try:
    #         long_request_id = int(request.POST.get('sid', 0))  # Ensure integer conversion
    #         complaint_text = request.POST.get('complaint', '').strip()
    #         login_id = int(request.POST.get('lid', 0))
    #         seekerid=request.POST['id']
    #
    #         print(f"Received: LONG_REQUEST_id={long_request_id}, complaint={complaint_text}, LOGIN_id={login_id}")
    #
    #         # Validate LONG_REQUEST_id
    #         if not requestlongterm_table.objects.filter(id=long_request_id).exists():
    #             print(f"Error: LONG_REQUEST_id {long_request_id} not found!")
    #             return JsonResponse({'status': 'error', 'message': 'Invalid LONG_REQUEST_id'})
    #
    #         # Ensure complaint is not empty
    #         if not complaint_text:
    #             print("Error: Complaint text is empty!")
    #             return JsonResponse({'status': 'error', 'message': 'Complaint cannot be empty'})
    #
    #         # Insert complaint
    #         # complaint = complaint_table(
    #         #     LOGIN_id=login_id,
    #         #     user=
    #         #     LONG_REQUEST_id=long_request_id,
    #         #     complaint=complaint_text,
    #         #     date=datetime.today().now(),
    #         #     reply="Pending",
    #         #     type="Long Term"
    #         # )
    #         complaint = complaint_table()
    #         complaint.LOGIN=login_table.objects.get(id=login_id)
    #         complaint.user=jobseeker_table.objects.get(id=seekerid)
    #         complaint.save()
    #         print("Complaint saved successfully!")
    #         return JsonResponse({'status': 'ok'})
    #
    #     except ValueError as ve:
    #         print(f"ValueError: {ve}")
    #         return JsonResponse({'status': 'error', 'message': 'Invalid input data'})
    #
    #     except Exception as e:
    #         print(f"Database Error: {e}")
    #         return JsonResponse({'status': 'error', 'message': 'Database error'})
    #
    # return JsonResponse({'status': 'error', 'message': 'Invalid request'})
    #


def seeker_view_salary_details(request):
    lid = request.POST['lid']
    job_history = salary_table.objects.filter(REQUESTTABLE__JOB_SEEKER__LOGIN_id=lid)
    l = []
    for i in job_history:
        l.append({
            'id':i.id,
            'Job_Vaccancy':i.REQUESTTABLE.JOB_VACCANCY.jobdescription,
            'transactiondetails':i.transactiondetails,
            'provider':i.REQUESTTABLE.JOB_VACCANCY.JOB_PROVIDERS.name,
            'totalamtrecieved':i.totalamtrecieved,
        })
    return JsonResponse({'status':'ok','data':l})

def update_status(request):
    rid = request.POST['rid']
    status = request.POST['status']

    try:
        job_request = request_table.objects.get(id=rid)
        job_request.status = status
        job_request.save()

        sid = request_table.objects.get(id = rid).JOB_SEEKER.id
        amount1 = wallet_table.objects.get(JOB_SEEKER = sid).Amount
        if status == "completed":
            wallet_table.objects.filter(JOB_SEEKER = sid).update(Amount = float(amount1)+100)
        else:
            pass
        return JsonResponse({'status': 'ok'})
    except request_table.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Job request not found'})

# def wallet_details(request):
#     lid = request.POST['lid']
#
#     a=wallet_table.objects.filter(JOB_SEEKER__LOGIN_id=lid)
#
#     if len(a)>0:
#         ab=wallet_table.objects.get(JOB_SEEKER__LOGIN_id=lid)
#         return JsonResponse({"status":"ok","amount":ab.Amount})
#     else:
#         return JsonResponse({"status": "no"})

# chatgpt

from django.http import JsonResponse

from django.http import JsonResponse


def wallet_details(request):
    lid = request.POST.get('lid')

    wallet_entries = wallet_table.objects.filter(JOB_SEEKER__LOGIN_id=lid)

    if wallet_entries.exists():
        ab = wallet_entries.first()
        amount_str = str(ab.Amount).strip()

        if amount_str == "" or amount_str.lower() == "null":
            amount = 0.0
        else:
            try:
                amount = float(amount_str)
            except ValueError:
                amount = 0.0

        return JsonResponse({"status": "ok", "amount": f"{amount:.2f}"})  # Format as a valid float string
    else:
        return JsonResponse({"status": "no"})


#
# def add_to_wallet(request):
#         lid = request.POST['lid']
#         Amount = request.POST['Amount']
#         job_seeker = jobseeker_table.objects.get(LOGIN_id=lid)
#
#         ob = wallet_table()
#         ob.JOB_SEEKER = job_seeker
#         ob.Amount = Amount
#         ob.save()
#         return JsonResponse({"status": "ok"})


# def add_to_wallet(request):
#     lid = request.POST['lid']
#     amount = request.POST['Amount']
#
#
#     job_seeker = jobseeker_table.objects.get(LOGIN_id=lid)
#
#     # Check if a wallet entry exists for this job seeker
#     wallet_entry, created = wallet_table.objects.get_or_create(JOB_SEEKER=job_seeker)
#
#     # Update the amount instead of creating a new record
#     wallet_entry.Amount = str(float(wallet_entry.Amount) + float(amount))  # Sum the amounts
#     wallet_entry.save()
#
#     return JsonResponse({"status": "ok", "message": "Wallet updated successfully"})

# chatgpt

def add_to_wallet(request):
    lid = request.POST.get('lid')
    amount = request.POST.get('Amount', '0')

    job_seeker = jobseeker_table.objects.get(LOGIN_id=lid)

    wallet_entry, created = wallet_table.objects.get_or_create(JOB_SEEKER=job_seeker)

    # Ensure the existing amount is a valid float
    existing_amount = wallet_entry.Amount.strip() if wallet_entry.Amount else "0"  # Handle empty values
    try:
        existing_amount = float(existing_amount)
    except ValueError:
        existing_amount = 0.0  # If invalid, reset to 0

    try:
        new_amount = float(amount)  # Convert the input amount to float
    except ValueError:
        return JsonResponse({"status": "error", "message": "Invalid amount value"})

    # Update the wallet amount
    wallet_entry.Amount = str(existing_amount + new_amount)
    wallet_entry.save()

    return JsonResponse({"status": "ok", "message": "Wallet updated successfully"})






def withdraw_from_wallet(request):
    lid = request.POST['lid']
    amount = float(request.POST['Amount'])  # Convert to float for calculations

    job_seeker = jobseeker_table.objects.get(LOGIN_id=lid)

    # Check if a wallet entry exists for this job seeker
    wallet_entry, created = wallet_table.objects.get_or_create(JOB_SEEKER=job_seeker)

    # Check if there is enough balance
    if float(wallet_entry.Amount) >= amount:
        wallet_entry.Amount = str(float(wallet_entry.Amount) - amount)  # Deduct the amount
        wallet_entry.save()
        return JsonResponse({"status": "ok", "message": "Withdrawal successful"})
    else:
        return JsonResponse({"status": "error", "message": "Insufficient balance"})




# def get_total_hours_worked_this_week(request):
#     seeker_id = request.POST['seekerId']
#
#     today = now().date()
#     start_of_week = today - timedelta(days=today.weekday())  # Monday of current week
#     end_of_week = start_of_week + timedelta(days=6)  # Sunday of current week
#
#     # Get all completed job requests for the given job seeker within this week
#     completed_requests = request_table.objects.filter(
#         JOB_SEEKER_id=seeker_id,
#         status="completed",
#         JOB_VACCANCY__datefrom__range=[start_of_week, end_of_week]
#     )
#
#     total_hours = 0
#     print(completed_requests)
#     for request in completed_requests:
#         job_vacancy = request.JOB_VACCANCY
#         time_from = datetime.strptime(job_vacancy.jobtimefrom, "%H:%M")  # Assuming format "HH:MM"
#         time_to = datetime.strptime(job_vacancy.jobtimeto, "%H:%M")
#
#         hours_worked = (time_to - time_from).seconds / 3600  # Convert seconds to hours
#         total_hours += hours_worked
#     print(total_hours,"=============")
#     return total_hours


# from django.http import JsonResponse
# from django.utils.timezone import now
# from datetime import timedelta, datetime
# from .models import request_table  # Ensure correct model import
# from datetime import datetime, timedelta
#
# def get_current_week_dates():
#     today = datetime.today().date()
#     start_of_week = today - timedelta(days=today.weekday()+1)
#     print(today)
#     print([(start_of_week + timedelta(days=i)) for i in range(7)])
#     return [(start_of_week + timedelta(days=i)) for i in range(7)]
def seconds_to_hours_minutes(seconds):
    hours = seconds // 3600  # Get full hours
    minutes = (seconds % 3600) // 60  # Get remaining minutes
    return f"{hours:02}:{minutes:02}"  # Format as HH:MM
from datetime import datetime, timedelta

def get_current_week():
    today = datetime.today()
    start_of_week = today - timedelta(days=today.weekday())  # Get Monday of current week
    week_dates = [(start_of_week + timedelta(days=i)).strftime('%Y-%m-%d') for i in range(7)]
    return week_dates




def get_total_hours_worked_this_week(request):
    if True:

        # res=get_current_week_dates()
        res=get_current_week()

        print("res=======")
        print(res)


        seeker_id = request.POST.get('seekerId')

        if not seeker_id:
            return JsonResponse({'error': 'Missing seekerId'}, status=400)
        total_hours = 0
        print(res)
        for i in res:

            print("date---",i)
            print("seeker_id",seeker_id)
            # Fetch completed job requests for this seeker within the current week
            completed_requests = request_table.objects.filter(
                JOB_SEEKER__LOGIN=seeker_id,
                status="completed",
                JOB_VACCANCY__datefrom__gte=i,
                JOB_VACCANCY__dateto__lte=i
            )


            print("000000000000009----------------------")
            print(completed_requests)

            for request in completed_requests:
                print("888888")
                job_vacancy = request.JOB_VACCANCY
                time_from = datetime.strptime(job_vacancy.jobtimefrom, "%I:%M %p")  # Assuming format "HH:MM"
                time_to = datetime.strptime(job_vacancy.jobtimeto, "%I:%M %p")

                hours_worked = (time_to - time_from).seconds   # Convert seconds to hours
                total_hours += hours_worked


                print(total_hours,"========")

        rr=seconds_to_hours_minutes(total_hours)
        rh=126000-total_hours
        rr1=seconds_to_hours_minutes(rh)
        print(total_hours, "=============",rr)
        return JsonResponse({'total_hours': rr+" worked \n "+rr1+" Pending"})  # ✅ Return JSON instead of int

# def assign_interview_details (request):
#     lid=request.POST['lid']
#     rid=request.POST['rid']
#     timeleft = request.POST['timeleft']
#     date = request.POST['date']
#
#     a=assign_table()
#     a.REQUEST_LONGTERM=requestlongterm_table.objects.get(id=rid)
#     a.timeleft=timeleft
#     a.date=date
#     a.lattitude = "lattitude"
#     a.longitude='longitude'
#     a.save()
#     return JsonResponse({'status':'ok'})

# chatgpt


def assign_interview_details(request):
    lid = request.POST.get('lid')
    rid = request.POST.get('rid')
    date = request.POST.get('date')
    timeleft = request.POST.get('timeleft')
    # Filter assignments for the given job seeker.
    # Adjust the filter based on how your job seeker is linked via LOGIN.
    assignments = assign_table.objects.filter(
        REQUEST_LONGTERM__JOB_SEEKER__LOGIN__id=lid
    ).select_related('REQUEST_LONGTERM__JOB_LONGTERM__JOB_PROVIDERS')

    data = []
    for assign in assignments:
        job_longterm = assign.REQUEST_LONGTERM.JOB_LONGTERM
        job_provider = job_longterm.JOB_PROVIDERS
        data.append({
            'id': assign.id,
            'date': assign.date.strftime("%Y-%m-%d"),
            'timeleft': assign.timeleft.strftime("%H:%M:%S"),
            'provider_name': job_provider.name,
            'provider_place': job_provider.place,
            # If your logo field is a FileField/ImageField, provide its URL:
            'logo':request.build_absolute_uri(job_provider.logo.url) ,
        })
    obj = assign_table()
    obj.REQUEST_LONGTERM_id = rid
    obj.timeleft = timeleft
    obj.date = date
    obj.save()

    return JsonResponse({'status': 'ok', 'message': 'Interview assigned successfully'})


def view_interview_details(request):
    lid = request.POST['lid']


    interview = assign_table.objects.filter(REQUEST_LONGTERM__JOB_SEEKER__LOGIN_id=lid)
    l = []
    for i in interview:
        l.append({
            'timeleft': str(i.timeleft),
            'provider_name': str(i.REQUEST_LONGTERM.JOB_LONGTERM.JOB_PROVIDERS.name),
            'date': str(i.date),
            'provider_place': str(i.REQUEST_LONGTERM.JOB_LONGTERM.JOB_PROVIDERS.place),
        })
    return JsonResponse({'status': 'ok', 'data': l})



def mstart(request):
    pid = request.GET.get('pid')

    request.session["pid"]=pid
    return render(request,"map_start.html",{"pid":pid})


def updateloc(request):
    lattitude = request.POST['lat']
    longitude = request.POST['lon']
    print(request.POST)

    ob=jobprovider_table.objects.get(id=request.POST["pid"])
    ob.longitude=longitude
    ob.lattitude=lattitude
    ob.save()
    return HttpResponse("success,Go Back............")

def search_place(request):
    place_name = request.POST.get('place_name')
    obj = jobprovider_table.objects.filter(place_name_icontains = place_name)
    mdata = []
    for hospital in obj:
        data = {
            'id': jobprovider_table.id,
            'place': jobprovider_table.place_name,
        }
        mdata.append(data)
    return JsonResponse({"status": "ok", "data": mdata})



def submit_app_feedback(request):
    if request.method == "POST":
        try:
            login_id = request.POST.get("login_id")  # User ID (Job Provider/Seeker)
            feedback_text = request.POST.get("feedback", "").strip()
            feedback_type = request.POST.get("type", "").strip()  # Provider/Seeker

            if not login_id or not feedback_text or not feedback_type:
                return JsonResponse({"status": "error", "message": "All fields are required"})

            # Check if user exists
            user = login_table.objects.filter(id=login_id).first()
            if not user:
                return JsonResponse({"status": "error", "message": "Invalid User"})

            # Save feedback
            appfeedback_table.objects.create(
                LOGIN=user,
                date=now().date(),
                feedback=feedback_text,
                type=feedback_type
            )

            return JsonResponse({"status": "ok", "message": "Feedback submitted successfully"})

        except Exception as e:
            return JsonResponse({"status": "error", "message": str(e)})

    return JsonResponse({"status": "error", "message": "Invalid request method"})

# cards in provider

def get_total_logins(request):
    total_logins = login_table.objects.count()  # Count all entries in login_table
    return JsonResponse({"total_profiles": total_logins})  # Return JSON response
