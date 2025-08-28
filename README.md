# AWS Resource Usage Project 🚀

This project contains a **Bash script** that generates AWS resource usage reports.  
It provides details about:  
- 🪣 **S3 Buckets**  
- 💻 **EC2 Instances**  
- 👤 **IAM Users**  

The script can be run manually or automated using `cron` for scheduled reporting.

---

## 📌 Features
- Fetches AWS resource details in one command  
- Saves output to a log file for easy tracking  
- Supports automation with `crontab`  

## 🚀 Usage

1. **Clone the repository**  
   ```bash
   git clone https://github.com/Arpita58/aws_usage-project.git
   cd aws_usage-project
   
2. Run the script
  ./aws_usage.sh

3. Automate with Cron (optional)
    crontab -e
  Example
  ----------
  schedule (runs every year on Aug 27 at 12:12 PM):
  12 12 27 8 * /home/ubuntu/aws_usage.sh >> /home/ubuntu/aws_report.log 2>&1

4.Report will be saved in:
  /home/ubuntu/aws_report.log



Example Output
----------------
S3 Buckets:
- my-bucket-1
- project-logs-bucket

EC2 Instances:
- i-0123456789abcdef (running)
- i-0fedcba987654321 (stopped)

IAM Users:
- admin
- dev-user
- test-user
