# پیش‌نیازهای آماری و محاسباتی — Neural Dynamics Across Scales

<p align="center">
<img src="https://img.shields.io/badge/Core-Statistics_%7C_Signals_%7C_Connectivity-173B57?style=flat-square" />
<img src="https://img.shields.io/badge/Data-EEG_%26_Brain_Signals-0A7D7C?style=flat-square" />
<img src="https://img.shields.io/badge/Practice-Python-3776AB?style=flat-square&logo=python&logoColor=white" />
</p>

این پیش‌نیازها برای عبور از **brain signal خام** به **oscillation، dependence، functional connectivity و neural dynamics** تنظیم شده‌اند. محور آماری اصلی، توصیف سیگنال، variability، covariance/correlation، regression و استنباط است؛ محور محاسباتی نیز sampling، frequency و time-series intuition است.

## خروجی مورد انتظار

- یک signal را با mean، variance و distribution توصیف کنید.
- covariance/correlation دو time series را محاسبه و محدودیت تفسیر آن را توضیح دهید.
- sampling rate، Nyquist frequency و aliasing را در سطح مقدماتی بفهمید.
- waveform را به time و frequency domain مرتبط کنید.
- مفهوم power spectrum و band power را توضیح دهید.
- regression را برای رابطه‌ی سیگنال و متغیر رفتاری بفهمید.
- connectivity را از causality جدا کنید.

---

## 1. آمار توصیفی سیگنال

برای signal $x_t$:


$$
\bar{x}=\frac{1}{T}\sum_{t=1}^{T}x_t
$$



$$
s^2=\frac{1}{T-1}\sum_{t=1}^{T}(x_t-\bar{x})^2
$$


### مفاهیم
- mean / median
- variance / standard deviation
- histogram
- outliers
- normalization / z-score

**مطالعه پیشنهادی:** Rice, Chapters 4 و 10.

---

## 2. Random Variables و noise

سیگنال ثبت‌شده ترکیبی از فعالیت موردنظر، background activity و measurement noise است. نگاه احتمالاتی کمک می‌کند variability را به‌عنوان بخش طبیعی داده ببینیم.

### مرور
- continuous random variables
- normal distribution
- expectation
- variance

**مطالعه پیشنهادی:** Rice, Chapters 2 و 4.

---

## 3. Covariance و Correlation

برای دو signal $X,Y$:


$$
r=\frac{Cov(X,Y)}{s_Xs_Y}
$$


### نکات تفسیر
- correlation شدت association خطی را خلاصه می‌کند.
- correlation صفر لزوماً به معنی independence نیست.
- correlation بالا به‌تنهایی جهت اثر یا causality را مشخص نمی‌کند.
- shared input می‌تواند correlation ایجاد کند.

**مطالعه پیشنهادی:** Rice, Chapter 4.3.

---

## 4. Sampling و Sampling Distribution

دو مفهوم متفاوت را جدا کنید:

1. **sampling در آمار:** گرفتن نمونه از population.
2. **sampling در signal processing:** اندازه‌گیری signal در زمان‌های گسسته.

از نظر آماری، CLT و standard error برای uncertainty estimateها مهم‌اند.

**مطالعه پیشنهادی:** Rice, Chapters 5–6.

---

## 5. Hypothesis Testing برای مقایسه‌ی conditionها

نمونه سؤال‌ها:
- آیا alpha power بین دو condition فرق دارد؟
- آیا connectivity metric پس از intervention تغییر کرده است؟
- آیا یک feature سیگنال با baseline تفاوت دارد؟

### ابزار پایه
- one-sample t-test
- paired t-test
- independent t-test / Welch
- ANOVA
- confidence interval

**مطالعه پیشنهادی:** Rice, Chapters 9، 11، 12؛ Bingol, Chapters 4 و 6.

---

## 6. Regression برای ارتباط signal و behavior


$$
y=\beta_0+\beta_1x_1+\cdots+\beta_px_p+\varepsilon
$$


### کاربرد مفهومی
- پیش‌بینی behavior از neural featureها
- کنترل covariateها
- بررسی association میان power/connectivity و outcome
- residual analysis

**مطالعه پیشنهادی:** Rice, Chapter 14؛ Bingol, Chapter 7.

---

## 7. زمان گسسته و Sampling Rate

اگر signal با نرخ $f_s$ نمونه‌برداری شود، فاصله‌ی زمانی نمونه‌ها:


$$
\Delta t=\frac{1}{f_s}
$$


Nyquist frequency:


$$
f_N=\frac{f_s}{2}
$$


### مثال
اگر EEG با 500 Hz ثبت شود، Nyquist frequency برابر 250 Hz است.

### مفهوم aliasing
فرکانس‌های بالاتر از محدوده‌ی قابل نمایش می‌توانند به شکل فرکانس‌های کاذب در داده ظاهر شوند.

---

## 8. موج سینوسی: دامنه، فرکانس و فاز


$$
x(t)=A\sin(2\pi ft+\phi)
$$


- $A$: amplitude
- $f$: frequency
- $\phi$: phase

فهم این رابطه برای ورود به oscillationهای EEG ضروری است.

---

## 9. Fourier Transform intuition

یک signal پیچیده را می‌توان به مؤلفه‌های فرکانسی تجزیه کرد.

### مفاهیم لازم
- time domain
- frequency domain
- amplitude spectrum
- power spectrum
- frequency resolution

هدف این است که بدانیم «چه فرکانس‌هایی با چه قدرتی» در signal حضور دارند.

---

## 10. Power Spectral Density و Band Power

در EEG معمولاً power در bandهای فرکانسی خلاصه می‌شود. پیش از تفسیر band power باید اثر windowing، segment length، sampling rate و normalization را در نظر گرفت.

### تمرین
یک signal شامل 10 Hz و 30 Hz بسازید، FFT بگیرید و دو peak را پیدا کنید.

---

## 11. Filtering intuition

### انواع پایه
- low-pass
- high-pass
- band-pass
- notch

### مفاهیم
- cutoff frequency
- filter order در سطح مفهومی
- phase distortion
- edge effects

در تحلیل EEG باید بدانید filtering بخشی از داده را تغییر می‌دهد و انتخاب parameterها بر نتیجه اثر دارد.

---

## 12. Autocorrelation و وابستگی زمانی

برای time series، observationها لزوماً مستقل نیستند.

Autocorrelation at lag $k$:


$$
Corr(x_t,x_{t-k})
$$


این مفهوم پلی بین statistics کلاسیک و temporal structure سیگنال است.

---

## 13. Connectivity: association در برابر causality

### Functional connectivity
در سطح مقدماتی، وابستگی آماری بین signalهای نواحی مختلف را خلاصه می‌کند.

### معیارهای مفهومی
- correlation
- coherence
- phase-based association

### احتیاط
هم‌بستگی دو signal می‌تواند از common source، volume conduction، preprocessing یا artifact نیز ناشی شود.

---

## 14. Python readiness

```python
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
```

مهارت‌های پیشنهادی:
- ساخت time vector
- رسم time series
- mean / variance / correlation
- FFT با NumPy
- slicing بازه‌های زمانی
- مدیریت matrix `channels × time`
- نوشتن function برای محاسبه feature

### تمرین پیشنهادی
یک signal پنج‌ثانیه‌ای با sampling rate برابر 250 Hz بسازید که ترکیب 8 Hz و 20 Hz به‌همراه noise باشد؛ time series و power spectrum آن را رسم کنید.

---

## 15. چک‌لیست ورود به کلاس

- [ ] mean، variance و correlation را می‌فهمم.
- [ ] p-value و confidence interval را درست تفسیر می‌کنم.
- [ ] paired t-test و ANOVA را می‌شناسم.
- [ ] regression ساده را می‌خوانم.
- [ ] sampling rate و Nyquist برایم روشن است.
- [ ] amplitude، frequency و phase را از هم جدا می‌کنم.
- [ ] time domain و frequency domain را می‌فهمم.
- [ ] FFT و power spectrum را در سطح مقدماتی می‌شناسم.
- [ ] correlation/connectivity را معادل causality نمی‌دانم.

## ترتیب مطالعه‌ی فشرده

Rice 2 → 4 → 5/6 → 9 → 10 → 11/12 → 14؛ Bingol 2.3–2.4 → 4 → 6 → 7؛ سپس sampling، sinusoid، FFT، PSD و filtering مقدماتی.
