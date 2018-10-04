#!/bin/sh
echo \# run the following commands replacing name with the IDP name (if needed)
echo
echo aws iam create-saml-provider --saml-metadata-document file://login.at.internet2.edu-metadata.xml --name login.at.internet2.edu
echo
echo \# edit shibpolicy.json and replace the ARN with the ARN of the new account
echo
echo aws iam create-role --role-name administrator --assume-role-policy-document file://shibpolicy.json
echo aws iam attach-role-policy --role-name administrator --policy-arn arn:aws:iam::aws:policy/AdministratorAccess
echo aws iam create-role --role-name readonly --assume-role-policy-document file://shibpolicy.json
echo aws iam attach-role-policy --role-name readonly --policy-arn arn:aws:iam::aws:policy/ReadOnlyAccess
