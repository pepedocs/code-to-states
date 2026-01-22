// ============================================================================
// Generated from: machine-api-operator repository
// Git SHA: 709f4c31caae6ea3a321b4d45bfe37319053bd84
// Git Short: 709f4c31c
// Commit: 2025-02-27 20:05:26 +0000 Merge pull request #1335 from theobarberbany/update-gcp-permissions
// ============================================================================

//
// Purpose: Links Kubernetes Nodes to Machine resources by matching ProviderID or IP
// Sets NodeRef on Machine and propagates Machine labels/annotations/taints to Node
//
// Structure:
// - Nodes: States (what the controller is doing)
// - Edges: Events/Inputs/Conditions (what triggers the transition)

// ============================================================================
// CREATE ALL STATES
// ============================================================================

// Entry states
CREATE (initial:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Initial",
  name: "Node Event Received",
  description: "Reconcile triggered by Node or Machine event",
  line: 190
})

CREATE (fetchingNode:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Fetch Node",
  name: "Fetching Node Resource",
  description: "Retrieving Node from cluster",
  line: 194
})

// Node lookup states
CREATE (findingMachineByProvider:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Find by ProviderID",
  name: "Finding Machine by ProviderID",
  description: "Looking up Machine using Node's ProviderID",
  line: 338
})

CREATE (findingMachineByIP:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Find by IP",
  name: "Finding Machine by Internal IP",
  description: "Fallback: Looking up Machine using Node's internal IP",
  line: 346
})

// NodeRef update states
CREATE (updatingNodeRef:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Update NodeRef",
  name: "Updating Machine NodeRef",
  description: "Setting Machine.Status.NodeRef to link Machine to Node",
  line: 219
})

CREATE (checkingNodeDeletion:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Check Node Deletion",
  name: "Checking If Node Being Deleted",
  description: "Checking if Node has DeletionTimestamp set",
  line: 223
})

// Node update states
CREATE (copyingAnnotations:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Copy Annotations",
  name: "Copying Machine Annotations to Node",
  description: "Propagating Machine.Spec.Annotations to Node",
  line: 228
})

CREATE (copyingLabels:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Copy Labels",
  name: "Copying Machine Labels to Node",
  description: "Propagating Machine.Spec.Labels to Node",
  line: 238
})

CREATE (addingTaints:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Add Taints",
  name: "Adding Machine Taints to Node",
  description: "Propagating Machine.Spec.Taints to Node",
  line: 247
})

CREATE (checkingNodeChanged:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Check Changes",
  name: "Checking If Node Changed",
  description: "Comparing original Node with modified Node",
  line: 249
})

CREATE (updatingNode:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Update Node",
  name: "Updating Node Resource",
  description: "Persisting Node annotations, labels, and taints",
  line: 251
})

// Terminal states
CREATE (completed:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Completed",
  name: "Reconciliation Completed",
  description: "Node and Machine successfully linked and synced",
  line: 256,
  terminal: true
})

CREATE (notFound:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Node Not Found",
  name: "Node Not Found",
  description: "Node deleted or doesn't exist",
  line: 201,
  terminal: true
})

CREATE (machineNotFound:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Machine Not Found",
  name: "No Matching Machine",
  description: "No Machine found matching Node's ProviderID or IP",
  line: 216,
  terminal: true
})

CREATE (nodeDeleting:State {
  controller: "nodelink_controller",
  git_sha: "709f4c31c",
  label: "Node Deleting",
  name: "Node Being Deleted",
  description: "Node has DeletionTimestamp, skipping updates",
  line: 225,
  terminal: true
})

// ============================================================================
// CREATE TRANSITIONS
// ============================================================================

// FROM: Initial (Node Event Received)
CREATE (initial)-[:RECONCILE_STARTED]->(fetchingNode)

// FROM: Fetching Node Resource
CREATE (fetchingNode)-[:NODE_FOUND]->(findingMachineByProvider)
CREATE (fetchingNode)-[:NODE_NOT_FOUND]->(notFound)
CREATE (fetchingNode)-[:ERROR_FETCHING_NODE]->(initial)

// FROM: Finding Machine by ProviderID
CREATE (findingMachineByProvider)-[:MACHINE_FOUND_BY_PROVIDER_ID]->(updatingNodeRef)
CREATE (findingMachineByProvider)-[:NO_PROVIDER_ID_ON_NODE]->(findingMachineByIP)
CREATE (findingMachineByProvider)-[:MACHINE_NOT_FOUND_BY_PROVIDER_ID]->(findingMachineByIP)
CREATE (findingMachineByProvider)-[:ERROR_LOOKING_UP_MACHINE]->(initial)

// FROM: Finding Machine by Internal IP
CREATE (findingMachineByIP)-[:MACHINE_FOUND_BY_IP]->(updatingNodeRef)
CREATE (findingMachineByIP)-[:NO_INTERNAL_IP_ON_NODE]->(machineNotFound)
CREATE (findingMachineByIP)-[:MACHINE_NOT_FOUND_BY_IP]->(machineNotFound)
CREATE (findingMachineByIP)-[:ERROR_LOOKING_UP_MACHINE]->(initial)

// FROM: Updating Machine NodeRef
CREATE (updatingNodeRef)-[:NODE_REF_UPDATED]->(checkingNodeDeletion)
CREATE (updatingNodeRef)-[:NODE_REF_UNCHANGED]->(checkingNodeDeletion)
CREATE (updatingNodeRef)-[:ERROR_UPDATING_NODE_REF]->(initial)

// FROM: Checking If Node Being Deleted
CREATE (checkingNodeDeletion)-[:NODE_DELETING]->(nodeDeleting)
CREATE (checkingNodeDeletion)-[:NODE_NOT_DELETING]->(copyingAnnotations)

// FROM: Copying Machine Annotations to Node
CREATE (copyingAnnotations)-[:ANNOTATIONS_COPIED]->(copyingLabels)

// FROM: Copying Machine Labels to Node
CREATE (copyingLabels)-[:LABELS_COPIED]->(addingTaints)

// FROM: Adding Machine Taints to Node
CREATE (addingTaints)-[:TAINTS_ADDED]->(checkingNodeChanged)

// FROM: Checking If Node Changed
CREATE (checkingNodeChanged)-[:NODE_CHANGED]->(updatingNode)
CREATE (checkingNodeChanged)-[:NODE_UNCHANGED]->(completed)

// FROM: Updating Node Resource
CREATE (updatingNode)-[:NODE_UPDATED]->(completed)
CREATE (updatingNode)-[:ERROR_UPDATING_NODE]->(initial)

// FROM: Terminal States (no outgoing edges)
// - completed
// - notFound
// - machineNotFound
// - nodeDeleting
