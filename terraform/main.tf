module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  name    = "node-vpc"
  cidr    = "10.0.0.0/16"
  azs     = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
}

module "ecs" {
  source = "terraform-aws-modules/ecs/aws"
  cluster_name = "node-cluster"
}

resource "aws_lb" "alb" {
  name               = "node-alb"
  load_balancer_type = "application"
  subnets            = module.vpc.public_subnets
}

