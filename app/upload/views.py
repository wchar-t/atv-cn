from django.shortcuts import render, redirect
from .forms import DocumentoForm

def upload_view(request):
    if request.method == "POST":
        form = DocumentoForm(request.POST, request.FILES)
        if form.is_valid():
            form.save()
            return redirect("/upload/?enviado")
    else:
        form = DocumentoForm()
    return render(request, "upload.html", {"form": form})

