Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350045;
	b=Ivye5tH1o8zFE/IsHygxpPsJRl+7DFMYcPwwsdx5dCAcbnyR0imThZ451z5g++koQXs1
	 0ZH7TnKkIutF+gnmyLCdh8f5V9L6vUd/ib6hXujmhHpVrOlbNVRjLOf8En5QdO61cEMok
	 kzfMvC2Bj4bUPmLtVpcnGrRU8WWMbvidBSEMLGoTdi6ZjH43BIZ4ieR7xUXezkyWSuoDd
	 +J18gW1/V+4UyLD9e6UAjXT3+re5LX1WYmaF7555YdMIFMSsZj1z4eLwsQVgiZ2mIXOrY
	 5veJCRNZe3i8M6vOM1PnbZGirBfvMNcIyiIg9d7XA5H51zdj8pbF/YVWzIKdDBoVYKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350045;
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
	bh=tUzhjKXVuKGgU9slGAqpGgWmUTdNV9S4nvoatTLPKW0=;
	b=5SRuQcSylDKkByNxVoEWAfzi5i0Mxtqo7tQejNVufTCzjBHf7Kh+W/zd4RT6hl382JpM
	 OdMFwxlvbh8O+9vF6Ra65HPXXJSIVDQ0hrFwh/KrCiWN9iZPwe/IVsx4gwbUrmvwxFnlF
	 3ZmAIe3JLlgGiW5p9nOAp8V3LeJs5bf9XCgoTK/PEELTVIbKzACA5JOveRHgtziR/4wsK
	 b3b2RpiEYdekxY6jUJ3jnoL0B8gtZPU/API6q/S9J58ZB6i8tWt7yxlq1dhAaXw1DQtCX
	 tCIqcoL8+zWG+PMLhKdQIwvkAFW31z/s9qqKXa3uj0qoqKYON6VJ8kyXhxQb/5/gcdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (unknown [139.219.17.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CC3606A33C;
	Fri,  4 Dec 2026 02:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CC3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bvd3zALM6tmjgoZLzS5IiISartk1dcyHIJ4z4lI22yfnsv5VvZj5/lcW4GC21Z6fQkT3raFsJSjOEb/3JEqZWZZXBbBYNCPv0yXslxDRoLASyo+C9fJiH8zhcLFwTmL6/fffN1cx2KQ//CejwabbA0nBbgagMKP5v7XI0HgzW8Qs5bIQcWISTKc4+5ksPW3zhPIVFLcTf1nlhZJUvqKLnT0a1rmzafQtfzGHZsdGdCb5Tql6lxMGkJ2V7uFKJvBbOpIVpMB1qlgRp8braA6bKFvozenYABfS+sldVQWikHiGry0c1XtACc71Kamp3WcpYRimQPrEwADurdIK23y9aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tUzhjKXVuKGgU9slGAqpGgWmUTdNV9S4nvoatTLPKW0=;
 b=Ze5tsGqFyowTX8FSbc6uf9/YIAEiXkOUKU7E0S+0Zi7pgIG2joKk7hMbswGCVLlCFce49dkVVJqezK0OJhmwYXIaCM6S+jI4Q+Wur/5ve3jP0FnxjaL9y/gx3H55RhYf/gopn20zUnrlYwDO4vpDsxQqIexkuczyvlCO+avzp6iqpAl55OovYvi8NNXmUO7d2NA7NAbpRv2KG2SZc6YSHBAgq1Phnb58ImVW+TRHRCp1dm6BePy0RhUF2mqDYXpSnSmxH1aDfBQS0Ios7OwkFMosMOHE4B/Cq2GuPHNCyu68AvAZD0DefwYNt6U2rsCukkeQ2ybAXOfJdX5PoEkFSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0498.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 4 Dec
 2026 02:07:11 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0639.017; Fri, 4 Dec 2026 02:07:11 +0000
From: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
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
Subject: [PATCH 1/2] dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
Date: Fri,  4 Dec 2026 10:07:01 +0800
Message-Id: <20261204020702.3787-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::22) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0498:EE_
X-MS-Office365-Filtering-Correlation-Id: 020312f9-51fd-4094-b4c9-08df51ab4eb5
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|7416014|366016|23010399003|1800799024|5023799004|261009223027099003|22082099003|18002099003|3023799007|10067099003|261026121527099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	aGxOgV2MhzwH8retsR3hMqGrlmaRFnDIoFBKpclcxqHIPp2rHuU/mC4B0NvcGxg0iOiSvl+xP/GlngWRGkmz2F4NnBBbh0B4cgp/Fy6ZcPWDumv7hSpqD6VYsNtVFdCVRGRczerWjfTmOgUebspUmEgMQCz4kguSjHbloj91FeU7r0eABCRxQl3K1yQE/EDPESzcDkciKnIBPA1dDJ4nPZWZobFJNFgPPLYZFXNK/GoHyUTWPd8VDgTrg+PiDKzpuDIDaCGdPC0Ao1LCYVZzquhZMITN+E9Qfsnu4+B9vxxWTZOBET5M9/sNiGk0KWT03w/rFLNdbRaneebUaRwtKlXW0MyXyGc+8/JH+d4vyXCcJ8XHo4EMKu22pNFjPzKtExGJDT6ftqu9eKuq3KQaiCw7yZ2ugQnlz4gNHrZRDUGpHJFyeSMJzgzvdngb7tz1cscIOil46+nV5BApvwZi5XVfWj3i9JrUPOWOhMmq/5YcNM7HdnQQdHqL2T9Xj+u5qXd3K6ajgx+GEYBkto+Z0r86ARaUjEeJV45Qwm0cx2ld3UPmCukJh4GoWurQL401
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(7416014)(366016)(23010399003)(1800799024)(5023799004)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RjACSHzsU4/QZoXWscqCJVfVxHNDQPYxlreb8v7DQWkyODykl65ncNje7kcb?=
 =?us-ascii?Q?lehikN1BY4YIZFaUBbIvdphY4NqiQ7bKfsl4HNnpyv7idC6/SRR3L4mIlzRZ?=
 =?us-ascii?Q?C8vSi+GQx1b+vy4UsQS0g10LDAQ2vK/dH+yXrPeRO4ycA8/mwgmJog8JbRYV?=
 =?us-ascii?Q?oo2yL7NZgqR3z1n2QMIt825VnpGp3IJAxFRUZ9psLAxRgqYVr3ZuwGtlkol6?=
 =?us-ascii?Q?X0PnwzlHgKRXzX15ZxnnL/6FLd9dp8FJHFAUGXsMBu2Uc3gptIp0TMuue6E3?=
 =?us-ascii?Q?wtz+w/W5XjcP/+4004tDiWlzJmTqr1vowfcpSUJKxXEVkji06uCZC5BTmMrY?=
 =?us-ascii?Q?ghs46ryuJyDV/RCqNEsBcYl3trkVCiAnokuJuyXspsnliCC8e8DaZ/16NIVq?=
 =?us-ascii?Q?V8hGBKx7heB6ixsceRwo1Yyf4uEhi1AvcrljKOQzzXD4cKK7CNHlbxkRYDph?=
 =?us-ascii?Q?38Yikj3cDiZ4wUZEc7U9lPu+EN6kHhgGtRr2vfPYzVxuC1bLX6hytVCjI1j8?=
 =?us-ascii?Q?Vc+5ePv54KceSve2BpGG2AxwVhHMAIwVRKRLwpuzqlF2VxFrxTtln7eoeObx?=
 =?us-ascii?Q?4iwz3x8g4fdHPvwp1BDrkmor7pnsMtezN1E7eFJUxHJkWwPlw+mDchCrTBFt?=
 =?us-ascii?Q?bGOtpNwZhHbcUfVfKk4cQ3GhKVAqfur1creCsm4wSW83hOjNCelrkXCVQnQF?=
 =?us-ascii?Q?nkQH+qMnUnMPxoWhLI1sIqtA7HyoepK8RfD3vzkORAKjjbjn72j71LdFBov1?=
 =?us-ascii?Q?QYE/CK5gldL1i4WrFvl7Fpr4Kw61zWy9mqFF7rLSeuAdnZzC+CNV4VgA7QCH?=
 =?us-ascii?Q?EK4KWKucV63WL6ZVtlEJ5xyN1lO8GpoNhU9XpWI/qe+zZ7VcYb+McQIGTPUU?=
 =?us-ascii?Q?I2enqjBiA1qIh09bWkniAR7v7OYBkPOCV6lsvBKNfgTYFisXgFwqmuUsb0a9?=
 =?us-ascii?Q?7N9Yaa3Y4ZMcsA8GExOwzjb9ht9HUTfjsXpNM5o0A7u0RDO9us9slpvTcei+?=
 =?us-ascii?Q?J5vtdHYDF3VO7yRmi6zOLhPc32Wa16KEJvDYuNTb21oRT7XZoHnn2Vw2mHs8?=
 =?us-ascii?Q?tTD8dyjHwhZNgSB7T89cdqzvV0SoNoxtIZ1OlP4JLaLLzH6q1BIS61d99cBC?=
 =?us-ascii?Q?WsfjhaLW+vWBqbiyGfZuc55BgyWY8UF3qu0OzuIWzoqYpxOh903mZ1WTpQ5H?=
 =?us-ascii?Q?IZqFU2OgOVMMP7SOAoP61wahIDeh35wk0sC6in1VnaQe3aWZjvUcdw7lmvuV?=
 =?us-ascii?Q?1ZYoQbcALmonjfEM0/6Rb8o0zW1wIXBKO7+1ThVro/93m2AWcMQhALSiTCC7?=
 =?us-ascii?Q?yzr2zDwBAcFunxVy6gkkfcP95gaGZqyqghd/5ZT9SW+KF8n2EThpPzWzC+8C?=
 =?us-ascii?Q?owNe7wg/6ZqqR88iqGloaoqaCjyZXNPSZL7/aMNR1OEBmBvhcqbo0rK4xh28?=
 =?us-ascii?Q?ZJOaKurHf73xQyGMxi0BxSWN4NaCfKPnHK/D1c+uS9QaNevU2exGPPE+J8Ls?=
 =?us-ascii?Q?iF0f9oDa044ibG3m9B9UEvc4cicnppJKrPMaYFOKHAo/DWxNTgug3pQhtQvV?=
 =?us-ascii?Q?mNvU7nB1I7vm6JziFzBJjL7pACGDGOcaxjPxt+EvCrxUzWlU1cZmOWaRpYDp?=
 =?us-ascii?Q?U5Gxlt+zsbklGPn7i0GsuDp7vngopqQDKEXN4KyonPqRTIgQqTd0jIvRzavY?=
 =?us-ascii?Q?5hheUU9vaNFW7G8Gt7XNMB0I7+vSFaO5Jlnj9wMRU68F/6ynHjjAGfP5KmFR?=
 =?us-ascii?Q?UuA9h38Ze+8pBtMZzF4/8VfD6bzBcQc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 020312f9-51fd-4094-b4c9-08df51ab4eb5
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:07:11.3267
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /go3yx1aN++8DA5uTaBStsmbtdYul/YSnhPbphoUrZ7CcwasnOPf134Ljd0TOm6AKKGkL5kbrSn9zJvfj+wP1Pkz6CYUb/r5vEp+kZlhxCHSuVd0nY5mC2uEJyoK+6sv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0498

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

