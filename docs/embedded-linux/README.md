# Embedded Linux at FL300

## Raspberry Pi Zero 2 W 

### Enable UART & Fast UART

Enable UART and make the UART clock fast enough for 921600 baud

```
# /boot/firmware/config.txt
[all]
enable_uart=1
init_uart_clock=14745600
```

Tell the kernel to init the UART at 921600 baud

```
# /boot/firmware/cmdline.txt
console=serial0,921600 <whatever else is here>
```

### Enable SPI & I2C

```
# /boot/firmware/config.txt
# Uncomment some or all of these to enable the optional hardware interfaces
dtparam=i2c_arm=on 
#dtparam=i2s=on 
dtparam=spi=on
```

### Faster boot timezx

Stock kernel:
* 14 seconds to get to a blinky program

```
pi@raspberrypi:~$ systemd-analyze
Startup finished in 5.027s (kernel) + 10.245s (userspace) = 15.273s 
multi-user.target reached after 9.551s in userspace.
```

Lean kernel:
```

```


### Captive portal

Install elinks, a CLI browser that supports JavaScript so you can log into captive portals.

```
sudo apt install elinks
```

### Connect to Wi-Fi

NetworkManager config TUI:

```
sudo nmtui
```