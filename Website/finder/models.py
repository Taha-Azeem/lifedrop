from django.db import models


class Finder(models.Model):
    finder_id = models.AutoField(primary_key=True)
    user = models.OneToOneField('core.User', on_delete=models.CASCADE, related_name='finder_profile')
    emergency_contact_name = models.CharField(max_length=100, blank=True, null=True)
    emergency_contact_phone = models.CharField(max_length=20, blank=True, null=True)
    purpose_of_request = models.CharField(max_length=255, blank=True, null=True)
    registration_date = models.DateField(auto_now_add=True, null=True)

    class Meta:
        db_table = 'Finder'
        verbose_name = 'Finder'
        verbose_name_plural = 'Finders'

    def __str__(self):
        return f"{self.user.get_full_name()}"


class BloodRequest(models.Model):
    STATUS_CHOICES = [
        ('pending', 'Pending'),
        ('fulfilled', 'Fulfilled'),
        ('canceled', 'Canceled'),
    ]
    URGENCY_CHOICES = [
        ('high', 'High'),
        ('medium', 'Medium'),
        ('low', 'Low'),
    ]

    request_id = models.AutoField(primary_key=True)
    finder = models.ForeignKey(Finder, on_delete=models.CASCADE, related_name='requests')
    blood_group = models.ForeignKey('core.BloodGroup', on_delete=models.PROTECT)
    city = models.ForeignKey('core.City', on_delete=models.PROTECT)
    admin = models.ForeignKey('core.Admin', on_delete=models.PROTECT, null=True, blank=True)
    request_date = models.DateField(auto_now_add=True)
    urgency_level = models.CharField(max_length=10, choices=URGENCY_CHOICES)
    status = models.CharField(max_length=15, choices=STATUS_CHOICES, default='pending')
    message = models.TextField(blank=True, null=True)

    class Meta:
        db_table = 'Blood_Request'
        verbose_name = 'Blood Request'
        verbose_name_plural = 'Blood Requests'
        ordering = ['-request_date']

    def __str__(self):
        return f"Request #{self.request_id} - {self.blood_group} ({self.status})"
