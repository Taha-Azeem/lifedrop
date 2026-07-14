from django.db import models


class BloodBank(models.Model):
    blood_bank_id = models.AutoField(primary_key=True)
    admin = models.ForeignKey('core.Admin', on_delete=models.CASCADE)
    city = models.ForeignKey('core.City', on_delete=models.PROTECT)
    blood_bank_name = models.CharField(max_length=150)
    address = models.CharField(max_length=255, blank=True, null=True)
    contact_number = models.CharField(max_length=20, blank=True, null=True)
    email = models.EmailField(blank=True, null=True)
    manager_name = models.CharField(max_length=100, blank=True, null=True)
    opening_hours = models.CharField(max_length=100, blank=True, null=True)
    blood_storage_capacity = models.IntegerField(null=True, blank=True)  # in units
    registration_date = models.DateField(auto_now_add=True, null=True)

    class Meta:
        db_table = 'Blood_Bank'
        verbose_name = 'Blood Bank'
        verbose_name_plural = 'Blood Banks'

    def __str__(self):
        return self.blood_bank_name


class BloodStock(models.Model):
    stock_id = models.AutoField(primary_key=True)
    blood_bank = models.ForeignKey(BloodBank, on_delete=models.CASCADE, related_name='stocks')
    blood_group = models.ForeignKey('core.BloodGroup', on_delete=models.PROTECT)
    admin = models.ForeignKey('core.Admin', on_delete=models.PROTECT, null=True, blank=True)
    quantity = models.IntegerField(default=0)  # in units
    last_updated_date = models.DateField(auto_now=True)
    expiration_date = models.DateField(null=True, blank=True)

    class Meta:
        db_table = 'Blood_Stock'
        verbose_name = 'Blood Stock'
        verbose_name_plural = 'Blood Stocks'
        unique_together = ('blood_bank', 'blood_group')

    def __str__(self):
        return f"{self.blood_bank} - {self.blood_group} ({self.quantity} units)"
