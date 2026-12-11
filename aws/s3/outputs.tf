

output "buckets" {
  value = {
    for bucket_name, bucket in local.configs.buckets : bucket_name => module.s3[bucket_name]
  }
}
