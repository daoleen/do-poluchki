<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false showAnotherWayIfPresent=true>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${msg("loginTitle",realmName)}</title>
    <link rel="stylesheet" href="${url.resourcesPath}/css/styles.css">
</head>
<body class="${bodyClass}">
    <div class="auth-container">
        <div class="auth-header">
            <h1>До получки!</h1>
            <img src="${url.resourcesPath}/img/logo.png" alt="До получки!" class="logo">
            <p class="tagline">
                Экономим вместе
                <svg class="tagline-icon" viewBox="0 0 20 20" aria-hidden="true">
                    <circle cx="10" cy="10" r="9" fill="#FFD93D" stroke="#E0A800" stroke-width="1.5"/>
                    <path d="M10 4l1.5 3 3.5.5-2.5 2.5.5 3.5L10 12l-3 1.5.5-3.5L5 7.5 8.5 7z" fill="#fff"/>
                </svg>
            </p>
        </div>

        <div class="auth-card">
            <#if displayMessage && message?has_content && (message.type != 'error' || !isAppInitiatedAction??)>
                <div class="alert alert-${message.type}">
                    <span class="alert-text">${message.summary}</span>
                </div>
            </#if>

            <#nested "header">
            <#nested "form">
            <#nested "info">
        </div>

        <div class="auth-footer">
            <p>© 2026 До получки! · Все права защищены</p>
        </div>
    </div>
</body>
</html>
</#macro>