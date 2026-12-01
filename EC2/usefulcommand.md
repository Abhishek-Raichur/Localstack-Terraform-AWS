# List instanceID of EC2 machines
aws ec2 describe-instances --query "Reservations[].Instances[].InstanceId"