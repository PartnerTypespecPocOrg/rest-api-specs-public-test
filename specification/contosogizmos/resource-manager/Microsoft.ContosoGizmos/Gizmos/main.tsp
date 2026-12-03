import "@typespec/http";
import "@typespec/rest";
import "@typespec/versioning";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "./models.tsp";
import "./routes.tsp";

using TypeSpec.Http;
using TypeSpec.Rest;
using TypeSpec.Versioning;
using Azure.Core;
using Azure.ResourceManager;

/** Microsoft.ContosoGizmos Gizmos Resource Provider management API. */
@armProviderNamespace("Microsoft.ContosoGizmos")
@service(#{ title: "Contoso Gizmos" })
@versioned(Versions)
namespace ContosoGizmos;

/** The available API versions. */
enum Versions {
  /** The 2026-10-01-preview API version. */
  @armCommonTypesVersion(Azure.ResourceManager.CommonTypes.Versions.v6)
  @previewVersion
  v2026_10_01_preview: "2026-10-01-preview",
}

interface Operations extends Azure.ResourceManager.Operations {}
