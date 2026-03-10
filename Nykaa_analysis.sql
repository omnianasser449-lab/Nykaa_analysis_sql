REATE OR REPLACE VIEW `nykaa_analytics.clean_campaign_data` AS
SELECT 
  Campaign_ID,
  Campaign_Type,
  Date AS campaign_date,
  COALESCE(Acquisition_Cost, 0) AS cost,
  COALESCE(Clicks, 0) AS clicks,
  COALESCE(Leads, 0) AS leads,
  COALESCE(Conversions, 0) AS conversions,
  COALESCE(Revenue, 0) AS revenue,
  Target_Audience
FROM `quantum-reducer-451614-i7.nykaa_analytics.campaign_performancevv`
WHERE Campaign_ID IS NOT NULL;


SELECT 
  Campaign_Type,
  SUM(clicks) AS total_clicks,
  SUM(leads) AS total_leads,
  SUM(conversions) AS total_conversions,
  ROUND(SAFE_DIVIDE(SUM(leads), SUM(clicks)) * 100, 2) AS click_to_lead_pct,
  ROUND(SAFE_DIVIDE(SUM(conversions), SUM(leads)) * 100, 2) AS lead_to_conv_pct
FROM `quantum-reducer-451614-i7.nykaa_analytics.clean_campaign_data`
GROUP BY Campaign_Type
ORDER BY total_conversions DESC;