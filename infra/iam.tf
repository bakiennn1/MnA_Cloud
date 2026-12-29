data "aws_iam_policy_document" "role_policy" {
  statement {
    actions = [ "sts:AssumeRole" ]
    principals {
        type = "Service"
        identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ec2_role" {
  name = "${var.project}-ec2-role"
  assume_role_policy = data.aws_iam_policy_document.role_policy.json
  tags = {
    Name = "${var.project}-ec2_role"
  }
}

# resource "aws_iam_role_policy_attachment" "ssm_core" {
#   role = aws_iam_role.ec2_role.name
#   policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
# }

# resource "aws_iam_role_policy_attachment" "cw_agent" {
#   role = aws_iam_role.ec2_role.name
#   policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
# }

resource "aws_iam_instance_profile" "ec2_role" {
  name = "${var.project}-ec2-role"
  role = aws_iam_role.ec2_role.name
}