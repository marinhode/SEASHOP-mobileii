import os
import threading
import customtkinter as ctk
from tkinter import filedialog, messagebox
from PyPDF2 import PdfReader


# ----------------- Função que verifica PDF --------------------
def is_pdf_corrupted(path: str) -> bool:
    try:
        with open(path, "rb") as f:
            reader = PdfReader(f)
            _ = reader.pages  # força leitura estrutural
        return False
    except Exception:
        return True


# ----------------- Lógica principal ---------------------------
def start_scan():
    folder = path_entry.get().strip()

    if not os.path.isdir(folder):
        messagebox.showerror("Erro", "Caminho inválido!")
        return

    scan_button.configure(state="disabled")
    browse_button.configure(state="disabled")
    progress_bar.set(0)
    corrupted_listbox.delete("1.0", ctk.END)


    threading.Thread(target=scan_folder, args=(folder,), daemon=True).start()


def scan_folder(folder):
    files = [f for f in os.listdir(folder) if f.lower().endswith(".pdf")]
    total = len(files)

    if total == 0:
        messagebox.showinfo("Aviso", "Nenhum PDF encontrado na pasta.")
        reset_buttons()
        return

    for i, file in enumerate(files, start=1):
        full_path = os.path.join(folder, file)

        if is_pdf_corrupted(full_path):
            corrupted_listbox.insert(ctk.END, file)

        progress_bar.set(i / total)

    messagebox.showinfo("Finalizado", "Verificação concluída!")
    reset_buttons()


def reset_buttons():
    scan_button.configure(state="normal")
    browse_button.configure(state="normal")


# ----------------- Interface gráfica --------------------------
ctk.set_appearance_mode("dark")
ctk.set_default_color_theme("blue")

app = ctk.CTk()
app.title("Verificador de PDFs Corrompidos")
app.geometry("600x500")


# Título
title = ctk.CTkLabel(
    app,
    text="Verificador de PDFs Corrompidos",
    font=("Segoe UI", 22, "bold")
)
title.pack(pady=20)


# Campo de caminho
frame = ctk.CTkFrame(app)
frame.pack(pady=10, fill="x", padx=20)

path_entry = ctk.CTkEntry(frame, placeholder_text="Cole ou selecione o caminho da pasta...", width=420)
path_entry.pack(side="left", padx=10, pady=10)


def browse():
    folder = filedialog.askdirectory()
    if folder:
        path_entry.delete(0, ctk.END)
        path_entry.insert(0, folder)


browse_button = ctk.CTkButton(frame, text="Selecionar", command=browse, width=80)
browse_button.pack(side="left", padx=10)


# Botão iniciar
scan_button = ctk.CTkButton(app, text="Iniciar Verificação", command=start_scan, width=200, height=40)
scan_button.pack(pady=20)


# Barra de progresso
progress_bar = ctk.CTkProgressBar(app, width=400)
progress_bar.set(0)
progress_bar.pack(pady=10)


# Lista de arquivos corrompidos
corrupted_label = ctk.CTkLabel(app, text="Arquivos Corrompidos Encontrados:", font=("Segoe UI", 16))
corrupted_label.pack(pady=10)

corrupted_listbox = ctk.CTkTextbox(app, width=400, height=180)
corrupted_listbox.pack(pady=5)


# ----------------- Start --------------------------
app.mainloop()
