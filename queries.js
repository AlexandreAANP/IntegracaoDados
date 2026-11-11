// Direct filter to find clients needing physician approval
db.medicalAnalyses.find(
  { "physicianApprovalRequired": true },
  { "restingHeartRateBpm": 1, "bloodPressure": 1, "preExistingInjuries": 1 }
).pretty();


// NoSQL array inspection and numeric range filtering combined
db.medicalAnalyses.find(
  { 
    "preExistingInjuries": { $nin: ["None"], $exists: true },
    "restingHeartRateBpm": { $gt: 70 }
  }
);


// Update operation using $push and $set
db.medicalAnalyses.updateOne(
  { _id: "1" },
  { 
    $push: { "preExistingInjuries": "Ankle sprain" },
    $set: { 
      "medicalClearance": false, 
      "physicianApprovalRequired": true 
    } 
  }
);