aws ec2 run-instances --image-id ami-0e68dc81dc36750a1 \
    --count 1 \
    --instance-type t3.micro \
    --key-name AsustoAWS \
    --subnet-id subnet-04f9a20c5bdaa6a22 \
    --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=EC2FromJENKINS}]'