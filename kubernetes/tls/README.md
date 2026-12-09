# Wisecow TLS Configuration

This project uses a self-signed TLS certificate for HTTPS testing.

## 1. Generate the certificate

Run from the project root:

    mkdir -p kubernetes/tls

    openssl req -x509 -nodes -days 30 -newkey rsa:2048 \
      -keyout kubernetes/tls/tls.key \
      -out kubernetes/tls/tls.crt \
      -subj "/CN=wisecow.local/O=Accuknox DevOps" \
      -addext "subjectAltName=DNS:wisecow.local,DNS:localhost,IP:127.0.0.1"

## 2. Create the Kubernetes TLS Secret

    kubectl create secret tls wisecow-tls \
      --cert=kubernetes/tls/tls.crt \
      --key=kubernetes/tls/tls.key

## 3. Deploy Wisecow and Nginx

    kubectl apply -f kubernetes/deployment.yaml
    kubectl apply -f kubernetes/service.yaml
    kubectl apply -f kubernetes/nginx-configmap.yaml
    kubectl apply -f kubernetes/nginx-deployment.yaml
    kubectl apply -f kubernetes/nginx-service.yaml

## 4. Verify

    kubectl get pods
    kubectl get services
    kubectl get secret wisecow-tls

## 5. Test HTTPS

    curl -k https://NODE_IP:30443

Note: The self-signed certificate is for testing and demonstration only.

Never upload tls.key or tls.crt to GitHub.
