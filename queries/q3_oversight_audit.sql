-- Q3 oversight audit: applied changes to high-risk assets without a verified human approval
-- bound to the same action digest. (Owner identity is checked against the catalogue separately.)
SELECT json_extract(e.event, '$.eventTime')                            AS at,
       json_extract(e.event, '$.run.facets.ainp_agentAction.agent.id') AS agent,
       json_extract(o.value, '$.name')                                 AS dataset
FROM   ol_events e,
       json_each(e.event, '$.outputs') o
WHERE  json_extract(o.value, '$.facets.ainp_agentChange.effectiveRiskTier') = 'high'
  AND  json_extract(o.value, '$.facets.ainp_agentChange.applied') = 1
  AND  NOT (json_extract(e.event, '$.run.facets.ainp_agentAction.approval.mode')
              IN ('human', 'two_person')
       AND json_extract(e.event, '$.run.facets.ainp_agentAction.approval.status') = 'approved'
       AND json_extract(e.event, '$.run.facets.ainp_agentAction.approval.verified') = 1
       AND json_extract(e.event, '$.run.facets.ainp_agentAction.approval.actionDigest')
           = json_extract(e.event, '$.run.facets.ainp_agentAction.action.digest'));
