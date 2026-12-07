# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+
# |*|*|*|*| |J|A|L|G|R|A|V|E|S| |*|*|*|*|
# +-+-+-+-+ +-+-+-+-+-+-+-+-+-+ +-+-+-+-+

check "aws_instances_stopped" {
  data "aws_instances" "this" {
    instance_state_names = "stopped"
  }
  assert {
    condition     = length(data.aws_instances.this) > 0
    error_message = format("Found Instances have stopped! Instance ID’s: %s", data.aws_instances.this.ids)
  }
}
