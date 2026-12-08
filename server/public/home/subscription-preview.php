<?php
declare(strict_types=1);

/** Upcoming web plans. Checkout is enabled separately after provider testing. */
function subscription_preview(bool $withEa = false): string
{
    $ea = $withEa ? '<article class="subscription-preview-card"><h3>Signals + MT5 EA</h3><p class="subscription-preview-price">$5.00 <span>/ month</span></p><p>Signal access with the desktop MT5 Expert Advisor. Subscription access and setup are managed on the website.</p></article>' : '';
    return '<section class="subscription-preview" id="subscription-plans" aria-labelledby="subscription-plans-title">'
        . '<style>.subscription-preview{max-width:1180px;margin:64px auto;padding:24px;font-family:Inter,system-ui,sans-serif}'
        . '.subscription-preview h2{font-size:clamp(26px,4vw,38px);line-height:1.2;margin:0 0 16px}'
        . '.subscription-preview-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,260px),1fr));gap:20px;margin-top:24px}'
        . '.subscription-preview-card{border:1px solid #64748b;border-radius:16px;padding:28px;text-align:left}'
        . '.subscription-preview-card h3{font-size:20px;margin:0 0 16px}.subscription-preview-price{font-size:36px;font-weight:700;margin:0 0 16px}'
        . '.subscription-preview-price span{font-size:14px;font-weight:400}.subscription-preview p{line-height:1.65}.subscription-preview-note{font-size:14px}</style>'
        . '<h2 id="subscription-plans-title">Affordable monthly plans</h2>'
        . '<p>Subscriptions open soon. These are the planned web prices in USD.</p>'
        . '<div class="subscription-preview-grid"><article class="subscription-preview-card"><h3>Signals</h3>'
        . '<p class="subscription-preview-price">$2.00 <span>/ month</span></p>'
        . '<p>Live signals with entry, stop loss and targets, plus signal alerts and the tracked results.</p></article>'
        . $ea . '</div><p class="subscription-preview-note">A 7-day trial is planned for eligible accounts. Monthly subscriptions renew automatically after the trial until cancelled.</p></section>';
}
