@{
    SchemaVersion = '1.0'
    ProfilePath   = 'configs\profiles\hermes-workstation-base.psd1'

    BackupPolicy = @{
        RootPath          = 'exports\backups'
        MaximumAgeDays    = 30
        MinimumPerModule  = 1
        ValidateDocuments = $true
    }

    Reporting = @{
        OutputDirectory = 'exports\maintenance'
        Formats         = @('Json', 'Markdown')
    }

    OperationalReferences = @{
        # Governance owns current references; supply approved links locally.
        Repository = ''
        Runbooks   = @()
    }
}
