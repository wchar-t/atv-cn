from django.db import models

class Documento(models.Model):
    arquivo = models.FileField(upload_to="documentos/")
    criado_em = models.DateTimeField(auto_now_add=True)
