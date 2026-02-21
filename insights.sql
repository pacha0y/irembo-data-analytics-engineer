-- PART 3
-- A. Top 3 Friction Points
-- Query used to calculate averages for top friction points
-- These includes misunderstanding rate, silence rate and escalation rate.
SELECT
    AVG(misunderstanding_rate) AS avg_misunderstanding,
    AVG(silence_rate) AS avg_silence,
    AVG(CASE WHEN escalation_flag = 'yes' THEN 1 ELSE 0 END) AS escalation_rate
FROM fact_voice_ai_sessions;

-- B. Compare completion rates
-- Query used to compare completion rate between Voice vs non-voice channels
SELECT
    channel,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) * 1.0
    / COUNT(*) AS completion_rate
FROM applications
GROUP BY channel;
-- Query used to compare completion rates between Rural vs urban users
SELECT
    region,
    AVG(session_completed_flag) AS completion_rate
FROM fact_voice_ai_sessions
GROUP BY region;

-- c. 
-- Query used assess whether first-time digital users perform better with Voice AI compared to other channels
SELECT 
    application_channel,
    SUM(CASE
        WHEN application_status = 'completed' THEN 1
        ELSE 0
    END) / COUNT(*) AS completion_rate
FROM
    fact_voice_ai_sessions
where application_channel is not null and first_time_digital_user = 'yes'
GROUP BY application_channel;



