MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="==EKS-MIME-BOUNDARY=="

--==EKS-MIME-BOUNDARY==
Content-Type: application/node.eks.aws

---
apiVersion: node.eks.aws/v1alpha1
kind: NodeConfig
spec:
  cluster:
    name: ${cluster_name}
    apiServerEndpoint: ${cluster_endpoint}
    certificateAuthority: ${cluster_auth_base64}
    cidr: 10.100.0.0/16
  kubelet:
    flags:
      - --node-labels=node.kubernetes.io/lifecycle=spot

--==EKS-MIME-BOUNDARY==--
