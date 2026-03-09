# Self-Healing Infrastructure Monitor

A lightweight **DevOps monitoring and self-healing tool built with Bash** that automatically detects failures in services, containers, processes, and HTTP endpoints and attempts to recover them.

This project demonstrates **core Site Reliability Engineering (SRE) concepts** such as monitoring, automated recovery, configuration-driven infrastructure, and logging.

---

# Features

* Monitor **Linux system services**
* Monitor **Docker containers**
* Monitor **HTTP endpoints / APIs**
* Monitor **running processes**
* **Automatic self-healing** (restart failed services)
* **Configuration-driven monitoring**
* **Persistent logging system**
* **Continuous monitoring loop**
* Runs as a **background service using systemd**

---

# Project Architecture

```
                +------------------------+
                |      monitor.sh        |
                |  Monitoring Engine     |
                +-----------+------------+
                            |
                     reads configuration
                            |
                     services.conf file
                            |
        +---------+---------+---------+---------+
        |         |         |         |         |
    system    docker      http     process   logging
   services  containers  endpoints  checks    events
        |         |         |         |
        +---------+---------+---------+
                  |
            Self-Healing Logic
                  |
        Restart services / containers
```

---

# Project Structure

```
self-healing-monitor
│
├── monitor.sh          # main monitoring script
├── services.conf       # services configuration file
│
├── logs
│   └── monitor.log     # monitoring logs
│
├── docs
│   └── architecture.md # project documentation
│
└── README.md
```

---

# Configuration

Services are configured using the **services.conf** file.

Example:

```
nginx:system:80
test-nginx:docker:8080
google:http:https://google.com
python:process:python
```

Configuration format:

```
name:type:target
```

| Field  | Description                          |
| ------ | ------------------------------------ |
| name   | identifier of the monitored resource |
| type   | monitoring type                      |
| target | port, url, or process name           |

Supported monitoring types:

| Type    | Description           |
| ------- | --------------------- |
| system  | Linux systemd service |
| docker  | Docker container      |
| http    | HTTP endpoint         |
| process | running process       |

---

# Installation

Clone the repository:

```
git clone https://github.com/YOUR_USERNAME/self-healing-monitor.git
cd self-healing-monitor
```

Install required dependencies:

```
sudo apt update
sudo apt install docker.io curl
```

Make the script executable:

```
chmod +x monitor.sh
```

---

# Running the Monitor

Start monitoring:

```
./monitor.sh
```

The monitor will continuously check services every **10 seconds**.

---

# Running in Background (systemd)

Create service file:

```
sudo nano /etc/systemd/system/self-healing-monitor.service
```

Example configuration:

```
[Unit]
Description=Self Healing Infrastructure Monitor
After=network.target

[Service]
ExecStart=/home/USERNAME/self-healing-monitor/monitor.sh
Restart=always
User=USERNAME

[Install]
WantedBy=multi-user.target
```

Reload systemd:

```
sudo systemctl daemon-reload
```

Start service:

```
sudo systemctl start self-healing-monitor
```

Enable auto start on boot:

```
sudo systemctl enable self-healing-monitor
```

Check status:

```
systemctl status self-healing-monitor
```

---

# Example Failure Recovery

Simulate service failure:

```
sudo systemctl stop nginx
```

The monitor detects the failure and automatically restarts it.

Example log output:

```
2026-03-09 15:20:01 [WARN] nginx service stopped
2026-03-09 15:20:01 [ACTION] Restarting service nginx
```

---

# Logs

All monitoring events are recorded in:

```
logs/monitor.log
```

View logs:

```
cat logs/monitor.log
```

---

# DevOps Concepts Demonstrated

This project demonstrates several important DevOps and SRE concepts:

* Infrastructure monitoring
* Self-healing systems
* Service health checks
* Configuration-driven infrastructure
* Automated service recovery
* Logging and observability
* Continuous monitoring
* Linux service management
* Container monitoring

---

# Technologies Used

* Bash
* Linux
* Docker
* systemd
* curl

---

# Possible Improvements

Future enhancements for this project could include:

* Telegram or Slack alert notifications
* Web dashboard for monitoring
* Prometheus metrics integration
* Kubernetes health checks
* Distributed monitoring agents
* Resource monitoring (CPU / Memory)

---

# Demo

Example workflow:

1. Start monitoring system
2. Stop a service
3. Monitor detects failure
4. Automatic restart
5. Log recorded

---

# Author

Vishnu Vardhan

DevOps learning project focused on **monitoring and self-healing infrastructure systems**.

---

