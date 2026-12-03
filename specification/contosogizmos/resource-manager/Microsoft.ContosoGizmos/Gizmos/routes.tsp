import "@typespec/rest";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "./models.tsp";

using TypeSpec.Rest;
using Azure.ResourceManager;

namespace ContosoGizmos;

@armResourceOperations
interface Gizmos {
  /** Get a gizmo. */
  get is ArmResourceRead<Gizmo>;

  /** Create or update a gizmo. */
  createOrUpdate is ArmResourceCreateOrReplaceAsync<Gizmo>;

  /** Update a gizmo. */
  update is ArmResourcePatchSync<Gizmo, GizmoProperties>;

  /** Delete a gizmo. */
  delete is ArmResourceDeleteWithoutOkAsync<Gizmo>;

  /** List gizmos in a resource group. */
  listByResourceGroup is ArmResourceListByParent<Gizmo>;

  /** List gizmos in a subscription. */
  listBySubscription is ArmListBySubscription<Gizmo>;
}
