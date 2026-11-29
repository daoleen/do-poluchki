<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
    <#if section = "header">
        <h2>Регистрация
            <svg class="header-icon" viewBox="0 0 20 20" aria-hidden="true">
                <circle cx="10" cy="7" r="3.5" fill="none" stroke="#34C759" stroke-width="1.6"/>
                <path d="M3 17c0-3 3-5 7-5s7 2 7 5" fill="none" stroke="#34C759" stroke-width="1.6" stroke-linecap="round"/>
                <path d="M15 4v3M13.5 5.5h3" stroke="#34C759" stroke-width="1.6" stroke-linecap="round"/>
            </svg>
        </h2>
        <p class="subtitle">Создай аккаунт и начни экономить уже сегодня</p>

    <#elseif section = "form">
        <form id="kc-register-form" action="${url.registrationAction}" method="post">
            <div class="form-group">
                <label for="firstName">Имя</label>
                <input type="text" id="firstName" name="firstName" class="form-control"
                       placeholder="Анна" autocomplete="given-name">
            </div>

            <div class="form-group">
                <label for="lastName">Фамилия</label>
                <input type="text" id="lastName" name="lastName" class="form-control"
                       placeholder="Иванова" autocomplete="family-name">
            </div>

            <div class="form-group">
                <label>Пол</label>
                <div class="gender-options">
                    <label class="radio">
                        <input type="radio" name="user.attributes.gender" value="female">
                        <span>Женский</span>
                    </label>
                    <label class="radio">
                        <input type="radio" name="user.attributes.gender" value="male">
                        <span>Мужской</span>
                    </label>
                    <label class="radio">
                        <input type="radio" name="user.attributes.gender" value="other">
                        <span>Не указывать</span>
                    </label>
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" class="form-control"
                       placeholder="anna@example.com" autocomplete="email">
            </div>

            <div class="form-group">
                <label for="password">Пароль</label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="Минимум 8 символов" autocomplete="new-password">
            </div>

            <div class="form-group">
                <label for="password-confirm">Повторите пароль</label>
                <input type="password" id="password-confirm" name="password-confirm" class="form-control"
                       placeholder="Ещё раз тот же пароль" autocomplete="new-password">
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Зарегистрироваться</button>
                <button type="submit" class="btn btn-secondary" name="cancel" formnovalidate>Отмена</button>
            </div>
        </form>

        <div class="register-link">
            Уже есть аккаунт?
            <a href="${url.loginUrl}" class="link">Войти</a>
        </div>
    </#if>
</@layout.registrationLayout>