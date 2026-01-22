// ============================================================================
// Generated from: machine-api-operator repository
// Git SHA: 709f4c31caae6ea3a321b4d45bfe37319053bd84
// Git Short: 709f4c31c
// Commit: 2025-02-27 20:05:26 +0000 Merge pull request #1335 from theobarberbany/update-gcp-permissions
// ============================================================================

//
// Structure:
// - Nodes: States (what the controller is doing)
// - Edges: Events/Inputs/Conditions (what triggers the transition)
// - label: Short display name for graph visualization
// - name: Full descriptive name
// - description: Detailed explanation

// ============================================================================
// CREATE ALL STATES
// ============================================================================

// Entry and validation states
CREATE (empty:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Initial",
  name: "Machine Created",
  description: "Machine resource created, entering first reconciliation",
  line: 399
})

CREATE (validating:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Validating",
  name: "Validating Machine Spec",
  description: "Checking cluster ID label and providerSpec are set",
  line: 220
})

CREATE (checkingPause:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Pause",
  name: "Checking Pause Status",
  description: "Checking if AuthoritativeAPI requires pausing reconciliation",
  line: 179
})

CREATE (paused:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Paused",
  name: "Machine Paused",
  description: "Controller paused - AuthoritativeAPI is not MachineAPI",
  line: 186,
  terminal: true
})

CREATE (checkingFinalizer:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Finalizer",
  name: "Checking Finalizer Present",
  description: "Checking if machine.openshift.io finalizer is present",
  line: 229
})

CREATE (addingFinalizer:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Add Finalizer",
  name: "Adding Finalizer to Machine",
  description: "Adding machine.openshift.io finalizer for cleanup protection",
  line: 233
})

// Deletion and phase check states
CREATE (checkingDeletion:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Deletion",
  name: "Checking Deletion Request",
  description: "Checking if DeletionTimestamp is set on machine",
  line: 247
})

CREATE (checkingFailed:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Failed Phase",
  name: "Checking If Machine Failed",
  description: "Checking if machine is already in Failed phase",
  line: 650
})

// Instance lifecycle states
CREATE (checkingInstanceExists:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Cloud Instance",
  name: "Checking Cloud Instance Exists",
  description: "Calling actuator.Exists() to check if cloud instance exists",
  line: 322
})

CREATE (checkingProvisioned:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Provisioned",
  name: "Checking Machine Provisioned Status",
  description: "Checking if machine has providerID or addresses set",
  line: 642
})

CREATE (creatingInstance:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Create Cloud Instance",
  name: "Creating Cloud Instance",
  description: "Calling actuator.Create() to create cloud instance",
  line: 408
})

CREATE (provisioning:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Provisioning",
  name: "Machine Provisioning",
  description: "Waiting for cloud instance creation to complete",
  phase: "Provisioning",
  line: 401
})

CREATE (updatingInstance:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Update Cloud Instance",
  name: "Updating Cloud Instance",
  description: "Calling actuator.Update() for idempotent cloud instance sync",
  line: 341
})

CREATE (checkingNode:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check Node Link",
  name: "Checking Node Association",
  description: "Checking if Kubernetes node is linked via NodeRef",
  line: 646
})

CREATE (provisioned:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Provisioned",
  name: "Machine Provisioned",
  description: "Instance exists with addresses, waiting for node link",
  phase: "Provisioned",
  line: 365
})

CREATE (running:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Running",
  name: "Machine Running",
  description: "Instance exists and Kubernetes node is linked",
  phase: "Running",
  line: 372
})

// Deletion flow states
CREATE (deleting:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Deleting",
  name: "Machine Deleting",
  description: "Starting machine deletion process",
  phase: "Deleting",
  line: 248
})

CREATE (waitingForDrain:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Wait Drain",
  name: "Waiting For Node Drain",
  description: "Waiting for drain controller to set MachineDrained condition",
  line: 260
})

CREATE (checkingPreTermHook:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Check PreTerm Hook",
  name: "Checking PreTerminate Hook",
  description: "Checking if PreTerminate lifecycle hooks are blocking deletion",
  line: 269
})

CREATE (deletingInstance:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Delete Cloud Instance",
  name: "Deleting Cloud Instance",
  description: "Calling actuator.Delete() to delete cloud instance",
  line: 274
})

CREATE (checkingInstanceGone:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Verify Cloud Instance Deleted",
  name: "Verifying Cloud Instance Deletion",
  description: "Calling actuator.Exists() to verify cloud instance is deleted",
  line: 287
})

CREATE (deletingNode:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Delete Node",
  name: "Deleting Kubernetes Node",
  description: "Deleting associated Kubernetes Node object",
  line: 300
})

CREATE (removingFinalizer:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Remove Finalizer",
  name: "Removing Finalizer from Machine",
  description: "Removing finalizer to allow garbage collection",
  line: 307
})

// Terminal states
CREATE (failed:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Failed",
  name: "Machine Failed",
  description: "Terminal error state - manual intervention required",
  phase: "Failed",
  line: 318,
  terminal: true
})

CREATE (deleted:State {
  controller: "machine_controller",
  git_sha: "709f4c31c",
  label: "Deleted",
  name: "Machine Deleted",
  description: "Machine successfully removed from cluster",
  line: 314,
  terminal: true
})

// ============================================================================
// CREATE TRANSITIONS - Each state shows its outgoing transitions
// ============================================================================

// FROM: Initial (Machine Created)
CREATE (empty)-[:RECONCILE_STARTED]->(validating)

// FROM: Validating Machine Spec
CREATE (validating)-[:VALIDATION_PASSED]->(checkingPause)
CREATE (validating)-[:VALIDATION_FAILED]->(empty)

// FROM: Checking Pause Status
CREATE (checkingPause)-[:IS_PAUSED]->(paused)
CREATE (checkingPause)-[:NOT_PAUSED]->(checkingFinalizer)

// FROM: Paused (terminal - self-loop)
CREATE (paused)-[:STILL_PAUSED]->(paused)

// FROM: Checking Finalizer Present
CREATE (checkingFinalizer)-[:FINALIZER_MISSING]->(addingFinalizer)
CREATE (checkingFinalizer)-[:FINALIZER_PRESENT]->(checkingDeletion)

// FROM: Adding Finalizer to Machine
CREATE (addingFinalizer)-[:FINALIZER_ADDED]->(empty)

// FROM: Checking Deletion Request
CREATE (checkingDeletion)-[:DELETION_TIMESTAMP_SET]->(deleting)
CREATE (checkingDeletion)-[:NO_DELETION_TIMESTAMP]->(checkingFailed)

// FROM: Checking If Machine Failed
CREATE (checkingFailed)-[:MACHINE_IS_FAILED]->(failed)
CREATE (checkingFailed)-[:MACHINE_NOT_FAILED]->(checkingInstanceExists)

// FROM: Checking Cloud Instance Exists
CREATE (checkingInstanceExists)-[:CLOUD_INSTANCE_EXISTS]->(updatingInstance)
CREATE (checkingInstanceExists)-[:CLOUD_INSTANCE_NOT_EXISTS]->(checkingProvisioned)

// FROM: Checking Machine Provisioned Status
CREATE (checkingProvisioned)-[:NEVER_PROVISIONED]->(creatingInstance)
CREATE (checkingProvisioned)-[:WAS_PROVISIONED_BUT_CLOUD_INSTANCE_GONE]->(failed)
CREATE (checkingProvisioned)-[:NOT_PROVISIONED_YET]->(provisioning)
CREATE (checkingProvisioned)-[:NOW_PROVISIONED]->(checkingNode)

// FROM: Creating Cloud Instance
CREATE (creatingInstance)-[:CREATE_SUCCESS]->(provisioning)
CREATE (creatingInstance)-[:CREATE_ERROR]->(provisioning)
CREATE (creatingInstance)-[:INVALID_CONFIGURATION]->(failed)

// FROM: Machine Provisioning
CREATE (provisioning)-[:RECONCILE_TRIGGERED]->(checkingInstanceExists)
CREATE (provisioning)-[:DELETE_REQUESTED]->(deleting)

// FROM: Updating Cloud Instance
CREATE (updatingInstance)-[:UPDATE_SUCCESS]->(checkingProvisioned)
CREATE (updatingInstance)-[:UPDATE_ERROR]->(running)

// FROM: Checking Node Association
CREATE (checkingNode)-[:NODE_LINKED]->(running)
CREATE (checkingNode)-[:NO_NODE_YET]->(provisioned)

// FROM: Machine Provisioned
CREATE (provisioned)-[:RECONCILE_TRIGGERED]->(checkingInstanceExists)
CREATE (provisioned)-[:DELETE_REQUESTED]->(deleting)

// FROM: Machine Running
CREATE (running)-[:RECONCILE_TRIGGERED]->(checkingInstanceExists)
CREATE (running)-[:DELETE_REQUESTED]->(deleting)

// FROM: Machine Deleting
CREATE (deleting)-[:START_DRAIN_CHECK]->(waitingForDrain)

// FROM: Waiting For Node Drain
CREATE (waitingForDrain)-[:NOT_DRAINED]->(deleting)
CREATE (waitingForDrain)-[:DRAINED]->(checkingPreTermHook)

// FROM: Checking PreTerminate Hook
CREATE (checkingPreTermHook)-[:HOOK_PRESENT]->(deleting)
CREATE (checkingPreTermHook)-[:NO_HOOK]->(deletingInstance)

// FROM: Deleting Cloud Instance
CREATE (deletingInstance)-[:DELETE_SUCCESS]->(checkingInstanceGone)
CREATE (deletingInstance)-[:DELETE_ERROR]->(deleting)
CREATE (deletingInstance)-[:CLOUD_INSTANCE_NEVER_EXISTED]->(checkingInstanceGone)

// FROM: Verifying Cloud Instance Deletion
CREATE (checkingInstanceGone)-[:CLOUD_INSTANCE_STILL_EXISTS]->(deleting)
CREATE (checkingInstanceGone)-[:CLOUD_INSTANCE_GONE]->(deletingNode)

// FROM: Deleting Kubernetes Node
CREATE (deletingNode)-[:NODE_DELETED]->(removingFinalizer)
CREATE (deletingNode)-[:NODE_NOT_FOUND]->(removingFinalizer)

// FROM: Removing Finalizer from Machine
CREATE (removingFinalizer)-[:FINALIZER_REMOVED]->(deleted)

// FROM: Failed (terminal - self-loop)
CREATE (failed)-[:STILL_FAILED]->(failed)

// FROM: Deleted (terminal - no outgoing edges)
