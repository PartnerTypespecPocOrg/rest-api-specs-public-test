import "@typespec/rest";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";

using TypeSpec.Rest;
using Azure.Core;
using Azure.ResourceManager;

namespace ContosoGizmos;

/** A gizmo resource managed by Contoso. */
model Gizmo is TrackedResource<GizmoProperties> {
  ...ResourceNameParameter<
    Resource = Gizmo,
    KeyName = "gizmoName",
    SegmentName = "gizmos",
    NamePattern = "^[a-zA-Z0-9][a-zA-Z0-9-]{2,62}$"
  >;
}

/** The properties of a Contoso gizmo. */
model GizmoProperties {
  /** The friendly name shown to users in the Azure portal. */
  displayName: string;

  /** The provisioned capacity of the gizmo. */
  @minValue(2)
  @maxValue(100)
  capacity: int32;

  /** The provisioning state of the gizmo. */
  @visibility(Lifecycle.Read)
  provisioningState?: ProvisioningState;
}

/** The provisioning state of a gizmo. */
@lroStatus
union ProvisioningState {
  ResourceProvisioningState,

  /** The gizmo is being provisioned. */
  Provisioning: "Provisioning",

  /** The gizmo is being updated. */
  Updating: "Updating",

  /** The gizmo is being deleted. */
  Deleting: "Deleting",

  /** The request was accepted. */
  Accepted: "Accepted",

  string,
}
