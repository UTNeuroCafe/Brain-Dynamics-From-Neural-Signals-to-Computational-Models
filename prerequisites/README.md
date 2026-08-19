# پیش‌نیازهای آماری دوره Brain Dynamics

## 1) متغیر تصادفی و توصیف داده — ضروری
از Rice، فصل‌های 2 و 10:
- Random variables
- Mean / median / dispersion
- Histogram و visualization

برای کار با سیگنال، قبل از هر مدل باید بتوان ویژگی‌های توزیعی داده را توصیف کرد.

## 2) امید ریاضی، variance، covariance و correlation — بسیار ضروری
از Rice، فصل 4:
- Expected value
- Variance
- Covariance
- Correlation

**کاربرد:** functional connectivity در ساده‌ترین برداشت‌ها اغلب با وابستگی آماری بین سیگنال‌ها آغاز می‌شود؛ باید تفاوت correlation با causation روشن باشد.

## 3) نمونه‌گیری و قضایای حدی — توصیه‌شده
از Rice، فصل‌های 5 و 6:
- Law of Large Numbers
- Central Limit Theorem
- Sampling distributions
- t/F/chi-square distributions

## 4) آزمون فرض — ضروری
از Rice، فصل 9 و کتاب Bingol:
- p-value
- Confidence intervals
- t-tests
- ANOVA
- اهمیت assumptions و sample size

## 5) رگرسیون خطی — توصیه‌شده
از Rice، فصل 14 و کتاب Bingol:
- Linear least squares
- Regression coefficients
- Residuals
- Multiple regression

## 6) مرز دو کتاب: Signal Processing و Time Series
دوره شامل EEG، oscillations و neural dynamics است، اما دو کتاب آماری منبع اصلی برای موارد زیر نیستند:
- sampling rate و aliasing
- filtering
- Fourier transform / FFT
- power spectral density
- phase / coherence
- time-frequency analysis
- dynamical systems

بنابراین این‌ها **پیش‌نیاز تکمیلی خارج از دو کتاب** هستند و بهتر است پیش از ورکشاپ EEG حداقل به‌صورت مقدماتی مرور شوند.

## مسیر مطالعه پیشنهادی
Rice 2 → 4 → 5/6 → 9 → 10 → 14، سپس Bingol برای آزمون‌ها، ANOVA و regression در Python؛ در کنار آن یک مرور کوتاه Signal Processing.

## منابع مبنا

این بخش پیش‌نیاز بر مبنای دو منبع زیر طراحی شده است:

1. **John A. Rice — Mathematical Statistics and Data Analysis (3rd ed.)**
2. **Gokhan Bingol — Introduction to Essential Statistical Tests for Engineers with Python (2024)**

هدف، بازنویسی کتاب‌ها نیست؛ بلکه انتخاب حداقل مباحث آماری لازم برای ورود به محتوای همین دوره است.
