#include <WiFi.h>
#include <Wire.h>
#include <DHT.h>
#include <LiquidCrystal_I2C.h>
#include <ThingSpeak.h>
#include <EEPROM.h>

#define DHTPIN 4
#define DHTTYPE DHT22

DHT dht(DHTPIN, DHTTYPE);
LiquidCrystal_I2C lcd(0x27, 16, 2);

WiFiClient client;

// Wokwi virtual WiFi
const char* ssid = "Wokwi-GUEST";
const char* password = "";

// ThingSpeak credentials
unsigned long channelID = 3623498;
const char* apiKey = "A58KRY5ADSEUHYO2";

unsigned long lastUpload = 0;
float tempLimit = 35.0;
float humLimit = 75.0;

void setup() {
  Serial.begin(115200);

  Wire.begin(21, 22);
  dht.begin();

  lcd.init();
  lcd.backlight();

  lcd.print("Connecting WiFi");

  WiFi.begin(ssid, password);

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println("\nWiFi Connected");

  ThingSpeak.begin(client);

  lcd.clear();
  lcd.print("WiFi Connected");
  delay(2000);
  EEPROM.begin(32);

EEPROM.get(0, tempLimit);
EEPROM.get(4, humLimit);

if (isnan(tempLimit) || 
    tempLimit <= 0 || tempLimit > 80) {
  tempLimit = 35.0;
  EEPROM.put(0, tempLimit);
}

if (isnan(humLimit) ||
    humLimit <= 0 || humLimit > 100) {
  humLimit = 75.0;
  EEPROM.put(4, humLimit);
}

EEPROM.commit();
}

void loop() {
  if (Serial.available()) {

  String cmd = Serial.readStringUntil('\n');
  cmd.trim();

  if (cmd.startsWith("T=")) {
    float value = cmd.substring(2).toFloat();

    if (value > 0 && value <= 80) {
      tempLimit = value;
      EEPROM.put(0, tempLimit);
      EEPROM.commit();
      Serial.println("Temperature limit saved");
    }
  }

  if (cmd.startsWith("H=")) {
    float value = cmd.substring(2).toFloat();

    if (value > 0 && value <= 100) {
      humLimit = value;
      EEPROM.put(4, humLimit);
      EEPROM.commit();
      Serial.println("Humidity limit saved");
    }
  }
}

  float t = dht.readTemperature();
  float h = dht.readHumidity();

  if (isnan(t) || isnan(h)) {
    Serial.println("Sensor Error");
    delay(2000);
    return;
  }

  // Threshold detection
int alert = (t > tempLimit || h > humLimit);
  // LCD display
  lcd.clear();

  lcd.setCursor(0, 0);
  lcd.print("Temp: ");
  lcd.print(t, 1);
  lcd.print(" C");

  lcd.setCursor(0, 1);
  lcd.print("Hum: ");
  lcd.print(h, 1);
  lcd.print("%");

  // Serial output
  Serial.print("Temperature: ");
  Serial.println(t);

  Serial.print("Humidity: ");
  Serial.println(h);

  // Upload every 20 seconds
  if (millis() - lastUpload >= 20000) {

    lastUpload = millis();

    if (WiFi.status() == WL_CONNECTED) {

      ThingSpeak.setField(1, t);
      ThingSpeak.setField(2, h);
      ThingSpeak.setField(3, alert);

      int status = ThingSpeak.writeFields(
        channelID, apiKey
      );

      if (status == 200) {
        Serial.println("Upload Successful");
      } else {
        Serial.print("Upload Error: ");
        Serial.println(status);
      }

    } else {
      WiFi.reconnect();
    }
  }

  delay(2000);
}
