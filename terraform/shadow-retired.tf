# The shadow setup was retired 2026-12-23 (mco-aws AWS improvement plan,
# Kyle's decision): shadow.tf are deleted, and with them the
# shadow task definition, schedule, roles and log group. git history has them, to restore.
#
# The test bucket is NOT destroyed by Terraform: these blocks make Terraform
# forget it and its settings, so an apply never fails on a non-empty bucket or
# strips its lifecycle while objects remain. Empty and delete it by hand after
# the apply (README, "Shadow runs (retired)"); then this file can go.

removed {
  from = aws_s3_bucket.shadow
  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_s3_bucket_public_access_block.shadow
  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_s3_bucket_ownership_controls.shadow
  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_s3_bucket_versioning.shadow
  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_s3_bucket_lifecycle_configuration.shadow
  lifecycle {
    destroy = false
  }
}

removed {
  from = aws_s3_bucket_logging.shadow
  lifecycle {
    destroy = false
  }
}
