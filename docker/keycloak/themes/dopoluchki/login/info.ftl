<#import "template.ftl" as layout>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        <h2>${messageHeader!""}</h2>
    <#elseif section = "form">
        <div class="info-box">
            <p>${message.summary!""}</p>
        </div>
        <#if actionUri??>
            <a href="${actionUri}" class="btn btn-primary">Продолжить</a>
        </#if>
    </#if>
</@layout.registrationLayout>