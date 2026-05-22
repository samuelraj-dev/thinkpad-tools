# ThinkPad Thermal Toolkit

Thermal and power optimization toolkit for Linux ThinkPads.

Optimized for:
- AMD Ryzen laptops
- External 4K monitors
- Hot environments
- Development workloads

---

# Features

- Manual fan control
- CPU boost toggle
- Thermal profiles
- TLP power optimization
- Battery charge thresholds

---

# Install

```bash
chmod +x install.sh
./install.sh
```

---

# Fan Control

```bash
./fan 5
./fan auto
./fan 7
```

---

# CPU Boost

```bash
./boost off
./boost on
```

---

# Modes

## Coding mode

Cool + quiet + efficient.

```bash
./mode coding
```

---

## Balanced mode

Automatic fan with boost disabled.

```bash
./mode balanced
```

---

## Performance mode

Maximum cooling + boost enabled.

```bash
./mode performance
```

---

## Silent mode

Minimal noise.

```bash
./mode silent
```

---

# Temperature Monitoring

```bash
watch -n 1 sensors
```

---

# Notes

Requires:

- Linux
- TLP
- thinkpad_acpi
- lm-sensors

Fan control enabled using:

```bash
modprobe thinkpad_acpi fan_control=1
```

---

# Recommended Setup

For development + external monitor:

```bash
./mode coding
```

---

# Safety

Avoid using:

```bash
./fan disengaged
```

unless you know exactly what you're doing.
