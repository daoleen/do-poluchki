<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        <h2>Что-то пошло не так</h2>
    <#elseif section = "form">
        <div class="error-box">
            <#if message?has_content>
                <p class="error-text">${message.summary}</p>
            <#else>
                <p class="error-text">Произошла непредвиденная ошибка. Попробуйте ещё раз.</p>
            </#if>
        </div>
        <a href="${url.loginUrl}" class="btn btn-primary">Вернуться ко входу</a>
    </#if>
</@layout.registrationLayout>