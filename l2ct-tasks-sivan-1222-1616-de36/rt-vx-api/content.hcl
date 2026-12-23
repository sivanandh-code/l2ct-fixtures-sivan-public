resource "page" "p04" {
  title = "Step 4"
  file  = "instructions/p04.md"
  activities = {
    "t04" = resource.task.slow10
  }
}
