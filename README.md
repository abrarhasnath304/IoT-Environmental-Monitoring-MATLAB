# IoT Environmental Monitoring with MATLAB Signal Analysis

An IoT-based temperature and humidity monitoring system integrating ESP32, DHT22, ThingSpeak cloud telemetry and MATLAB digital signal processing.

## Project Overview

This project demonstrates an end-to-end environmental monitoring system involving sensor data acquisition, wireless communication, cloud storage, non-volatile memory and digital signal processing.

The system acquires temperature and humidity readings, displays them locally on an LCD and transmits telemetry to ThingSpeak. MATLAB is used for data retrieval, visualization, noise filtering, statistical analysis and environmental trend analysis.

## Objectives

- Acquire temperature and humidity data.
- Implement wireless telemetry using Wi-Fi and HTTP.
- Store configurable alert thresholds in non-volatile memory.
- Visualize environmental parameters using MATLAB.
- Implement moving average signal filtering.
- Demonstrate FFT-based frequency-domain analysis.
- Simulate and analyze 24-hour environmental trends.

## Technologies Used

| Technology | Application |
|---|---|
| ESP32 | Microcontroller and data acquisition |
| DHT22 | Temperature and humidity sensing |
| I2C LCD | Local data visualization |
| EEPROM | Non-volatile threshold storage |
| ThingSpeak | Cloud telemetry and storage |
| MATLAB | Digital signal processing |
| Embedded C/C++ | Firmware development |
| Wokwi | Hardware simulation |
| HTTP | Cloud communication |
| CSV | Dataset storage and export |

## System Architecture

DHT22 Sensor → ESP32 → Wi-Fi/HTTP → ThingSpeak → MATLAB → Signal Processing and Analysis

The ESP32 also interfaces with an I2C LCD and emulated EEPROM storage.

## Hardware Configuration

| Component | ESP32 Pin |
|---|---|
| DHT22 Data | GPIO 4 |
| LCD SDA | GPIO 21 |
| LCD SCL | GPIO 22 |
| DHT22 VCC | 3.3V |
| LCD VCC | 5V |
| Ground | GND |
<img width="1261" height="660" alt=" Wokwi Circuit Simulation png" src="https://github.com/user-attachments/assets/bcb2f58a-317e-406a-94f2-54fd1976d784" />
<img width="1581" height="767" alt="ThingSpeak_Dashboard" src="https://github.com/user-attachments/assets/b35c45d3-ddd9-44fc-ada9-34c72c418d72" />



## Key Features

- Periodic temperature and humidity acquisition
- Real-time LCD visualization
- Cloud telemetry uploads
- Configurable environmental alert thresholds
- EEPROM-based threshold storage
- Moving average noise filtering
- Statistical signal analysis
- FFT frequency-domain demonstration
- Synthetic 24-hour environmental trend analysis
- CSV dataset export

## Communication Protocols

| Protocol | Purpose |
|---|---|
| I2C | LCD communication |
| UART | Serial monitoring and configuration |
| Wi-Fi | Wireless network connectivity |
| HTTP | Cloud data transmission |
| DHT single-wire protocol | Sensor communication |

## MATLAB Signal Processing

### Moving Average Filter

A moving average filter smooths measurement fluctuations by averaging neighboring samples.

### Statistical Analysis

The following statistical parameters are calculated:

- Mean
- Maximum
- Minimum
- Standard deviation

### Fast Fourier Transform

FFT is demonstrated using a synthetic signal containing 50 Hz and 120 Hz frequency components.

Simulation parameters:

- Sampling frequency: 1000 Hz
- Number of samples: 1000
- Frequency bin spacing: 1 Hz
- Nyquist frequency: 500 Hz
  
<img width="1151" height="529" alt="FFT_Analysis" src="https://github.com/user-attachments/assets/1a077257-f962-4d83-9db5-d561d1e1735e" />


### 24-Hour Environmental Analysis

A synthetic environmental dataset is generated to demonstrate long-term trend analysis.

| Parameter | Value |
|---|---|
| Duration | 24 hours |
| Sampling interval | 5 minutes |
| Total samples | 288 |
| Moving average window | 12 samples |
| Temperature threshold | 35°C |
| Humidity threshold | 75% |

![Uploading Screenshot_17-12-2026_225747_matlab.mathworks.com.jpeg…]()


## Getting Started

1. Open the firmware files in Wokwi.
2. Install the required Arduino libraries.
3. Create a ThingSpeak channel.
4. Configure your own channel ID and API credentials.
5. Start the ESP32 simulation.
6. Open the MATLAB scripts.
7. Execute the cloud retrieval, filtering, FFT and trend analysis scripts.

## Applications

- Environmental monitoring
- Industrial IoT
- Remote telemetry systems
- Smart agriculture
- Sensor data acquisition
- Digital signal processing
- Engineering data analysis

## Relevance to Radar Engineering

This project demonstrates foundational engineering concepts applicable to radar systems, including:

- Signal sampling and acquisition
- Noise suppression
- Frequency-domain analysis
- FFT processing
- Telemetry and communication
- Numerical simulation
- Threshold-based detection

## Simulation and Limitations

The current implementation uses an ESP32 and virtual DHT22 sensor in Wokwi. The FFT demonstration and 24-hour environmental dataset use synthetic signals rather than physical sensor measurements.

Physical hardware validation and long-duration environmental data collection are potential future extensions.

## Future Improvements

- Physical hardware implementation
- Real-time anomaly detection
- Advanced FIR and IIR filtering
- Adaptive threshold detection
- Machine learning-based environmental prediction
- Improved telemetry security

## Author

**Abrar Hasnath**

Electronics and Communication Engineering

Interests: Radar Engineering, RF Systems, Digital Signal Processing and MATLAB.

## License

MIT License.
