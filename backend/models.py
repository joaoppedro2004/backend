from django.db import models

class Estudante(models.Model):
    nome = models.CharField(max_length=150)
    matricula = models.CharField(max_length=20, unique=True)
    curso = models.CharField(max_length=100)
    status = models.CharField(max_length=20)

class Fatura(models.Model):
    estudante = models.ForeignKey(Estudante, on_delete=models.CASCADE)
    valor = models.DecimalField(max_digits=10, decimal_places=2)
    vencimento = models.DateField()
    status_pagamento = models.CharField(max_length=20)

class Pagamento(models.Model):
    fatura = models.ForeignKey(Fatura, on_delete=models.CASCADE)
    metodo = models.CharField(max_length=20)  # PIX, Boleto, Cartão
    data = models.DateTimeField(auto_now_add=True)
    status = models.CharField(max_length=20)

class Bolsa(models.Model):
    estudante = models.ForeignKey(Estudante, on_delete=models.CASCADE)
    tipo = models.CharField(max_length=50)
    percentual = models.IntegerField()
