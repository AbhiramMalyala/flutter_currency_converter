# 💱 Currency Converter App (Flutter)

A simple **Flutter application** that converts USD (United States Dollar) to INR (Indian Rupee) using a free currency API.

---

## 📱 Features
- Enter an amount in USD and convert it to INR.
- Fetches live exchange rates from [CurrencyFreaks API](https://currencyfreaks.com/).
- Clean and minimal UI using **Material Design**.
- Error handling (fallback value if API fails).

---

## 🛠️ Technologies Used
- **Flutter** (Dart)
- **HTTP package** for API calls
- **CurrencyFreaks API** for real-time exchange rates

---

## 📂 Project Structure
lib/
┣ api_call.dart # Handles API request for exchange rates
┣ currency_con.dart # UI and logic for currency converter
┗ main.dart # App entry point


---

## ⚙️ Setup & Installation

1. **Clone the repository**  
   ```bash
   git clone https://github.com/your-username/currency-converter-app.git
   cd currency-converter-app


Install dependencies

flutter pub get


Add your API key

Sign up at CurrencyFreaks
 (free plan available).

Copy your API key.

Open lib/api_call.dart and replace YOUR_API_KEY:

var uri = Uri.parse(
    'https://api.currencyfreaks.com/v2.0/rates/latest?apikey=YOUR_API_KEY');


Run the app

flutter run

🎯 How It Works

User enters an amount in USD.

App fetches the USD to INR exchange rate from the API.

Converted value is displayed on the screen.

🖼️ Screenshots
<img width="414" height="686" alt="image" src="https://github.com/user-attachments/assets/88f6d86e-97d1-44b2-b12c-41dfc35b26a5" />
<img width="415" height="685" alt="Screenshot 2025-09-05 095307" src="https://github.com/user-attachments/assets/9fd1afad-c9e7-4e1a-8e2c-1fb5699e2f5a" />

📌 Example Output
Input: 10 USD
Exchange Rate: 1 USD = 88.0INR
Output: 10 USD = 880 INR
