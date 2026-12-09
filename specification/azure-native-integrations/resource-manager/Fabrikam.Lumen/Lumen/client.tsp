import "./main.tsp";
import "@azure-tools/typespec-client-generator-core";

using Azure.ClientGenerator.Core;
using Fabrikam.Lumen;

// csharp
@@clientName(
  ActivateSaaSParameterRequest,
  "ActivateSaaSParameterContent",
  "csharp"
);
@@clientName(
  SaaSResourceDetailsResponse,
  "SaaSResourceDetailsResult",
  "csharp"
);
@@clientName(LatestLinkedSaaSResponse, "LatestLinkedSaaSResult", "csharp");
