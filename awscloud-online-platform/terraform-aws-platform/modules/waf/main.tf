resource "aws_wafv2_web_acl" "this" {

  name  = "${var.project_name}-web-acl"

  scope = "REGIONAL"

  default_action {
    allow {}
  }

  visibility_config {

    cloudwatch_metrics_enabled = true

    metric_name = "${var.project_name}-web-acl"

    sampled_requests_enabled = true
  }



  rule {

    name     = "RateLimit"

    priority = 1

    action {
      block {}
    }

    statement {

      rate_based_statement {

        limit = 2000

        aggregate_key_type = "IP"
      }
    }

    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "RateLimit"

      sampled_requests_enabled = true
    }
  }



  rule {

    name     = "RateLimit"

    priority = 1

    action {
      block {}
    }

    statement {

      rate_based_statement {

        limit = 2000

        aggregate_key_type = "IP"
      }
    }

    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "RateLimit"

      sampled_requests_enabled = true
    }
  }



  rule {

    name     = "AWSManagedRulesCommonRuleSet"

    priority = 10

    override_action {
      none {}
    }

    statement {

      managed_rule_group_statement {

        vendor_name = "AWS"

        name = "AWSManagedRulesCommonRuleSet"
      }
    }

    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "CommonRuleSet"

      sampled_requests_enabled = true
    }
  }



  rule {

    name     = "AWSManagedRulesCommonRuleSet"

    priority = 10

    override_action {
      none {}
    }

    statement {

      managed_rule_group_statement {

        vendor_name = "AWS"

        name = "AWSManagedRulesCommonRuleSet"
      }
    }

    visibility_config {

      cloudwatch_metrics_enabled = true

      metric_name = "CommonRuleSet"

      sampled_requests_enabled = true
    }
  }


}
