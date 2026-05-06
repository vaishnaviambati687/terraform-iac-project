package terraform

deny contains msg if {
    input.resource_type == "aws_instance"
    not input.tags.Owner

    msg := "EC2 instance must contain Owner tag"
}