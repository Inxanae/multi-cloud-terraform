#!/usr/bin/env python3
import argparse
import os
import sys
from pathlib import Path

try:
    import hvac
except ImportError:
    print('Install requirements with: pip install -r requirements.txt')
    sys.exit(1)


def get_client():
    vault_addr = os.environ.get('VAULT_ADDR')
    vault_token = os.environ.get('VAULT_TOKEN')
    if not vault_addr or not vault_token:
        raise RuntimeError('VAULT_ADDR and VAULT_TOKEN must be set in the environment')
    return hvac.Client(url=vault_addr, token=vault_token)


def fetch_aws_secret(client, role):
    data = client.secrets.aws.generate_credentials(role)
    return data['data']


def fetch_gcp_secret(client, role):
    path = f'gcp/key/{role}'
    response = client.secrets.kv.v2.read_secret_version(path=path)
    return response['data']['data']


def main():
    parser = argparse.ArgumentParser(description='Fetch dynamic cloud credentials from Vault')
    parser.add_argument('--cloud', choices=['aws', 'gcp'], required=True)
    parser.add_argument('--role', required=True)
    args = parser.parse_args()

    client = get_client()
    if args.cloud == 'aws':
        creds = fetch_aws_secret(client, args.role)
        print('\nExport these credentials:')
        print(f"export AWS_ACCESS_KEY_ID={creds['data']['access_key']}")
        print(f"export AWS_SECRET_ACCESS_KEY={creds['data']['secret_key']}")
        print(f"export AWS_SESSION_TOKEN={creds['data']['security_token']}")
    else:
        creds = fetch_gcp_secret(client, args.role)
        print('\nWrite the following service account JSON to a file and set GOOGLE_APPLICATION_CREDENTIALS:')
        print(creds['private_key'])


if __name__ == '__main__':
    main()
