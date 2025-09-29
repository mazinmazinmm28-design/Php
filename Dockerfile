# نستخدم صورة PHP الرسمية
FROM php:8.1-cli

# تثبيت بعض الأدوات والامتدادات اللي تنفع مع PHP
RUN apt-get update && apt-get install -y \
    unzip \
    git \
    curl \
    && docker-php-ext-install pcntl

# نحدد مجلد العمل
WORKDIR /app

# ننسخ كل ملفات المشروع داخل الحاوية
COPY . /app

# إذا عندك composer.json للباكجات
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer
RUN [ -f composer.json ] && composer install || true

# الأمر الافتراضي لتشغيل البوت
CMD ["php", "main.php"]