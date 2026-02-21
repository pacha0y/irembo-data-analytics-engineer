CREATE TABLE fact_voice_ai_sessions AS SELECT vs.session_id,
    vs.user_id,
    u.region,
    u.disability_flag,
    u.first_time_digital_user,
    vs.channel AS voice_channel,
    vs.language,
    vs.total_duration_sec,
    vs.total_turns,
    vs.final_outcome,
    vs.transfer_reason,
    vs.created_at,
    a.application_id,
    a.service_code,
    a.channel AS application_channel,
    a.status AS application_status,
    a.time_to_submit_sec,
    vam.avg_asr_confidence,
    vam.avg_intent_confidence,
    vam.misunderstanding_rate,
    vam.silence_rate,
    vam.recovery_success,
    vam.escalation_flag,
    CASE
        WHEN vs.final_outcome = 'Completed' THEN 1
        ELSE 0
    END AS session_completed_flag,
    CASE
        WHEN vam.misunderstanding_rate > 0.3 THEN 1
        ELSE 0
    END AS high_misunderstanding_flag,
    CASE
        WHEN vam.silence_rate > 0.3 THEN 1
        ELSE 0
    END AS high_silence_flag FROM
    voice_sessions vs
        INNER JOIN
    users u ON vs.user_id = u.user_id
        INNER JOIN
    voice_ai_metrics vam ON vs.session_id = vam.session_id
		LEFT JOIN
    applications a ON vs.session_id = a.session_id;