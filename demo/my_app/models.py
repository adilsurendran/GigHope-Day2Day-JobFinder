from django.db import models

# Create your models here.
class login_table(models.Model):
    user_name=models.CharField(max_length=100)
    password=models.CharField(max_length=100)
    type=models.CharField(max_length=100)

class jobprovider_table(models.Model):
    LOGIN=models.ForeignKey(login_table,on_delete=models.CASCADE)
    name=models.CharField(max_length=100)
    email=models.EmailField()
    phone=models.BigIntegerField()
    lattitude=models.CharField(max_length=100)
    longitude=models.CharField(max_length=100)
    pin=models.BigIntegerField()
    place=models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    license=models.FileField()
    logo=models.FileField()

class jobseeker_table(models.Model):
    LOGIN=models.ForeignKey(login_table,on_delete=models.CASCADE)
    name=models.CharField(max_length=100)
    email=models.CharField(max_length=100)
    phone=models.BigIntegerField()
    qualification=models.CharField(max_length=100)
    experience=models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    age=models.BigIntegerField()
    proof=models.FileField()
    photo=models.FileField()
    place=models.CharField(max_length=100)





class appfeedback_table(models.Model):
    LOGIN=models.ForeignKey(login_table,on_delete=models.CASCADE)
    date=models.DateField()
    feedback=models.CharField(max_length=5000)
    type = models.CharField(max_length=1000)


class jobvaccancy_table(models.Model):
    JOB_PROVIDERS=models.ForeignKey(jobprovider_table,on_delete=models.CASCADE)
    jobdescription=models.CharField(max_length=1000)
    jobtimefrom=models.CharField(max_length=100)
    jobtimeto = models.CharField(max_length=100)
    status=models.CharField(max_length=100)
    salary=models.BigIntegerField()
    noof_vaccancy = models.CharField(max_length=100,null=True,blank=True)
    jobnumber = models.CharField(max_length=100,null=True,blank=True)
    datefrom = models.DateField()
    dateto = models.DateField()

class feedback_table(models.Model):
    JOB_PROVIDERS=models.ForeignKey(jobprovider_table,on_delete=models.CASCADE)
    JOB_SEEKER=models.ForeignKey(jobseeker_table,on_delete=models.CASCADE)
    rating = models.CharField(max_length=5000)
    feedback = models.CharField(max_length=5000)
    date = models.DateField()
    type = models.CharField(max_length=1000)

class request_table(models.Model):
    JOB_VACCANCY=models.ForeignKey(jobvaccancy_table,on_delete=models.CASCADE)
    JOB_SEEKER=models.ForeignKey(jobseeker_table, on_delete=models.CASCADE)
    status = models.CharField(max_length=5000)
    date = models.DateField()
    message = models.CharField(max_length=100,null=True,blank=True)
    amount = models.CharField(max_length=100)






class joblongterm_table(models.Model):
    JOB_PROVIDERS = models.ForeignKey(jobprovider_table, on_delete=models.CASCADE)
    salary = models.BigIntegerField()
    experience=models.CharField(max_length=100)
    status = models.CharField(max_length=100)
    jobtimefrom = models.CharField(max_length=100)
    jobtimeto = models.CharField(max_length=100)
    datefrom = models.DateField()
    dateto = models.DateField()
    noof_vaccancy = models.CharField(max_length=100)
    jobnumber = models.CharField(max_length=100)
    jobdescription = models.CharField(max_length=1000)
    qualification = models.CharField(max_length=500)




class requestlongterm_table(models.Model):
    JOB_LONGTERM =  models.ForeignKey(joblongterm_table, on_delete=models.CASCADE)
    JOB_SEEKER = models.ForeignKey(jobseeker_table, on_delete=models.CASCADE)
    status = models.CharField(max_length=5000)
    date = models.DateField()


class  complaint_table(models.Model):
    LOGIN=models.ForeignKey(login_table,on_delete=models.CASCADE)
    user=models.ForeignKey(jobseeker_table,on_delete=models.CASCADE)
    JOB_REQUEST=models.ForeignKey(request_table,on_delete=models.CASCADE)
    LONG_REQUEST=models.ForeignKey(requestlongterm_table,on_delete=models.CASCADE,null=True,blank=True)
    complaint=models.CharField(max_length=5000)
    date=models.DateField()
    reply=models.CharField(max_length=5000)
    type = models.CharField(max_length=1000)


class assign_table(models.Model):
    REQUEST_LONGTERM =  models.ForeignKey(requestlongterm_table, on_delete=models.CASCADE)
    timeleft=models.TimeField()
    # lattitude = models.CharField(max_length=1000)
    # longitude = models.CharField(max_length=1000)
    date = models.DateField()

class wallet_table(models.Model):
    JOB_SEEKER = models.ForeignKey(jobseeker_table, on_delete=models.CASCADE)
    Amount = models.CharField(max_length=100)

class salary_table(models.Model):
    REQUESTTABLE = models.ForeignKey(request_table, on_delete=models.CASCADE)
    transactiondetails = models.CharField(max_length=1000)
    totalamtrecieved = models.BigIntegerField()










































# class workingtime_table(models.Model):
#     totalhour=models.CharField(max_length=100)
#     hoursleft=models.TimeField()
#     alert=models.CharField(max_length=100)
#     month=models.CharField(max_length=100)










