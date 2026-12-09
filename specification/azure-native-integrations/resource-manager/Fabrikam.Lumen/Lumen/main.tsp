import "@typespec/http";
import "@typespec/rest";
import "@typespec/versioning";
import "@azure-tools/typespec-azure-core";
import "@azure-tools/typespec-azure-resource-manager";
import "@azure-tools/typespec-liftr-base";
import "./client.tsp";

using TypeSpec.Http;
using TypeSpec.Rest;
using TypeSpec.Versioning;
using Azure.Core;
using Azure.ResourceManager;
using LiftrBase;

/* Fabrikam.Lumen Resource Provider management API. */
#suppress "@azure-tools/typespec-azure-core/casing-style" "Fabrikam.Lumen is the established product name"
@armProviderNamespace
@service(#{ title: "Fabrikam.Lumen management service" })
@versioned(Fabrikam.Lumen.Versions)
namespace Fabrikam.Lumen {
  interface Operations extends Azure.ResourceManager.Operations {}

  /** The available API versions. */
  enum Versions {
    /** 2026-12-08-preview version */
    @armCommonTypesVersion(Azure.ResourceManager.CommonTypes.Versions.v5)
    @useDependency(LiftrBase.Versions.v3_preview)
    v2026_12_08_preview: "2026-12-08-preview",
  }

  @doc("Partner's specific Properties")
  model PartnerProperties {
    /** The name of the Lumen workspace application. */
    @pattern("^[a-zA-Z0-9][a-zA-Z0-9_\\-.: ]*$")
    @minLength(2)
    @maxLength(40)
    application: string;
  }

  /** These properties will be sent to your endpoints registered with the Azure Native Integration platform during CRUD on resource.
   * BaseResourceProperties contains the Marketplace and user details properties. */
  @doc("Properties specific to Workspace")
  model WorkspaceProperties is BaseResourceProperties {
    @doc("partner properties")
    partnerProperties: PartnerProperties;

    @doc("Single sign-on properties")
    singleSignOnProperties?: SingleSignOnPropertiesV2;
  }

  model WorkspaceResource
    is Azure.ResourceManager.TrackedResource<WorkspaceProperties> {
    @key("workspacename")
    @pattern("^[a-zA-Z0-9][a-zA-Z0-9_\\-.: ]*$")
    @segment("workspaces")
    @minLength(1)
    @maxLength(50)
    @doc("Name of the Workspace resource")
    @path
    name: string;

    ...Azure.ResourceManager.ManagedServiceIdentityProperty;
  }

  /**
   * The type used for update operations of the Workspace Resource.
   */
  model WorkspaceResourceUpdate {
    ...Azure.ResourceManager.Foundations.ArmTagsProperty;

    /** Updatable managed service identity */
    ...Azure.ResourceManager.ManagedServiceIdentityProperty;
  }

  /** SaaS-related data properties */
  #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
  model SaaSData {
    /**
     * SaaS resource id
     */
    #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
    saaSResourceId?: string;
  }

  /**
   * SaaS guid and publisher ID for Activate and Validate SaaS Resource
   */
  #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
  model ActivateSaaSParameterRequest {
    /**
     * SaaS guid for Activate and Validate SaaS Resource
     */
    saasGuid: string;

    /**
     * Publisher Id for the resource
     */
    publisherId?: string;
  }

  /**
   * Marketplace SaaS resource details.
   */
  #suppress "@azure-tools/typespec-azure-core/composition-over-inheritance" "Standard SaaS response shape extends the ARM proxy resource envelope"
  #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
  model SaaSResourceDetailsResponse
    extends Azure.ResourceManager.CommonTypes.ProxyResource {
    /**
     * Id of the Marketplace SaaS Resource
     */
    saasId?: string;
  }

  /**
   * Response of get latest linked SaaS resource operation
   */
  #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
  model LatestLinkedSaaSResponse {
    /**
     * SaaS resource id
     */
    #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
    saaSResourceId?: string;

    /**
     * Flag indicating if the SaaS resource is hidden
     */
    isHiddenSaaS?: boolean;
  }

  @armResourceOperations
  interface Workspaces {
    get is ArmResourceRead<WorkspaceResource>;
    createOrUpdate is ArmResourceCreateOrReplaceAsync<WorkspaceResource>;
    @patch(#{ implicitOptionality: true })
    update is ArmCustomPatchAsync<WorkspaceResource, WorkspaceResourceUpdate>;
    delete is ArmResourceDeleteWithoutOkAsync<WorkspaceResource>;
    @list
    listByResourceGroup is ArmResourceListByParent<WorkspaceResource>;
    @list
    listBySubscription is ArmListBySubscription<WorkspaceResource>;
    /**
     * Links a new SaaS to the Fabrikam.Lumen organization of the underlying monitor.
     */
    @summary("Links a new SaaS to the Fabrikam.Lumen organization of the underlying monitor.")
    @Azure.Core.useFinalStateVia("azure-async-operation")
    linkSaaS is ArmResourceActionAsync<
      WorkspaceResource,
      SaaSData,
      ArmResponse<WorkspaceResource>,
      LroHeaders = ArmCombinedLroHeaders<FinalResult = WorkspaceResource> &
        Azure.Core.Foundations.RetryAfterHeader
    >;

    /**
     * Returns the latest SaaS linked to the organization of the underlying monitor.
     */
    latestLinkedSaaS is ArmResourceActionSync<
      WorkspaceResource,
      void,
      ArmResponse<LatestLinkedSaaSResponse>
    >;
  }

  #suppress "@azure-tools/typespec-azure-resource-manager/arm-resource-interface-requires-decorator" "Subscription-level SaaS activation operation"
  #suppress "@azure-tools/typespec-azure-core/casing-style" "SaaS is the standard abbreviation for Software as a Service"
  interface SaaSOperationGroup {
    /**
     * Resolve the token to get the SaaS resource ID and activate the SaaS resource
     */
    @autoRoute
    @action("activateSaaS")
    activateResource is ArmProviderActionAsync<
      Request = ActivateSaaSParameterRequest,
      Response = SaaSResourceDetailsResponse,
      Scope = SubscriptionActionScope,
      Parameters = {}
    >;
  }
}
