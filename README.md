# 🏪 Sistem Kasir - Panduan Instalasi & Menjalankan Aplikasi

Aplikasi Sistem Kasir berbasis Java Web (JSP & Servlet MVC) menggunakan database MySQL.

---

## 🚀 Cara Menjalankan Project

### 1. Import Database
* Buka **XAMPP Control Panel** -> klik **Start** pada Apache & MySQL.
* Buka browser ke: `http://localhost/phpmyadmin/`
* Buat database baru bernama: **`kasir_db`**
* Pilih database tersebut -> klik tab **Import** -> klik **Choose File**.
* Pilih file **`kasir_db.sql`** yang ada di folder project ini.
* Klik **Import** (atau **Go**) pada bagian bawah.

### 2. Buka Project di NetBeans (atau IDE Anda)
* Buka **NetBeans IDE** -> pilih menu **File** -> **Open Project**.
* Cari dan pilih folder project **`Sistem_Kasir`**, lalu klik **Open Project**.

### 3. Konfigurasi Server Tomcat (Jika belum didaftarkan di NetBeans)
* Klik tab **Services** di panel kiri -> klik kanan pada **Servers** -> **Add Server**.
* Pilih **Apache Tomcat or TomEE** -> klik **Next**.
* Klik **Browse** dan pilih folder instalasi Apache Tomcat di komputer Anda.
* Masukkan username/password bebas -> klik **Finish**.

### 3. Jalankan Aplikasi
* Klik kanan pada nama project -> pilih **Clean and Build**
* Klik kanan lagi pada nama project -> pilih **Run**.
* Aplikasi akan otomatis terbuka di browser Anda dengan URL:  
    **`http://localhost:8080/Sistem_Kasir/`**

---
*Semoga demo dan presentasi Anda berjalan lancar! Semoga sukses! ✨*
