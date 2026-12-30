# Guide loading measurements for #54

Measured in Chrome at 375 × 812 using production builds of `86e99eb` and the #54 frontend against the same local Supabase database with migrations through `20261229010000`. The local study permit guide had six steps and nine checklist items.

Use a fresh guest session in Serbian Latin with the service worker disabled. After the catalog loads, open the first student residence permit guide, open its first step, dismiss it, open Documents, return to the roadmap and go back to the catalog. Repeat within five minutes without reloading the page.

| Action | Before requests | Before bytes | After requests | After bytes |
| --- | ---: | ---: | ---: | ---: |
| Open guide | 1 | 16,850 | 1 | 1,970 |
| Open first step including linked documents | 2 | 5,621 | 3 | 9,449 |
| Open checklist | 1 | 17,082 | 1 | 17,082 |
| Return to roadmap and catalog | 1 | 16,850 | 0 | 0 |
| Repeat all actions | 5 | 56,403 | 0 | 0 |
| **Total** | **10** | **112,806** | **5** | **28,501** |

Counts include completed Supabase REST requests for guide content. Bytes are Chrome DevTools Protocol `Network.loadingFinished.encodedDataLength`. The initial catalog request (3,480 bytes in both builds), static assets and CORS preflight are excluded. Signed-in progress requests were tested separately.

The first step now has its own detail request. Previously the overview included full instructions for every step. The new overview transfers less data, and repeated views reuse public content for five minutes.
