<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
    <#if section = "header">
        <h2>Вход в аккаунт
            <svg class="header-icon" viewBox="0 0 20 20" aria-hidden="true">
                <path d="M10 2a5 5 0 0 0-5 5v3l-1.5 2h13L15 10V7a5 5 0 0 0-5-5z" fill="#FF6B35" opacity="0.15"/>
                <path d="M10 2a5 5 0 0 0-5 5v3l-1.5 2h13L15 10V7a5 5 0 0 0-5-5z" fill="none" stroke="#FF6B35" stroke-width="1.5" stroke-linejoin="round"/>
                <path d="M8 16a2 2 0 0 0 4 0" fill="none" stroke="#FF6B35" stroke-width="1.5" stroke-linecap="round"/>
            </svg>
        </h2>
        <p class="subtitle">Рады видеть тебя снова!</p>

    <#elseif section = "form">
        <form id="kc-form-login" action="${url.loginAction}" method="post">
            <div class="form-group">
                <label for="username">Email или логин</label>
                <input type="text" id="username" name="username" class="form-control"
                       placeholder="anna@example.com" autofocus autocomplete="username">
            </div>

            <div class="form-group">
                <label for="password">Пароль</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Введите пароль" autocomplete="current-password">
            </div>

            <div class="form-options">
                <label class="checkbox">
                    <input type="checkbox" name="rememberMe">
                    <span>Запомнить меня</span>
                </label>
                <#if realm.resetPasswordAllowed>
                    <a href="${url.loginResetCredentialsUrl}" class="link">Забыли пароль?</a>
                </#if>
            </div>

            <button type="submit" class="btn btn-primary" name="login">Войти</button>
        </form>

        <#if realm.registrationAllowed>
            <div class="register-link">
                Ещё нет аккаунта?
                <a href="${url.registrationUrl}" class="link">Зарегистрироваться</a>
            </div>
        </#if>

        <#if realm.password && social.providers??>
            <div class="divider"><span>или войдите через</span></div>

            <div class="social-providers">
                <#list social.providers as p>
                    <a href="${p.loginUrl}" class="btn btn-social">
                        <span class="provider-icon">
                            <#if p.alias?contains('yandex')>
                                <img src="${url.resourcesPath}/img/yandex.svg" alt="">
                            <#elseif p.alias?contains('google')>
                                <img src="${url.resourcesPath}/img/google.svg" alt="">
                            <#elseif p.alias?contains('mail')>
                                <img src="${url.resourcesPath}/img/mailru.svg" alt="">
                            <#else>
                                <img src="${url.resourcesPath}/img/generic.svg" alt="">
                            </#if>
                        </span>
                        <span>Войти через ${p.displayName}</span>
                    </a>
                </#list>
            </div>
        </#if>
    </#if>
</@layout.registrationLayout>