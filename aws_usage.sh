#!/bin/bash


###############
#Author- Arpita Maharana
#script- Usages Report of AWS
###################



REGION="us-east-1"

echo "--------------------------"
echo "AWS USAGE REPORT"
echo "Region: $REGION"
echo "Date :$(date)"
echo "--------------------------"
echo ""

# 1. Ec2 Instance  Report
echo "Ec2 Instance"

aws ec2 describe-instances \
	--region $REGION \
	--query "Reservations[*].Instances[*].{ID:InstanceId,State:State.Name,Type:InstanceType}" \
	--output table
echo ""

#2. S3 Bucket  Report
echo "S3 Bucket"
	aws s3 ls

	echo "s3 bucket Size"
	for bucket in $(aws s3api list-buckets --query "Buckets[].Name"  --output text); do
		size=$(aws s3 ls s3://$bucket --recursive --human-readable --summarize | grep "Total Size" |awk '{print $3,$4}')
		echo "Bucket: $bucket | Size: $size"
	done	

echo ""

#3.IAM User Report
echo "IAM User"

Iam_User= $(aws iam list-users \
	--query "Users[*].UserName" \
	--output table)

	if [[ -z "$Iam_User" ]]; then
		printf "%-30s\n" "No IAM user Present"
	else
		printf "%-30s\n" "UserName"
		echo "-------------------"
		echo "$IAM_USERS" | tr '\t' '\n'

	fi


echo ""
echo "-------------------------"
echo "Report Complete!"
echo "-------------------------"
