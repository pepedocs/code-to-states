// ============================================================================
// Generated from: machine-api-operator repository
// Git SHA: 709f4c31caae6ea3a321b4d45bfe37319053bd84
// Git Short: 709f4c31c
// Commit: 2025-02-27 20:05:26 +0000 Merge pull request #1335 from theobarberbany/update-gcp-permissions
// ============================================================================

//
// Purpose: Manages groups of Machines - ensures desired replica count
// Scales up (creates Machines) or scales down (deletes Machines)
//
// Structure:
// - Nodes: States (what the controller is doing)
// - Edges: Events/Inputs/Conditions (what triggers the transition)

// ============================================================================
// CREATE ALL STATES
// ============================================================================

// Entry states
CREATE (initial:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Initial",
  name: "MachineSet Event Received",
  description: "Reconcile triggered by MachineSet or Machine event",
  line: 157
})

CREATE (fetchingMachineSet:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Fetch MachineSet",
  name: "Fetching MachineSet Resource",
  description: "Retrieving MachineSet from cluster",
  line: 159
})

CREATE (checkingDeletion:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Check Deletion",
  name: "Checking Deletion Timestamp",
  description: "Checking if MachineSet is being deleted",
  line: 172
})

CREATE (checkingPause:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Check Pause",
  name: "Checking Pause Status",
  description: "Checking if AuthoritativeAPI requires pausing",
  line: 176
})

// Validation states
CREATE (validatingMachineSet:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Validate Spec",
  name: "Validating MachineSet Spec",
  description: "Validating selector and template labels",
  line: 232
})

CREATE (listingMachines:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "List Machines",
  name: "Listing All Machines",
  description: "Retrieving all Machines in namespace",
  line: 238
})

CREATE (parsingSelectorLabels:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Parse Selector",
  name: "Parsing Label Selector",
  description: "Converting MachineSet selector to label selector",
  line: 246
})

CREATE (validatingSelector:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Validate Selector",
  name: "Validating Selector Matches Template",
  description: "Ensuring selector can match template labels",
  line: 251
})

// Machine filtering and adoption states
CREATE (filteringMachines:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Filter Machines",
  name: "Filtering Machines by Labels",
  description: "Filtering machines by selector, excluding deleting/mismatched",
  line: 256
})

CREATE (adoptingOrphans:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Adopt Orphans",
  name: "Adopting Orphan Machines",
  description: "Taking ownership of matching machines without controller",
  line: 264
})

CREATE (sortingMachines:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Sort Machines",
  name: "Sorting Machines by Age",
  description: "Sorting filtered machines from oldest to youngest",
  line: 274
})

// Replica sync states
CREATE (calculatingDiff:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Calculate Diff",
  name: "Calculating Replica Difference",
  description: "Comparing current vs desired replica count",
  line: 328
})

CREATE (creatingMachines:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Create Machines",
  name: "Creating New Machines",
  description: "Creating Machine resources to scale up",
  line: 337
})

CREATE (waitingForCreation:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Wait Creation",
  name: "Waiting For Machine Creation",
  description: "Polling for created Machines to appear in API",
  line: 446
})

CREATE (selectingMachinesToDelete:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Select to Delete",
  name: "Selecting Machines to Delete",
  description: "Choosing which machines to delete based on delete policy",
  line: 360
})

CREATE (deletingMachines:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Delete Machines",
  name: "Deleting Excess Machines",
  description: "Deleting Machine resources to scale down",
  line: 369
})

CREATE (waitingForDeletion:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Wait Deletion",
  name: "Waiting For Machine Deletion",
  description: "Polling for deleted Machines to have DeletionTimestamp set",
  line: 471
})

// Status update states
CREATE (calculatingStatus:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Calculate Status",
  name: "Calculating MachineSet Status",
  description: "Calculating replicas, ready replicas, available replicas",
  line: 285
})

CREATE (updatingStatus:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Update Status",
  name: "Updating MachineSet Status",
  description: "Persisting status with replica counts",
  line: 288
})

CREATE (checkingMinReadySeconds:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Check MinReady",
  name: "Checking MinReadySeconds",
  description: "Checking if reconcile needed for MinReadySeconds clock skew",
  line: 312
})

// Terminal states
CREATE (completed:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Completed",
  name: "Reconciliation Completed",
  description: "MachineSet replicas match desired count",
  line: 319,
  terminal: true
})

CREATE (notFound:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Not Found",
  name: "MachineSet Not Found",
  description: "MachineSet deleted or doesn't exist",
  line: 164,
  terminal: true
})

CREATE (deleting:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Deleting",
  name: "MachineSet Being Deleted",
  description: "MachineSet has DeletionTimestamp, no action taken",
  line: 173,
  terminal: true
})

CREATE (paused:State {
  controller: "machineset_controller",
  git_sha: "709f4c31c",
  label: "Paused",
  name: "MachineSet Paused",
  description: "AuthoritativeAPI != MachineAPI, controller paused",
  line: 197,
  terminal: true
})

// ============================================================================
// CREATE TRANSITIONS
// ============================================================================

// FROM: Initial (MachineSet Event Received)
CREATE (initial)-[:RECONCILE_STARTED]->(fetchingMachineSet)

// FROM: Fetching MachineSet Resource
CREATE (fetchingMachineSet)-[:MACHINESET_FOUND]->(checkingDeletion)
CREATE (fetchingMachineSet)-[:MACHINESET_NOT_FOUND]->(notFound)
CREATE (fetchingMachineSet)-[:ERROR_FETCHING_MACHINESET]->(initial)

// FROM: Checking Deletion Timestamp
CREATE (checkingDeletion)-[:DELETION_TIMESTAMP_SET]->(deleting)
CREATE (checkingDeletion)-[:NO_DELETION_TIMESTAMP]->(checkingPause)

// FROM: Checking Pause Status
CREATE (checkingPause)-[:IS_PAUSED]->(paused)
CREATE (checkingPause)-[:NOT_PAUSED]->(validatingMachineSet)

// FROM: Validating MachineSet Spec
CREATE (validatingMachineSet)-[:VALIDATION_PASSED]->(listingMachines)
CREATE (validatingMachineSet)-[:VALIDATION_FAILED]->(initial)

// FROM: Listing All Machines
CREATE (listingMachines)-[:MACHINES_LISTED]->(parsingSelectorLabels)
CREATE (listingMachines)-[:ERROR_LISTING_MACHINES]->(initial)

// FROM: Parsing Label Selector
CREATE (parsingSelectorLabels)-[:SELECTOR_PARSED]->(validatingSelector)
CREATE (parsingSelectorLabels)-[:ERROR_PARSING_SELECTOR]->(initial)

// FROM: Validating Selector Matches Template
CREATE (validatingSelector)-[:SELECTOR_VALID]->(filteringMachines)
CREATE (validatingSelector)-[:SELECTOR_INVALID]->(initial)

// FROM: Filtering Machines by Labels
CREATE (filteringMachines)-[:MACHINES_FILTERED]->(adoptingOrphans)

// FROM: Adopting Orphan Machines
CREATE (adoptingOrphans)-[:ORPHANS_ADOPTED]->(sortingMachines)
CREATE (adoptingOrphans)-[:NO_ORPHANS]->(sortingMachines)
CREATE (adoptingOrphans)-[:ERROR_ADOPTING]->(sortingMachines)

// FROM: Sorting Machines by Age
CREATE (sortingMachines)-[:MACHINES_SORTED]->(calculatingDiff)

// FROM: Calculating Replica Difference
CREATE (calculatingDiff)-[:NEED_SCALE_UP]->(creatingMachines)
CREATE (calculatingDiff)-[:NEED_SCALE_DOWN]->(selectingMachinesToDelete)
CREATE (calculatingDiff)-[:REPLICAS_MATCH]->(calculatingStatus)

// FROM: Creating New Machines
CREATE (creatingMachines)-[:MACHINES_CREATED]->(waitingForCreation)
CREATE (creatingMachines)-[:ERROR_CREATING_MACHINES]->(calculatingStatus)

// FROM: Waiting For Machine Creation
CREATE (waitingForCreation)-[:CREATION_CONFIRMED]->(calculatingStatus)
CREATE (waitingForCreation)-[:CREATION_TIMEOUT]->(calculatingStatus)

// FROM: Selecting Machines to Delete
CREATE (selectingMachinesToDelete)-[:MACHINES_SELECTED]->(deletingMachines)

// FROM: Deleting Excess Machines
CREATE (deletingMachines)-[:MACHINES_DELETED]->(waitingForDeletion)
CREATE (deletingMachines)-[:ERROR_DELETING_MACHINES]->(calculatingStatus)

// FROM: Waiting For Machine Deletion
CREATE (waitingForDeletion)-[:DELETION_CONFIRMED]->(calculatingStatus)
CREATE (waitingForDeletion)-[:DELETION_TIMEOUT]->(calculatingStatus)

// FROM: Calculating MachineSet Status
CREATE (calculatingStatus)-[:STATUS_CALCULATED]->(updatingStatus)

// FROM: Updating MachineSet Status
CREATE (updatingStatus)-[:STATUS_UPDATED]->(checkingMinReadySeconds)
CREATE (updatingStatus)-[:ERROR_UPDATING_STATUS]->(initial)

// FROM: Checking MinReadySeconds
CREATE (checkingMinReadySeconds)-[:NEEDS_REQUEUE_FOR_MIN_READY]->(initial)
CREATE (checkingMinReadySeconds)-[:NO_REQUEUE_NEEDED]->(completed)

// FROM: Terminal States (no outgoing edges)
// - completed
// - notFound
// - deleting
// - paused
