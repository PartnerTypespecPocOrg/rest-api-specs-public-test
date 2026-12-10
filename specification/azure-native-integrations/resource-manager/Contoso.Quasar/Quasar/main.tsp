import "@typespec/rest";
import "@typespec/versioning";
import "@azure-tools/typespec-autorest";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "./client.tsp";

using TypeSpec.Versioning;
using Azure.Core;
using Azure.ResourceManager;

/** The Quasar management API. */
@armProviderNamespace
@service(#{ title: "Quasar" })
@versioned(Versions)
namespace Contoso.Quasar;

/** The Quasar management API versions. */
enum Versions {
  /** The first preview of the Quasar management API. */
  @armCommonTypesVersion(Azure.ResourceManager.CommonTypes.Versions.v6)
  @previewVersion
  v2026_12_10_preview: "2026-12-10-preview",
}

/** Resource provider operations. */
interface Operations extends Azure.ResourceManager.Operations {}

/** Storage linked to an existing Marketplace SaaS subscription. */
model QuasarStorage is TrackedResource<
  QuasarStorageProperties,
  PropertiesOptional = false
> {
  ...ResourceNameParameter<QuasarStorage>;
}

/** Properties of a Quasar storage resource. */
model QuasarStorageProperties {
  /** Storage capacity in gibibytes (GiB). */
  @minValue(1)
  capacity: int64;

  /** The existing Marketplace SaaS subscription linked to this storage resource. */
  @visibility(Lifecycle.Create, Lifecycle.Read)
  marketplace: QuasarMarketplaceLink;

  /** The provisioning state of the storage resource. */
  @visibility(Lifecycle.Read)
  provisioningState?: ResourceProvisioningState;
}

/** A link to an existing Quasar Marketplace SaaS subscription. */
model QuasarMarketplaceLink {
  /** The ARM resource ID of the existing Marketplace SaaS subscription. */
  saasResourceId: armResourceIdentifier<[
    {
      type: "Microsoft.SaaS/resources";
    }
  ]>;
}

/** The ARM tags to update on a Quasar storage resource. */
model QuasarStoragePatch
  is Azure.ResourceManager.Foundations.TagsUpdateModel<QuasarStorage>;

/** Management operations for Quasar storage resources. */
@armResourceOperations
interface QuasarStorages {
  /** Get a Quasar storage resource. */
  get is ArmResourceRead<QuasarStorage>;

  /** Create or replace a Quasar storage resource linked to an existing Marketplace SaaS subscription. Does not purchase a subscription. */
  createOrUpdate is ArmResourceCreateOrReplaceAsync<QuasarStorage>;

  /** Update the ARM tags on a Quasar storage resource. */
  update is ArmCustomPatchSync<QuasarStorage, QuasarStoragePatch>;

  /** Delete a Quasar storage resource and unlink it without canceling the Marketplace SaaS subscription. */
  delete is ArmResourceDeleteWithoutOkAsync<
    QuasarStorage,
    LroHeaders = ArmCombinedLroHeaders<FinalResult = void> &
      Azure.Core.Foundations.RetryAfterHeader
  >;

  /** List Quasar storage resources in a resource group. */
  listByResourceGroup is ArmResourceListByParent<QuasarStorage>;

  /** List Quasar storage resources in an Azure subscription. */
  listBySubscription is ArmListBySubscription<QuasarStorage>;
}
