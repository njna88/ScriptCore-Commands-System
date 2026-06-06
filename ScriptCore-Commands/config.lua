Config = {}

-- Admin grupper
Config.AdminGroups = {
    ["superadmin"] = true,
    ["admin"] = true,
    ["mod"] = true,
    ["user"] = false 
}

-- Beskeder / Locale
Config.Locale = {
    no_permission = "Du har ikke tilladelse til dette.",
    resource_started = "Resource ^2%s^7 er blevet startet.",
    resource_restarted = "Resource ^2%s^7 er blevet genstartet.",
    resource_stopped = "Resource ^1%s^7 er blevet stoppet.",
    resource_not_found = "Resource ^1%s^7 blev ikke fundet.",
    server_restarting = "SERVER GENSTART",
    server_restarting_sub = "Serveren genstarter om 5 sekunder...",
    usage_restart = "Brug: /genstart [resource_navn]",
    usage_announce = "Brug: /announcement [besked]",
    usage_report = "Brug: /report [id] [grund]",
    usage_support = "Brug: /support [id] [grund]",
    announce_title = "VIGTIG MEDDELELSE",
    report_sent = "Din rapport er sendt til de online admins.",
    report_admin_prefix = "^1[REPORT] ^7(^5%s^7) ^3%s^7: %s",
    support_prefix = "^2[SUPPORT] ^7Admin ^5%s^7 har kaldt dig til support: ^3%s",
    player_not_found = "Spilleren med ID %s blev ikke fundet."
}