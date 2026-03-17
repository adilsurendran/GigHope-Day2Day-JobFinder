from django.contrib import admin

from my_app.models import *

# Register your models here.
admin.site.register(login_table)
admin.site.register(jobprovider_table)
admin.site.register(jobseeker_table)
admin.site.register(appfeedback_table)
admin.site.register(jobvaccancy_table)
admin.site.register(feedback_table)
admin.site.register(request_table)
admin.site.register(joblongterm_table)
admin.site.register(requestlongterm_table)
admin.site.register(complaint_table)
admin.site.register(assign_table)
admin.site.register(wallet_table)
admin.site.register(salary_table)