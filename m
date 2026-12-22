Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932244;
	b=0D3TonAGSYnr6lYyXVpMe1+gZlfNXNioLFv0ZSjQ+mWhK39ZCwpFrmKYoTcTav5hny3x
	 FcL69BNQD+TtHqfcwsOSp4NB9EgymNFVG2REgYX7LtXhRt/5jLjUW1fG99w0fZJm5hQs7
	 kUxD/+sdRxC5O1fNDiqkLL1LPP6Aqw0A/aXXTGqVqDl6yYvwA4o2UPJ0FXHx37WEv9UnF
	 yZqkYEJXV8mgpV8kAM2EOfTAUrqq9icMfas4hBLQwLRHaGIU/d37TBkeHwQMvlhp/f7Gl
	 4t/8G3AyQ0znN2dXLlZBMjz+eTIyaUB76lZfRdk3A7dtgonFDkTtJ53We3JIVfaT8NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932244;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Xo8XAjacsM1YDVmCEareJDUtZ6UnLP7hNhZsMPd3O/o=;
	b=Of/QiUPqVFV8yHEtMBmK4plEQRKQ96FxiAEY+uBgI40PX/3b+SV8hYodGsvQDApmYQJF
	 9V5ETD+2g5yIKE1mw++/et/BlTiZQqezx0l9PA4XCwbZi8TB4IwNkv3KLfE6BgraKZj6V
	 MIDWAACcowkSExX4gem5VfNhn/UUYZColcx55yjakWSnmopyi7YnexXO3eTwfpLdiFxys
	 k1OlfoudRGSe89VBCAHf8ROJ7pfkY4ScE0+olkvJE1+ra8kkHwQgTsy8Z2yWEzPD1ynK8
	 u230UnODrQsjzfzUgV9mRWqs/bpoJb6UwpMT+5ETWBDRhLPQC5B4eSZ+mKifpnv4QCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2103.outbound.protection.partner.outlook.cn [139.219.17.103])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7AA606A338;
	Tue, 22 Dec 2026 09:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7AA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=i96KXuomtemZ/sRVBCVjn2un5SeJQ0aXPhE93CmkFxswRe4lcGEYKT4Q+PgpAUV+yLWx2GqEUBdOpr8JMK6OTT6R6HFnx4yfNKCZeT4PbCOWw8ndwAmKnC+RUYUC2+W9Tlm1hWjvSREeUjPIKRH2hmRq6m9/wawHqFUThQtbHGJkn9Bt6iQliA6QyC57vIT80icxRJGcLJKU/Us/xPINiY2cujJlCkSF0F24QuebnB+uOdtZT2NOFNHeO16FaOEb7Zm9nKGU9CC5g6ZagpiT5EdEWf/47t0bLuiOKdQetQiHsq2kEMmC4F5IH+4LNxYc1+RuQr6MfqDhg2p0S58bmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xo8XAjacsM1YDVmCEareJDUtZ6UnLP7hNhZsMPd3O/o=;
 b=nXX7Pg1mjP5zlUXng2Zd0Uq70Xz+wMhVHIouPGpc9eKvh7FnJc19axAkxWSXqMlsgyiOYnyqY+c5x5LaSis2IBJHcNYn3NucwzLUsViZSAlMRooZTT4M8Ct7tRrbO7LPYqLiajQy8LG5x7OUGR0YKryrEXZIhQjzGV52eEeQuZP87zjNSTpbFrDreXzS6bN6CiN0OdTlvuKlgb1SO1yGAWa6oGckkdd1ylDqkhgPNGQHqJz+K1o4Pa+N7k5D+I+BPUU6s6Cwj4RlXhnY4Nh0/VWlEiEsGS9mAriJtszZ/CIUdRzYlf/K7Z814MIzAjxRmikwrQ+tOolfj2mXvB0VZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0546.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 09:37:12 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 22 Dec 2026 09:37:12 +0000
From: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Markus Elfring <Markus.Elfring@web.de>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
Subject: [PATCH v4 1/2] dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
Date: Tue, 22 Dec 2026 17:37:03 +0800
Message-Id: <20261222093704.2513-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222093704.2513-1-lianfeng.ouyang@starfivetech.com>
References: <20261222093704.2513-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::12) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0546:EE_
X-MS-Office365-Filtering-Correlation-Id: f24c485d-401c-41e9-c395-08df600f2821
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|52116014|7416014|56012099006|5023799004|3023799007|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	R+oc0RZVrTP9XEocXDz4UMJ8tIWMLCbJWmMx60uy3DGQJW+I/pPX4yyokSKWGLBpnGvQYUK64tzeJCYHh4MZljUWVSpwit3pG3jTs9M75awZLP/lfCYGCcMPaYCxrJv4AcyI1yyuys47krBBM9GXZ8NmRoQMYTKYRgNxQAG8n4cO7RtndaMSPnfvCrZDzqVD86mqN3sQ7q9zfUIoBsquNzCN/pjHmtBgLvZmMOyLO5dKZrhMNfcU6vkbBwi6FN8EscaZxFiodo1+lZ+0fZtRDworS91nDR90+Fu6z+bBRqiMcE51roHtmfFTy1RbpRwebx1vaHAGMt/n+1BUZ5I71p02vBpieBdqm7zz6SVUV3d/3/VzItw2kYRSXp6FeqVK6bqqesDp8AM/2XK16IeJta/ka/gqSN9eBWADfrH9ZHeae2uBbfyVL70FdZ4rUMqxS4Qk+tYM284ftn0xP5KEhK2suB4a6tJQKfUq/7REX0f4cM3oSsWugb+jvjcI0y+VuqlxlOu8Nz5qWC53JSE4DH881pb+7UUMgZpocVeB0khyaXZ4iz2/5fKevq85hMT4
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(52116014)(7416014)(56012099006)(5023799004)(3023799007)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4gIt7jNpbT1wod2KwSCp16mugtWQb4GpWuavs+BznIH/HfOE4NnU1ypmU9++?=
 =?us-ascii?Q?hnMC1xDfN7OatIz3RbWuUczs/dcFTXKYt+kGzhIKsyyQ9EEs6kgf4Mv+fKKi?=
 =?us-ascii?Q?4UczvWpcxdOs7PCgTKSSORweg4OpO9YF1wTejesaseL5jY1OnaoRGOkO69zI?=
 =?us-ascii?Q?U6VxJfWc2/3oeahcDCDQK3Xr6ANW6tSzcLoVKE370BgSHk1wMYSHwXgtFcK8?=
 =?us-ascii?Q?PCiTSbhwoILofap6QNCb9rv7fqjD2LEovnPDUCEOm7PG6/zIifmYHlns0rWm?=
 =?us-ascii?Q?eqwmy5gPfA1nL0UeSkHqaeCWy2pN1pKtGchq8Kt3x/dz4I4hmaDTEm8insZG?=
 =?us-ascii?Q?r3Wo6vMGBkK8cnOjQMF2tH+oiO96kHd26YRD+1J/RlwG43sdUswKoj9amRE7?=
 =?us-ascii?Q?l3Asl4zprcHUwjIko0CQAA3u+Wvdpk8rKB2TaIh/coQMSOwAK0c7Lc/C9gRF?=
 =?us-ascii?Q?SaFa87ZeDwlOs3rEyUS/PfOS9C14Vn9jUAq+bE2zGLrjmFmkvWk1DscCP7gp?=
 =?us-ascii?Q?YF0EM+SBmpKzKP84HOVUwjjmcTKxu7bmFt/OArgMZIV287j1hUqM/MxNm7JN?=
 =?us-ascii?Q?jM1sO/74FYqN3bVNu7f3tES91uTpMASyTaoY3S99l5fgGL/7Dqt8ZVjD/28l?=
 =?us-ascii?Q?byf7yBWIr61k8fqyLIt+Wg89cIvnWasaVsH/oDbtHZN48jyFWYMuOp8FA6dF?=
 =?us-ascii?Q?T0QqVKRLkHFBHdiLwE8f/DmXmRmz1O1fLB/5DLP8dGE7a7CeIS3l04XSU0TD?=
 =?us-ascii?Q?g7fVI1mvBjPauHMJNDoDJNLTveGOmW8KssyVooMT+pd7Anwd3IHNqbwhE8sX?=
 =?us-ascii?Q?Cwrk9ze3vVIY5oVxbF2uD030LvAdwIhlvycS9hCG4YEV4cMKuwvVVMCZyFZn?=
 =?us-ascii?Q?/sONHJes58IXFCSgC5QrnS03gl/G1hEJ71lAsPBk61FERo52JnvzTlmt1I7V?=
 =?us-ascii?Q?NLttggEJCgV0XEamLzhpK8uVKkV/zoPGeQLStRZIueWyRWxYIkCugA8orvLO?=
 =?us-ascii?Q?8S25JQS7H+xGCsJGXvZLdc/tXeZoQfXm5febza1ALByg9V+5PhMnPNxcDC9Y?=
 =?us-ascii?Q?XkTr9ScCsVRdcGpxf1zDjjEXBNVl1LuLTqoVsklV+RTNPI60VtGR/qIoZSud?=
 =?us-ascii?Q?ONZfaekKhSXvM6S5khjoo51vU4GWcmPsPGajdaJmjKfJeg3/MEaJpv/TmIfr?=
 =?us-ascii?Q?aeLiBFzvGDIc0H4W4dBPuua4A0zqNH/7/GVf/HDh+f29m27pWRGxQHSbWU9m?=
 =?us-ascii?Q?jOvk+z13NAdmbNKYbGD47mHBoLLW1qT1/nAzjLa1LkfuPoaH27qYC3ga3Fa0?=
 =?us-ascii?Q?e1wl905xFpSs4rizOPqoFYUjKPC1t+U0Dy3AYEtKQxMs6Cwd4H04RqAy6UXY?=
 =?us-ascii?Q?Zrf7l2JMOyMTDcoaBudcK4hPRzccG5LYonrIo8wltWmW/iaXPO/g5DATgxuy?=
 =?us-ascii?Q?7mF2ZZULtxJI+DZRyCyOSu0y4fre4R1rotgDGfVeU5BPuFXE5+sJeD+vdZTB?=
 =?us-ascii?Q?sjKbgDy6dBci0OmW69ZzMaiKGqX2bfexV6Yo6pof9zvzxoxdyHly+1CCOk69?=
 =?us-ascii?Q?sm0xl6dcdYRWX2AFphN+LIt0X0ND6JMRAbopzX+pVABmAQ9D+tYYkSj+9LQi?=
 =?us-ascii?Q?4VJ1zzX56UO/q5fjUoGO2iriDFtRXL4w3AQfeu9Nh1x9FmalA7q8hNFTHVxQ?=
 =?us-ascii?Q?/Aqd2Ek4+uJEJADsoHUVqIFQSKHHGzYxu66kZGhY04ahWqZqqnbUhynDgszw?=
 =?us-ascii?Q?4Ft9shMz3Dan0oUCBW2dkToB4naSggvH8IMcHYMNJBLLBs+PtEZ2?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f24c485d-401c-41e9-c395-08df600f2821
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:37:12.4969
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z4OXg4yE8sPB01sXK6Eq7k54L/+Kn3MQlGl6Rwk1BXru5gXdgr3Qpk0vf3KeNP+ZKJfi46Bj3YrotOpNQrDNGTSI3+prNfAS1oTKda3qOMrfpqtQcFmwRQRCADS/rcVy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0546

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

The StarFive JHB100 SoC has a hardware heartbeat generator that drives a
single LED. It outputs a pulse with a programmable width and period,
both derived from its input clock. While the CPUs show no bus activity,
it uses a second, longer period instead. The output can only blink, it
cannot be held permanently on.

The LED is described by the controller node itself, so reference
common.yaml to allow the standard LED properties such as "function",
"color" and "default-state".

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/leds/starfive,jhb100-leds.yaml   | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml

diff --git a/Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml b/Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml
new file mode 100644
index 000000000000..7bc0f4da1e75
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/starfive,jhb100-leds.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JHB100 Heartbeat LED Controller
+
+maintainers:
+  - Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+
+description:
+  Hardware heartbeat generator of the StarFive JHB100 SoC. It drives a
+  single LED with a programmable pulse width and period derived from its
+  clock. While the CPUs show no bus activity, the hardware uses a second,
+  longer period instead. The output can only blink, it cannot be held
+  permanently on, so a default-state of "on" starts the heartbeat.
+
+allOf:
+  - $ref: common.yaml#
+
+properties:
+  compatible:
+    const: starfive,jhb100-leds
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    led@13215000 {
+      compatible = "starfive,jhb100-leds";
+      reg = <0x13215000 0xc>;
+      clocks = <&cpucrg 19>;
+      resets = <&cpucrg 6>;
+      color = <LED_COLOR_ID_GREEN>;
+      function = LED_FUNCTION_HEARTBEAT;
+      default-state = "on";
+    };
+
+...
-- 
2.43.0

