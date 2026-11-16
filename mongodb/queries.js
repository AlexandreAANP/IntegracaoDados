// 4. Find one client's full fitness profile and assessments.
db.analysisData.findOne(
  { clientId: 19 }
);

// 5. List clients with a reported medical alert, excluding "Sem alertas médicos".
db.analysisData.find(
  { medical_alerts: { $not: /^Sem alertas médicos/i } },
  { _id: 0, clientId: 1, medical_alerts: 1 }
);
