# Sentinel Configuration File

module "tfplan-functions" {
    source = "https://raw.githubusercontent.com/hashicorp/terraform-sentinel-policies/main/common-functions/tfplan-functions/tfplan-functions.sentinel"
}

policy "vait-bait-data-residency" {
    source = "./rules/vait-bait-data-residency.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "vait-bait-encryption" {
    source = "./rules/vait-bait-encryption.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "vait-bait-networking" {
    source = "./rules/vait-bait-networking.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "vait-bait-logging" {
    source = "./rules/vait-bait-logging.sentinel"
    enforcement_level = "advisory"
}

policy "vait-bait-backup" {
    source = "./rules/vait-bait-backup.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "iso-27001-tagging" {
    source = "./rules/iso-27001-tagging.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "iso-27001-waf" {
    source = "./rules/iso-27001-waf.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "iso-27001-antimalware" {
    source = "./rules/iso-27001-antimalware.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "iso-27001-retention" {
    source = "./rules/iso-27001-retention.sentinel"
    enforcement_level = "advisory"
}

policy "vait-bait-iam" {
    source = "./rules/vait-bait-iam.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "vait-bait-ha-dr" {
    source = "./rules/vait-bait-ha-dr.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "vait-bait-secrets" {
    source = "./rules/vait-bait-secrets.sentinel"
    enforcement_level = "hard-mandatory"
}

policy "aws-restrict-region" {
    source = "./rules/aws-restrict-region.sentinel"
    enforcement_level = "hard-mandatory"
}
