#!/bin/sh

[ $# -eq 0 ] && { echo "Usage: $0 name_of_idp "; exit 1; }


aws iam create-saml-provider --saml-metadata-document file://idp.xml --name $1
if [ $? -ne -1 ]
  then
    echo "creation failed, read the readme and make sure you have an IAM role to perform this action"
    exit 1
fi

aws iam create-role --role-name administrator --assume-role-policy-document file://shibpolicy.json
aws iam attach-role-policy --role-name administrator --policy-arn arn:aws:iam::aws:policy/AdministratorAccess
aws iam create-role --role-name readonly --assume-role-policy-document file://shibpolicy.json
aws iam attach-role-policy --role-name readonly --policy-arn arn:aws:iam::aws:policy/ReadOnlyAccess
