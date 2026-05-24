<div dir="rtl">

# مدل OSI و Troubleshooting

## 1. توضیح لایه‌های OSI

**Layer 1 – Physical**  
انتقال بیت‌ها روی رسانه فیزیکی مانند کابل شبکه، فیبر یا سیگنال بی‌سیم.

**Layer 2 – Data Link**  
مدیریت MAC Address و ارتباط بین دستگاه‌ها در یک شبکه محلی و ساخت Frame.

**Layer 3 – Network**  
مسئول آدرس‌دهی IP و مسیریابی بسته‌ها بین شبکه‌های مختلف.

**Layer 4 – Transport**  
مدیریت انتقال داده بین دو سیستم با استفاده از TCP و UDP و استفاده از Port ها.

**Layer 5 – Session**  
ایجاد، مدیریت و پایان دادن به Session بین دو برنامه.

**Layer 6 – Presentation**  
تبدیل فرمت داده، رمزنگاری و فشرده‌سازی اطلاعات.

**Layer 7 – Application**  
ارتباط مستقیم برنامه‌های کاربر با شبکه مانند HTTP ،DNS و FTP.

---

# 2. سناریو Troubleshooting
**سناریو:** کاربر نمی‌تواند به یک Website دسترسی داشته باشد.

عیب‌یابی را از **Layer 1 تا Layer 7** انجام می‌دهیم.

---

## Layer 1 – Physical

چیزهایی که باید بررسی شود:

- وصل بودن کابل شبکه
- روشن بودن LED کارت شبکه
- سالم بودن کابل یا پورت سوئیچ

ابزار لینوکس:

ethtool eth0

---

## Layer 2 – Data Link

چیزهایی که باید بررسی شود:

- داشتن MAC Address
- فعال بودن Network Interface
- بررسی جدول ARP

ابزارهای لینوکس:

ip link

arp -a

---

### لایه 3 – Network
**چه چیزی بررسی شود:**
- داشتن IP Address
- دسترسی به Gateway
- مسیرهای شبکه (Routing)

**ابزار لینوکس:**

ip addr

ping 8.8.8.8

ip route

---

### لایه 4 – Transport
**چه چیزی بررسی شود:**
- باز بودن پورت‌های 80 یا 443
- جلوگیری نکردن فایروال از اتصال

**ابزار لینوکس:**

ss -tuln

nc -zv google.com 443

---

### لایه 5 – Session
**چه چیزی بررسی شود:**
- برقرار شدن نشست بین کلاینت و سرور
- وضعیت اتصال‌های TCP

**ابزار لینوکس:**
ss -ant

---

### لایه 6 – Presentation
**چه چیزی بررسی شود:**
- صحت SSL/TLS
- اعتبار گواهینامه

**ابزار لینوکس:**

openssl s_client -connect google.com:443

---

### لایه 7 – Application
**چه چیزی بررسی شود:**
- کارکرد DNS
- پاسخ HTTP از سرور

**ابزار لینوکس:**

dig google.com

curl -I https://google.com
</div>