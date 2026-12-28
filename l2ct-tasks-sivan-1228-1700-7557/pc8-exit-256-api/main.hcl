lab {
  title = "pc8 exit code 256"
}

task "t" {
  description = "Exit code outside 0..255"

  script "check" {
    file               = "scripts/check.sh"
    failure_exit_codes = [256]
  }
}
