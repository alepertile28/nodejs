 $sshDir = Join-Path $env:USERPROFILE ".ssh"
      if (!(Test-Path $sshDir)) { New-Item -ItemType Directory -Path $sshDir }

      $configFile = Join-Path $sshDir "config"
      $identityFile = Join-Path $sshDir "mtckey"

      $sshConfig = @"
        Host ${hostname}
        HostName ${hostname}
        User ${user}
        IdentityFile ${identityfile}
"@

      $sshConfig | Out-File -FilePath $configFile -Append -Encoding utf8