EESchema Schematic File Version 4
LIBS:Harmonic_Damper
EELAYER 29 0
EELAYER END
$Descr A3 16535 11693
encoding utf-8
Sheet 1 1
Title "Active Vibration Damper - STM32G431 + ICM42688 + 2x DRV8874"
Date "2026-09-18"
Rev "A0"
Comp "Prototype reference design"
Comment1 "12V input, 2-channel moving-magnet voice-coil drive"
Comment2 "DRV8874 current limit ~4.8A/channel; DRV8876 can be fitted with lower limit"
Comment3 "Verify thermal design and actuator current before production"
Comment4 "Generated for KiCad legacy import"
$EndDescr
Text Notes 800 650 0    90   ~ 12
ACTIVE VIBRATION DAMPER - REFERENCE SCHEMATIC
Text Notes 800 950 0    60   ~ 12
12V / STM32G431 / ICM-42688-P / 2 x DRV8874 (PWP)
Text Notes 700 1400 0    65   ~ 12
1. 12V INPUT & PROTECTION
$Comp
L Harmonic_Damper:CONN2 J1
U 1 1 66000001
P 1100 1800
F 0 "J1" H 1100 1680 50  0000 C CNN
F 1 "12V INPUT" H 1100 1920 50  0000 C CNN
F 2 "TerminalBlock_Phoenix:TerminalBlock_Phoenix_MKDS-1,5-2_1x02_P5.00mm_Horizontal" H 1100 1800 50  0001 C CNN
F 3 "" H 1100 1800 50  0001 C CNN
	1    1100 1800
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:FUSE F1
U 1 1 66000002
P 2000 1750
F 0 "F1" H 2000 1630 50  0000 C CNN
F 1 "10A" H 2000 1870 50  0000 C CNN
F 2 "Fuse:Fuse_1206_3216Metric" H 2000 1750 50  0001 C CNN
F 3 "" H 2000 1750 50  0001 C CNN
	1    2000 1750
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:TVS D1
U 1 1 66000003
P 2700 2050
F 0 "D1" H 2700 1930 50  0000 C CNN
F 1 "SMBJ18A" H 2700 2170 50  0000 C CNN
F 2 "Diode_SMD:D_SMB" H 2700 2050 50  0001 C CNN
F 3 "" H 2700 2050 50  0001 C CNN
	1    2700 2050
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CPOL C1
U 1 1 66000004
P 3300 2050
F 0 "C1" H 3300 1930 50  0000 C CNN
F 1 "1000uF/25V" H 3300 2170 50  0000 C CNN
F 2 "Capacitor_THT:CP_Radial_D12.5mm_P5.00mm" H 3300 2050 50  0001 C CNN
F 3 "" H 3300 2050 50  0001 C CNN
	1    3300 2050
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C2
U 1 1 66000005
P 3800 2050
F 0 "C2" H 3800 1930 50  0000 C CNN
F 1 "1uF/50V" H 3800 2170 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 3800 2050 50  0001 C CNN
F 3 "" H 3800 2050 50  0001 C CNN
	1    3800 2050
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C3
U 1 1 66000006
P 4250 2050
F 0 "C3" H 4250 1930 50  0000 C CNN
F 1 "100nF/50V" H 4250 2170 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 4250 2050 50  0001 C CNN
F 3 "" H 4250 2050 50  0001 C CNN
	1    4250 2050
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:TP TP1
U 1 1 66000007
P 4700 1800
F 0 "TP1" H 4700 1680 50  0000 C CNN
F 1 "12V_TEST" H 4700 1920 50  0000 C CNN
F 2 "TestPoint:TestPoint_Pad_D1.5mm" H 4700 1800 50  0001 C CNN
F 3 "" H 4700 1800 50  0001 C CNN
	1    4700 1800
	1    0    0    -1
$EndComp
Text Notes 5200 1400 0    65   ~ 12
2. 12V -> 3.3V BUCK
$Comp
L Harmonic_Damper:AP63203 U5
U 1 1 66000008
P 6000 1900
F 0 "U5" H 6000 1780 50  0000 C CNN
F 1 "AP63203 (fixed 3.3V)" H 6000 2020 50  0000 C CNN
F 2 "Package_TO_SOT_SMD:TSOT-23-6" H 6000 1900 50  0001 C CNN
F 3 "https://www.diodes.com/datasheet/download/AP63200-AP63201-AP63203-AP63205.pdf" H 6000 1900 50  0001 C CNN
	1    6000 1900
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C4
U 1 1 66000009
P 5200 2200
F 0 "C4" H 5200 2080 50  0000 C CNN
F 1 "10uF/25V" H 5200 2320 50  0000 C CNN
F 2 "Capacitor_SMD:C_1206_3216Metric" H 5200 2200 50  0001 C CNN
F 3 "" H 5200 2200 50  0001 C CNN
	1    5200 2200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C5
U 1 1 6600000A
P 6900 1800
F 0 "C5" H 6900 1680 50  0000 C CNN
F 1 "100nF" H 6900 1920 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 6900 1800 50  0001 C CNN
F 3 "" H 6900 1800 50  0001 C CNN
	1    6900 1800
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:L L1
U 1 1 6600000B
P 7200 2050
F 0 "L1" H 7200 1930 50  0000 C CNN
F 1 "3.9uH >=3A" H 7200 2170 50  0000 C CNN
F 2 "Inductor_SMD:L_6.3x6.3_H3" H 7200 2050 50  0001 C CNN
F 3 "" H 7200 2050 50  0001 C CNN
	1    7200 2050
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C6
U 1 1 6600000C
P 7800 2200
F 0 "C6" H 7800 2080 50  0000 C CNN
F 1 "22uF/10V" H 7800 2320 50  0000 C CNN
F 2 "Capacitor_SMD:C_1206_3216Metric" H 7800 2200 50  0001 C CNN
F 3 "" H 7800 2200 50  0001 C CNN
	1    7800 2200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C7
U 1 1 6600000D
P 8250 2200
F 0 "C7" H 8250 2080 50  0000 C CNN
F 1 "22uF/10V" H 8250 2320 50  0000 C CNN
F 2 "Capacitor_SMD:C_1206_3216Metric" H 8250 2200 50  0001 C CNN
F 3 "" H 8250 2200 50  0001 C CNN
	1    8250 2200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C8
U 1 1 6600000E
P 8700 2200
F 0 "C8" H 8700 2080 50  0000 C CNN
F 1 "100nF" H 8700 2320 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 8700 2200 50  0001 C CNN
F 3 "" H 8700 2200 50  0001 C CNN
	1    8700 2200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:TP TP2
U 1 1 6600000F
P 9150 1800
F 0 "TP2" H 9150 1680 50  0000 C CNN
F 1 "3V3_TEST" H 9150 1920 50  0000 C CNN
F 2 "TestPoint:TestPoint_Pad_D1.5mm" H 9150 1800 50  0001 C CNN
F 3 "" H 9150 1800 50  0001 C CNN
	1    9150 1800
	1    0    0    -1
$EndComp
Text Notes 6900 2850 0    65   ~ 12
3. STM32G431 CONTROL
$Comp
L Harmonic_Damper:STM32G431CBT6 U1
U 1 1 66000010
P 8000 5000
F 0 "U1" H 8000 4880 50  0000 C CNN
F 1 "STM32G431CBT6" H 8000 5120 50  0000 C CNN
F 2 "Package_QFP:LQFP-48_7x7mm_P0.5mm" H 8000 5000 50  0001 C CNN
F 3 "https://www.st.com/resource/en/datasheet/stm32g431cb.pdf" H 8000 5000 50  0001 C CNN
	1    8000 5000
	1    0    0    -1
$EndComp
NoConn ~ 9500 4415
NoConn ~ 9500 4545
NoConn ~ 9500 4675
NoConn ~ 9500 4805
NoConn ~ 9500 4935
NoConn ~ 9500 5065
NoConn ~ 9500 5195
NoConn ~ 9500 5325
NoConn ~ 9500 5455
NoConn ~ 9500 5585
NoConn ~ 9500 5715
NoConn ~ 9500 5845
NoConn ~ 9500 5975
NoConn ~ 9500 6105
NoConn ~ 9500 6235
NoConn ~ 9500 6365
NoConn ~ 9500 6495
$Comp
L Harmonic_Damper:C C9
U 1 1 66000011
P 10100 3500
F 0 "C9" H 10100 3380 50  0000 C CNN
F 1 "100nF" H 10100 3620 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 10100 3500 50  0001 C CNN
F 3 "" H 10100 3500 50  0001 C CNN
	1    10100 3500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C10
U 1 1 66000012
P 10500 3500
F 0 "C10" H 10500 3380 50  0000 C CNN
F 1 "100nF" H 10500 3620 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 10500 3500 50  0001 C CNN
F 3 "" H 10500 3500 50  0001 C CNN
	1    10500 3500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C11
U 1 1 66000013
P 10900 3500
F 0 "C11" H 10900 3380 50  0000 C CNN
F 1 "100nF" H 10900 3620 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 10900 3500 50  0001 C CNN
F 3 "" H 10900 3500 50  0001 C CNN
	1    10900 3500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C12
U 1 1 66000014
P 11300 3500
F 0 "C12" H 11300 3380 50  0000 C CNN
F 1 "4.7uF" H 11300 3620 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 11300 3500 50  0001 C CNN
F 3 "" H 11300 3500 50  0001 C CNN
	1    11300 3500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:FB FB1
U 1 1 66000015
P 10100 4000
F 0 "FB1" H 10100 3880 50  0000 C CNN
F 1 "600R@100MHz" H 10100 4120 50  0000 C CNN
F 2 "Inductor_SMD:L_0603_1608Metric" H 10100 4000 50  0001 C CNN
F 3 "" H 10100 4000 50  0001 C CNN
	1    10100 4000
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C13
U 1 1 66000016
P 10600 4200
F 0 "C13" H 10600 4080 50  0000 C CNN
F 1 "1uF" H 10600 4320 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 10600 4200 50  0001 C CNN
F 3 "" H 10600 4200 50  0001 C CNN
	1    10600 4200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C14
U 1 1 66000017
P 11100 4200
F 0 "C14" H 11100 4080 50  0000 C CNN
F 1 "100nF" H 11100 4320 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 11100 4200 50  0001 C CNN
F 3 "" H 11100 4200 50  0001 C CNN
	1    11100 4200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R1
U 1 1 66000018
P 11800 4600
F 0 "R1" H 11800 4480 50  0000 C CNN
F 1 "10k" H 11800 4720 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 11800 4600 50  0001 C CNN
F 3 "" H 11800 4600 50  0001 C CNN
	1    11800 4600
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C15
U 1 1 66000019
P 12300 4700
F 0 "C15" H 12300 4580 50  0000 C CNN
F 1 "100nF" H 12300 4820 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 12300 4700 50  0001 C CNN
F 3 "" H 12300 4700 50  0001 C CNN
	1    12300 4700
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R2
U 1 1 6600001A
P 11800 5200
F 0 "R2" H 11800 5080 50  0000 C CNN
F 1 "100k" H 11800 5320 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 11800 5200 50  0001 C CNN
F 3 "" H 11800 5200 50  0001 C CNN
	1    11800 5200
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CONN6 J4
U 1 1 6600001B
P 13200 3700
F 0 "J4" H 13200 3580 50  0000 C CNN
F 1 "SWD" H 13200 3820 50  0000 C CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x06_P2.54mm_Vertical" H 13200 3700 50  0001 C CNN
F 3 "" H 13200 3700 50  0001 C CNN
	1    13200 3700
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CONN4 J5
U 1 1 6600001C
P 13200 4700
F 0 "J5" H 13200 4580 50  0000 C CNN
F 1 "UART" H 13200 4820 50  0000 C CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x04_P2.54mm_Vertical" H 13200 4700 50  0001 C CNN
F 3 "" H 13200 4700 50  0001 C CNN
	1    13200 4700
	1    0    0    -1
$EndComp
Text Notes 11900 5650 0    65   ~ 12
4. IMU
$Comp
L Harmonic_Damper:FB FB2
U 1 1 6600001D
P 12100 6100
F 0 "FB2" H 12100 5980 50  0000 C CNN
F 1 "600R@100MHz" H 12100 6220 50  0000 C CNN
F 2 "Inductor_SMD:L_0603_1608Metric" H 12100 6100 50  0001 C CNN
F 3 "" H 12100 6100 50  0001 C CNN
	1    12100 6100
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:ICM42688P U2
U 1 1 6600001E
P 13600 7000
F 0 "U2" H 13600 6880 50  0000 C CNN
F 1 "ICM-42688-P" H 13600 7120 50  0000 C CNN
F 2 "Harmonic_Damper:ICM42688P_LGA14" H 13600 7000 50  0001 C CNN
F 3 "https://invensense.tdk.com/products/motion-tracking/6-axis/icm-42688-p/" H 13600 7000 50  0001 C CNN
	1    13600 7000
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R3
U 1 1 6600001F
P 11900 6500
F 0 "R3" H 11900 6380 50  0000 C CNN
F 1 "22R" H 11900 6620 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 11900 6500 50  0001 C CNN
F 3 "" H 11900 6500 50  0001 C CNN
	1    11900 6500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R4
U 1 1 66000020
P 12300 6500
F 0 "R4" H 12300 6380 50  0000 C CNN
F 1 "22R" H 12300 6620 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 12300 6500 50  0001 C CNN
F 3 "" H 12300 6500 50  0001 C CNN
	1    12300 6500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R5
U 1 1 66000021
P 12700 6500
F 0 "R5" H 12700 6380 50  0000 C CNN
F 1 "22R" H 12700 6620 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 12700 6500 50  0001 C CNN
F 3 "" H 12700 6500 50  0001 C CNN
	1    12700 6500
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C16
U 1 1 66000022
P 12000 7350
F 0 "C16" H 12000 7230 50  0000 C CNN
F 1 "2.2uF" H 12000 7470 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 12000 7350 50  0001 C CNN
F 3 "" H 12000 7350 50  0001 C CNN
	1    12000 7350
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C17
U 1 1 66000023
P 12400 7350
F 0 "C17" H 12400 7230 50  0000 C CNN
F 1 "100nF" H 12400 7470 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 12400 7350 50  0001 C CNN
F 3 "" H 12400 7350 50  0001 C CNN
	1    12400 7350
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C18
U 1 1 66000024
P 12800 7350
F 0 "C18" H 12800 7230 50  0000 C CNN
F 1 "10nF" H 12800 7470 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 12800 7350 50  0001 C CNN
F 3 "" H 12800 7350 50  0001 C CNN
	1    12800 7350
	1    0    0    -1
$EndComp
Text Notes 700 5650 0    65   ~ 12
5. ACTUATOR DRIVER 1 - DRV8874 PWP
$Comp
L Harmonic_Damper:DRV8874_PWP U3
U 1 1 66000025
P 2700 7000
F 0 "U3" H 2700 6880 50  0000 C CNN
F 1 "DRV8874PWP (DRV8876 pin-compatible)" H 2700 7120 50  0000 C CNN
F 2 "Package_SO:HTSSOP-16-1EP_4.4x5mm_P0.65mm_EP3.4x5mm_Mask2.78x3.37mm_ThermalVias" H 2700 7000 50  0001 C CNN
F 3 "https://www.ti.com/lit/ds/symlink/drv8876.pdf" H 2700 7000 50  0001 C CNN
	1    2700 7000
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CONN2 J2
U 1 1 66000026
P 5100 6750
F 0 "J2" H 5100 6630 50  0000 C CNN
F 1 "ACTUATOR 1" H 5100 6870 50  0000 C CNN
F 2 "TerminalBlock_Phoenix:TerminalBlock_Phoenix_MKDS-1,5-2_1x02_P5.00mm_Horizontal" H 5100 6750 50  0001 C CNN
F 3 "" H 5100 6750 50  0001 C CNN
	1    5100 6750
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CPOL C30
U 1 1 66000027
P 5700 6150
F 0 "C30" H 5700 6030 50  0000 C CNN
F 1 "100uF/25V" H 5700 6270 50  0000 C CNN
F 2 "Capacitor_THT:CP_Radial_D8.0mm_P3.50mm" H 5700 6150 50  0001 C CNN
F 3 "" H 5700 6150 50  0001 C CNN
	1    5700 6150
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C31
U 1 1 66000028
P 6100 6150
F 0 "C31" H 6100 6030 50  0000 C CNN
F 1 "1uF/25V" H 6100 6270 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 6100 6150 50  0001 C CNN
F 3 "" H 6100 6150 50  0001 C CNN
	1    6100 6150
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C32
U 1 1 66000029
P 6500 6150
F 0 "C32" H 6500 6030 50  0000 C CNN
F 1 "100nF/50V" H 6500 6270 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 6500 6150 50  0001 C CNN
F 3 "" H 6500 6150 50  0001 C CNN
	1    6500 6150
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C33
U 1 1 6600002A
P 5700 6750
F 0 "C33" H 5700 6630 50  0000 C CNN
F 1 "100nF/16V" H 5700 6870 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 5700 6750 50  0001 C CNN
F 3 "" H 5700 6750 50  0001 C CNN
	1    5700 6750
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C34
U 1 1 6600002B
P 6100 6750
F 0 "C34" H 6100 6630 50  0000 C CNN
F 1 "22nF/50V" H 6100 6870 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 6100 6750 50  0001 C CNN
F 3 "" H 6100 6750 50  0001 C CNN
	1    6100 6750
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R10
U 1 1 6600002C
P 700 6700
F 0 "R10" H 700 6580 50  0000 C CNN
F 1 "1k 1%" H 700 6820 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 700 6700 50  0001 C CNN
F 3 "" H 700 6700 50  0001 C CNN
	1    700 6700
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R11
U 1 1 6600002D
P 1100 6700
F 0 "R11" H 1100 6580 50  0000 C CNN
F 1 "10k 1%" H 1100 6820 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 1100 6700 50  0001 C CNN
F 3 "" H 1100 6700 50  0001 C CNN
	1    1100 6700
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C35
U 1 1 6600002E
P 1500 6700
F 0 "C35" H 1500 6580 50  0000 C CNN
F 1 "100nF" H 1500 6820 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 1500 6700 50  0001 C CNN
F 3 "" H 1500 6700 50  0001 C CNN
	1    1500 6700
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R12
U 1 1 6600002F
P 700 7300
F 0 "R12" H 700 7180 50  0000 C CNN
F 1 "1.37k 1%" H 700 7420 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 700 7300 50  0001 C CNN
F 3 "" H 700 7300 50  0001 C CNN
	1    700 7300
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C36
U 1 1 66000030
P 1100 7300
F 0 "C36" H 1100 7180 50  0000 C CNN
F 1 "10nF" H 1100 7420 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 1100 7300 50  0001 C CNN
F 3 "" H 1100 7300 50  0001 C CNN
	1    1100 7300
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R13
U 1 1 66000031
P 1500 7300
F 0 "R13" H 1500 7180 50  0000 C CNN
F 1 "0R" H 1500 7420 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 1500 7300 50  0001 C CNN
F 3 "" H 1500 7300 50  0001 C CNN
	1    1500 7300
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R14
U 1 1 66000032
P 700 7850
F 0 "R14" H 700 7730 50  0000 C CNN
F 1 "20k" H 700 7970 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 700 7850 50  0001 C CNN
F 3 "" H 700 7850 50  0001 C CNN
	1    700 7850
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R15
U 1 1 66000033
P 1100 7850
F 0 "R15" H 1100 7730 50  0000 C CNN
F 1 "10k" H 1100 7970 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 1100 7850 50  0001 C CNN
F 3 "" H 1100 7850 50  0001 C CNN
	1    1100 7850
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:TP TP3
U 1 1 66000034
P 6900 7300
F 0 "TP3" H 6900 7180 50  0000 C CNN
F 1 "CUR1" H 6900 7420 50  0000 C CNN
F 2 "TestPoint:TestPoint_Pad_D1.5mm" H 6900 7300 50  0001 C CNN
F 3 "" H 6900 7300 50  0001 C CNN
	1    6900 7300
	1    0    0    -1
$EndComp
Text Notes 700 8350 0    65   ~ 12
6. ACTUATOR DRIVER 2 - DRV8874 PWP
$Comp
L Harmonic_Damper:DRV8874_PWP U4
U 1 1 66000035
P 2700 9700
F 0 "U4" H 2700 9580 50  0000 C CNN
F 1 "DRV8874PWP (DRV8876 pin-compatible)" H 2700 9820 50  0000 C CNN
F 2 "Package_SO:HTSSOP-16-1EP_4.4x5mm_P0.65mm_EP3.4x5mm_Mask2.78x3.37mm_ThermalVias" H 2700 9700 50  0001 C CNN
F 3 "https://www.ti.com/lit/ds/symlink/drv8876.pdf" H 2700 9700 50  0001 C CNN
	1    2700 9700
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CONN2 J3
U 1 1 66000036
P 5100 9450
F 0 "J3" H 5100 9330 50  0000 C CNN
F 1 "ACTUATOR 2" H 5100 9570 50  0000 C CNN
F 2 "TerminalBlock_Phoenix:TerminalBlock_Phoenix_MKDS-1,5-2_1x02_P5.00mm_Horizontal" H 5100 9450 50  0001 C CNN
F 3 "" H 5100 9450 50  0001 C CNN
	1    5100 9450
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:CPOL C40
U 1 1 66000037
P 5700 8850
F 0 "C40" H 5700 8730 50  0000 C CNN
F 1 "100uF/25V" H 5700 8970 50  0000 C CNN
F 2 "Capacitor_THT:CP_Radial_D8.0mm_P3.50mm" H 5700 8850 50  0001 C CNN
F 3 "" H 5700 8850 50  0001 C CNN
	1    5700 8850
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C41
U 1 1 66000038
P 6100 8850
F 0 "C41" H 6100 8730 50  0000 C CNN
F 1 "1uF/25V" H 6100 8970 50  0000 C CNN
F 2 "Capacitor_SMD:C_0805_2012Metric" H 6100 8850 50  0001 C CNN
F 3 "" H 6100 8850 50  0001 C CNN
	1    6100 8850
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C42
U 1 1 66000039
P 6500 8850
F 0 "C42" H 6500 8730 50  0000 C CNN
F 1 "100nF/50V" H 6500 8970 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 6500 8850 50  0001 C CNN
F 3 "" H 6500 8850 50  0001 C CNN
	1    6500 8850
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C43
U 1 1 6600003A
P 5700 9450
F 0 "C43" H 5700 9330 50  0000 C CNN
F 1 "100nF/16V" H 5700 9570 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 5700 9450 50  0001 C CNN
F 3 "" H 5700 9450 50  0001 C CNN
	1    5700 9450
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C44
U 1 1 6600003B
P 6100 9450
F 0 "C44" H 6100 9330 50  0000 C CNN
F 1 "22nF/50V" H 6100 9570 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 6100 9450 50  0001 C CNN
F 3 "" H 6100 9450 50  0001 C CNN
	1    6100 9450
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R16
U 1 1 6600003C
P 700 9400
F 0 "R16" H 700 9280 50  0000 C CNN
F 1 "1k 1%" H 700 9520 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 700 9400 50  0001 C CNN
F 3 "" H 700 9400 50  0001 C CNN
	1    700 9400
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R17
U 1 1 6600003D
P 1100 9400
F 0 "R17" H 1100 9280 50  0000 C CNN
F 1 "10k 1%" H 1100 9520 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 1100 9400 50  0001 C CNN
F 3 "" H 1100 9400 50  0001 C CNN
	1    1100 9400
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C45
U 1 1 6600003E
P 1500 9400
F 0 "C45" H 1500 9280 50  0000 C CNN
F 1 "100nF" H 1500 9520 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 1500 9400 50  0001 C CNN
F 3 "" H 1500 9400 50  0001 C CNN
	1    1500 9400
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R18
U 1 1 6600003F
P 700 10000
F 0 "R18" H 700 9880 50  0000 C CNN
F 1 "1.37k 1%" H 700 10120 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 700 10000 50  0001 C CNN
F 3 "" H 700 10000 50  0001 C CNN
	1    700 10000
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:C C46
U 1 1 66000040
P 1100 10000
F 0 "C46" H 1100 9880 50  0000 C CNN
F 1 "10nF" H 1100 10120 50  0000 C CNN
F 2 "Capacitor_SMD:C_0603_1608Metric" H 1100 10000 50  0001 C CNN
F 3 "" H 1100 10000 50  0001 C CNN
	1    1100 10000
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R19
U 1 1 66000041
P 1500 10000
F 0 "R19" H 1500 9880 50  0000 C CNN
F 1 "0R" H 1500 10120 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 1500 10000 50  0001 C CNN
F 3 "" H 1500 10000 50  0001 C CNN
	1    1500 10000
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R20
U 1 1 66000042
P 700 10550
F 0 "R20" H 700 10430 50  0000 C CNN
F 1 "20k" H 700 10670 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 700 10550 50  0001 C CNN
F 3 "" H 700 10550 50  0001 C CNN
	1    700 10550
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:R R21
U 1 1 66000043
P 1100 10550
F 0 "R21" H 1100 10430 50  0000 C CNN
F 1 "10k" H 1100 10670 50  0000 C CNN
F 2 "Resistor_SMD:R_0603_1608Metric" H 1100 10550 50  0001 C CNN
F 3 "" H 1100 10550 50  0001 C CNN
	1    1100 10550
	1    0    0    -1
$EndComp
$Comp
L Harmonic_Damper:TP TP4
U 1 1 66000044
P 6900 10000
F 0 "TP4" H 6900 9880 50  0000 C CNN
F 1 "CUR2" H 6900 10120 50  0000 C CNN
F 2 "TestPoint:TestPoint_Pad_D1.5mm" H 6900 10000 50  0001 C CNN
F 3 "" H 6900 10000 50  0001 C CNN
	1    6900 10000
	1    0    0    -1
$EndComp
Text Notes 8400 8900 0    50   ~ 12
CURRENT LIMIT (each channel): VREF ~ 3.0V, RIPROPI=1.37k, AIPROPI=450uA/A => ITRIP ~ 4.8A
Text Notes 8400 9200 0    50   ~ 12
For DRV8876, reduce trip current to <=3A. For >~4A continuous, thermal design is critical.
Text Notes 8400 9500 0    50   ~ 12
PCB: 4 layers; L2 solid GND; keep IMU away from SW/OUT1/OUT2; use copper pours and thermal vias under DRV8874.
Text Notes 8400 9800 0    50   ~ 12
No reverse-polarity MOSFET is included in this A0 reference. Add one if field wiring can be reversed.
Text Notes 8400 10100 0    50   ~ 12
Run control PWM around 20kHz; IMU/control loop 2-4kHz as a starting point.
Text Label 3300 1800 0    40   ~ 0
+12V_SYS
Text Label 3300 2300 0    40   ~ 0
GND
Text Label 10500 3250 0    40   ~ 0
+3V3
Text Label 10500 3750 0    40   ~ 0
GND
Text Label 10900 3250 0    40   ~ 0
+3V3
Text Label 10900 3750 0    40   ~ 0
GND
Text Label 11300 3250 0    40   ~ 0
+3V3
Text Label 11300 3750 0    40   ~ 0
GND
Text Label 10600 3950 0    40   ~ 0
+3V3_A
Text Label 10600 4450 0    40   ~ 0
GND
Text Label 11100 3950 0    40   ~ 0
+3V3_A
Text Label 11100 4450 0    40   ~ 0
GND
Text Label 12300 4450 0    40   ~ 0
NRST
Text Label 12300 4950 0    40   ~ 0
GND
Text Label 12000 7100 0    40   ~ 0
+3V3_IMU
Text Label 12000 7600 0    40   ~ 0
GND
Text Label 12400 7100 0    40   ~ 0
+3V3_IMU
Text Label 12400 7600 0    40   ~ 0
GND
Text Label 12800 7100 0    40   ~ 0
+3V3_IMU
Text Label 12800 7600 0    40   ~ 0
GND
Text Label 3800 1800 0    40   ~ 0
+12V_SYS
Text Label 3800 2300 0    40   ~ 0
GND
Text Label 4250 1800 0    40   ~ 0
+12V_SYS
Text Label 4250 2300 0    40   ~ 0
GND
Text Label 5700 5900 0    40   ~ 0
+12V_SYS
Text Label 5700 6400 0    40   ~ 0
GND
Text Label 6100 5900 0    40   ~ 0
+12V_SYS
Text Label 6100 6400 0    40   ~ 0
GND
Text Label 6500 5900 0    40   ~ 0
+12V_SYS
Text Label 6500 6400 0    40   ~ 0
GND
Text Label 5700 6500 0    40   ~ 0
VCP1
Text Label 5700 7000 0    40   ~ 0
+12V_SYS
Text Label 6100 6500 0    40   ~ 0
CPH1
Text Label 6100 7000 0    40   ~ 0
CPL1
Text Label 1500 6450 0    40   ~ 0
VREF1
Text Label 1500 6950 0    40   ~ 0
GND
Text Label 1100 7050 0    40   ~ 0
IPROPI1
Text Label 1100 7550 0    40   ~ 0
GND
Text Label 5200 1950 0    40   ~ 0
+12V_SYS
Text Label 5200 2450 0    40   ~ 0
GND
Text Label 5700 8600 0    40   ~ 0
+12V_SYS
Text Label 5700 9100 0    40   ~ 0
GND
Text Label 6100 8600 0    40   ~ 0
+12V_SYS
Text Label 6100 9100 0    40   ~ 0
GND
Text Label 6500 8600 0    40   ~ 0
+12V_SYS
Text Label 6500 9100 0    40   ~ 0
GND
Text Label 5700 9200 0    40   ~ 0
VCP2
Text Label 5700 9700 0    40   ~ 0
+12V_SYS
Text Label 6100 9200 0    40   ~ 0
CPH2
Text Label 6100 9700 0    40   ~ 0
CPL2
Text Label 1500 9150 0    40   ~ 0
VREF2
Text Label 1500 9650 0    40   ~ 0
GND
Text Label 1100 9750 0    40   ~ 0
IPROPI2
Text Label 1100 10250 0    40   ~ 0
GND
Text Label 6900 1550 0    40   ~ 0
BUCK_BST
Text Label 6900 2050 0    40   ~ 0
BUCK_SW
Text Label 7800 1950 0    40   ~ 0
+3V3
Text Label 7800 2450 0    40   ~ 0
GND
Text Label 8250 1950 0    40   ~ 0
+3V3
Text Label 8250 2450 0    40   ~ 0
GND
Text Label 8700 1950 0    40   ~ 0
+3V3
Text Label 8700 2450 0    40   ~ 0
GND
Text Label 10100 3250 0    40   ~ 0
+3V3
Text Label 10100 3750 0    40   ~ 0
GND
Text Label 2700 1800 0    40   ~ 0
+12V_SYS
Text Label 2700 2300 0    40   ~ 0
GND
Text Label 1700 1750 0    40   ~ 0
+12V_IN
Text Label 2300 1750 0    40   ~ 0
+12V_SYS
Text Label 9800 4000 0    40   ~ 0
+3V3
Text Label 10400 4000 0    40   ~ 0
+3V3_A
Text Label 11800 6100 0    40   ~ 0
+3V3
Text Label 12400 6100 0    40   ~ 0
+3V3_IMU
Text Label 700 1750 0    40   ~ 0
+12V_IN
Text Label 700 1850 0    40   ~ 0
GND
Text Label 4700 6700 0    40   ~ 0
ACT1_OUT1
Text Label 4700 6800 0    40   ~ 0
ACT1_OUT2
Text Label 4700 9400 0    40   ~ 0
ACT2_OUT1
Text Label 4700 9500 0    40   ~ 0
ACT2_OUT2
Text Label 12800 3450 0    40   ~ 0
+3V3
Text Label 12800 3550 0    40   ~ 0
SWDIO
Text Label 12800 3650 0    40   ~ 0
SWCLK
Text Label 12800 3750 0    40   ~ 0
NRST
Text Label 12800 3850 0    40   ~ 0
GND
Text Label 12800 3950 0    40   ~ 0
GND
Text Label 12800 4550 0    40   ~ 0
+3V3
Text Label 12800 4650 0    40   ~ 0
GND
Text Label 12800 4750 0    40   ~ 0
UART_TX
Text Label 12800 4850 0    40   ~ 0
UART_RX
Text Label 6900 2050 0    40   ~ 0
BUCK_SW
Text Label 7500 2050 0    40   ~ 0
+3V3
Text Label 11800 4350 0    40   ~ 0
+3V3
Text Label 11800 4850 0    40   ~ 0
NRST
Text Label 700 6450 0    40   ~ 0
+3V3
Text Label 700 6950 0    40   ~ 0
VREF1
Text Label 1100 6450 0    40   ~ 0
VREF1
Text Label 1100 6950 0    40   ~ 0
GND
Text Label 700 7050 0    40   ~ 0
IPROPI1
Text Label 700 7550 0    40   ~ 0
GND
Text Label 1500 7050 0    40   ~ 0
IPROPI1
Text Label 1500 7550 0    40   ~ 0
CUR1_ADC
Text Label 700 7600 0    40   ~ 0
IMODE1
Text Label 700 8100 0    40   ~ 0
GND
Text Label 1100 7600 0    40   ~ 0
+3V3
Text Label 1100 8100 0    40   ~ 0
ACT1_FAULT
Text Label 700 9150 0    40   ~ 0
+3V3
Text Label 700 9650 0    40   ~ 0
VREF2
Text Label 1100 9150 0    40   ~ 0
VREF2
Text Label 1100 9650 0    40   ~ 0
GND
Text Label 700 9750 0    40   ~ 0
IPROPI2
Text Label 700 10250 0    40   ~ 0
GND
Text Label 1500 9750 0    40   ~ 0
IPROPI2
Text Label 1500 10250 0    40   ~ 0
CUR2_ADC
Text Label 11800 4950 0    40   ~ 0
BOOT0
Text Label 11800 5450 0    40   ~ 0
GND
Text Label 700 10300 0    40   ~ 0
IMODE2
Text Label 700 10800 0    40   ~ 0
GND
Text Label 1100 10300 0    40   ~ 0
+3V3
Text Label 1100 10800 0    40   ~ 0
ACT2_FAULT
Text Label 11900 6250 0    40   ~ 0
SPI_SCK_MCU
Text Label 11900 6750 0    40   ~ 0
IMU_SCK
Text Label 12300 6250 0    40   ~ 0
SPI_MOSI_MCU
Text Label 12300 6750 0    40   ~ 0
IMU_MOSI
Text Label 12700 6250 0    40   ~ 0
IMU_CS_MCU
Text Label 12700 6750 0    40   ~ 0
IMU_CS
Text Label 4700 2000 0    40   ~ 0
+12V_SYS
Text Label 9150 2000 0    40   ~ 0
+3V3
Text Label 6900 7500 0    40   ~ 0
CUR1_ADC
Text Label 6900 10200 0    40   ~ 0
CUR2_ADC
Text Label 6500 3505 0    40   ~ 0
+3V3
Text Label 6500 4025 0    40   ~ 0
UART_TX
Text Label 6500 4155 0    40   ~ 0
UART_RX
Text Label 6500 4285 0    40   ~ 0
SPI_SCK_MCU
Text Label 6500 4415 0    40   ~ 0
IMU_MISO
Text Label 6500 4545 0    40   ~ 0
SPI_MOSI_MCU
Text Label 6500 4675 0    40   ~ 0
ACT1_DIR
Text Label 6500 4805 0    40   ~ 0
ACT2_DIR
Text Label 6500 6365 0    40   ~ 0
GND
Text Label 6500 6495 0    40   ~ 0
+3V3_A
Text Label 9500 3505 0    40   ~ 0
+3V3_A
Text Label 6500 4935 0    40   ~ 0
ACT1_SLEEP
Text Label 9500 3765 0    40   ~ 0
GND
Text Label 9500 3635 0    40   ~ 0
+3V3
Text Label 6500 5065 0    40   ~ 0
ACT2_SLEEP
Text Label 6500 5195 0    40   ~ 0
ACT1_FAULT
Text Label 6500 5325 0    40   ~ 0
ACT2_FAULT
Text Label 6500 5455 0    40   ~ 0
ACT1_PWM
Text Label 6500 5585 0    40   ~ 0
ACT2_PWM
Text Label 9500 3895 0    40   ~ 0
GND
Text Label 9500 4025 0    40   ~ 0
+3V3
Text Label 6500 5715 0    40   ~ 0
SWDIO
Text Label 6500 5845 0    40   ~ 0
SWCLK
Text Label 6500 5975 0    40   ~ 0
IMU_INT1
Text Label 6500 6105 0    40   ~ 0
IMU_CS_MCU
Text Label 6500 6235 0    40   ~ 0
BOOT0
Text Label 9500 4155 0    40   ~ 0
GND
Text Label 9500 4285 0    40   ~ 0
+3V3
Text Label 6500 3635 0    40   ~ 0
NRST
Text Label 6500 3765 0    40   ~ 0
CUR1_ADC
Text Label 6500 3895 0    40   ~ 0
CUR2_ADC
Text Label 12800 6400 0    40   ~ 0
IMU_MISO
Text Label 14400 7200 0    40   ~ 0
GND
Text Label 14400 7000 0    40   ~ 0
GND
Text Label 14400 6800 0    40   ~ 0
IMU_CS
Text Label 14400 6600 0    40   ~ 0
IMU_SCK
Text Label 14400 6400 0    40   ~ 0
IMU_MOSI
Text Label 12800 6600 0    40   ~ 0
GND
Text Label 12800 6800 0    40   ~ 0
GND
Text Label 12800 7000 0    40   ~ 0
IMU_INT1
Text Label 12800 7200 0    40   ~ 0
+3V3_IMU
Text Label 12800 7400 0    40   ~ 0
GND
Text Label 12800 7600 0    40   ~ 0
GND
Text Label 14400 7600 0    40   ~ 0
+3V3_IMU
Text Label 14400 7400 0    40   ~ 0
GND
Text Label 1900 6300 0    40   ~ 0
ACT1_PWM
Text Label 3500 6700 0    40   ~ 0
ACT1_OUT2
Text Label 3500 6900 0    40   ~ 0
+12V_SYS
Text Label 3500 7100 0    40   ~ 0
VCP1
Text Label 3500 7300 0    40   ~ 0
CPH1
Text Label 3500 7500 0    40   ~ 0
CPL1
Text Label 3500 7700 0    40   ~ 0
GND
Text Label 1900 7700 0    40   ~ 0
GND
Text Label 2700 8200 0    40   ~ 0
GND
Text Label 1900 6500 0    40   ~ 0
ACT1_DIR
Text Label 1900 6700 0    40   ~ 0
ACT1_SLEEP
Text Label 1900 6900 0    40   ~ 0
ACT1_FAULT
Text Label 1900 7100 0    40   ~ 0
VREF1
Text Label 1900 7300 0    40   ~ 0
IPROPI1
Text Label 1900 7500 0    40   ~ 0
IMODE1
Text Label 3500 6300 0    40   ~ 0
ACT1_OUT1
Text Label 3500 6500 0    40   ~ 0
GND
Text Label 1900 9000 0    40   ~ 0
ACT2_PWM
Text Label 3500 9400 0    40   ~ 0
ACT2_OUT2
Text Label 3500 9600 0    40   ~ 0
+12V_SYS
Text Label 3500 9800 0    40   ~ 0
VCP2
Text Label 3500 10000 0    40   ~ 0
CPH2
Text Label 3500 10200 0    40   ~ 0
CPL2
Text Label 3500 10400 0    40   ~ 0
GND
Text Label 1900 10400 0    40   ~ 0
GND
Text Label 2700 10900 0    40   ~ 0
GND
Text Label 1900 9200 0    40   ~ 0
ACT2_DIR
Text Label 1900 9400 0    40   ~ 0
ACT2_SLEEP
Text Label 1900 9600 0    40   ~ 0
ACT2_FAULT
Text Label 1900 9800 0    40   ~ 0
VREF2
Text Label 1900 10000 0    40   ~ 0
IPROPI2
Text Label 1900 10200 0    40   ~ 0
IMODE2
Text Label 3500 9000 0    40   ~ 0
ACT2_OUT1
Text Label 3500 9200 0    40   ~ 0
GND
Text Label 5400 1600 0    40   ~ 0
+3V3
Text Label 5400 1800 0    40   ~ 0
+12V_SYS
Text Label 5400 2000 0    40   ~ 0
+12V_SYS
Text Label 6000 2550 0    40   ~ 0
GND
Text Label 6600 2000 0    40   ~ 0
BUCK_SW
Text Label 6600 1700 0    40   ~ 0
BUCK_BST
$EndSCHEMATC
