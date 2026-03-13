clc; % komut penceresini temizler
clear; % workspace'teki degiskenleri siler
close all; % acik olan tum grafik pencerelerini kapatir

% KULLANICIDAN GIRDILER ALINIYOR

x = input('Lutfen x degerini giriniz: '); % kullanicidan x degeri alinir
n = input('Taylor serisinde kullanilacak terim sayisini giriniz: '); % kullanicidan terim sayisi alinir

% TAYLOR SERISI ILE e^x HESABI

taylor_sonuc = 0; % Taylor sonucunu tutacak degisken

for i = 0:n-1 % Taylor serisinin terimleri icin dongu baslatilir
    
    ust = x^i; % x'in i. kuvveti hesaplanir
    
    alt = factorial(i); % i faktoriyel hesaplanir
    
    terim = ust / alt; % Taylor serisinin o anki terimi hesaplanir
    
    taylor_sonuc = taylor_sonuc + terim; % hesaplanan terim toplama eklenir
    
end

% GERCEK SONUC (SADECE KARSILASTIRMA ICIN)

gercek_sonuc = exp(x); % MATLAB'in hazir exp(x) fonksiyonu ile gercek sonuc hesaplanir

% SONUCLAR EKRANA YAZDIRILIR

fprintf('Taylor serisi ile hesaplanan sonuc: %f\n', taylor_sonuc); % Taylor sonucu yazdirilir

fprintf('MATLAB exp(x) sonucu: %f\n', gercek_sonuc); % gercek sonuc yazdirilir

% GRAFIK ICIN DEGERLER OLUSTURULUR

x_degerleri = -2:0.1:2; % grafik cizmek icin x degerleri olusturulur

gercek_grafik = exp(x_degerleri); % gercek e^x fonksiyonu hesaplanir

taylor_grafik = zeros(size(x_degerleri)); % Taylor grafigi icin bos dizi olusturulur

% HER X DEGERI ICIN TAYLOR HESABI YAPILIR

for j = 1:length(x_degerleri) % tum x degerleri icin dongu
    
    toplam = 0; % her hesap icin toplam sifirlanir
    
    for i = 0:n-1 % Taylor serisi hesaplanir
        
        ust = x_degerleri(j)^i; % x'in kuvveti hesaplanir
        
        alt = factorial(i); % faktoriyel hesaplanir
        
        terim = ust / alt; % Taylor terimi bulunur
        
        toplam = toplam + terim; % terim toplama eklenir
        
    end
    
    taylor_grafik(j) = toplam; % hesaplanan sonuc diziye kaydedilir
    
end

% GRAFIK CIZDIRME

figure; % yeni grafik penceresi acilir

plot(x_degerleri, gercek_grafik,'b','LineWidth',2); % gercek e^x grafigi

hold on; % ayni grafikte ikinci cizimi yapabilmek icin

plot(x_degerleri, taylor_grafik,'r--','LineWidth',2); % Taylor yaklasim grafigi

xlabel('x degeri'); % x ekseni etiketi

ylabel('f(x)'); % y ekseni etiketi

title('e^x Fonksiyonu ve Taylor Serisi Yaklasimi'); % grafik basligi

legend('Gercek e^x','Taylor Yaklasimi'); % grafik aciklamasi

grid on; % grafige kareli arka plan ekler