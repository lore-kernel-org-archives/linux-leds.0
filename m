Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324993;
	b=MoTBarU+7I658xCFspA7CjIPjEw1w5by1TI5LO52uo7JTt/5az1VW3pAiR98skCnkhFJ
	 6cSuyjffuEhZlkOlcoNF8aYW6PB1GksPatFO4GDpj/lL6HSsvwVbeIY1btSg4Ml0504C4
	 OizhzD0cxwvGLfJwqX/U25YrN/f55cPyGrU4NQM70jlq4f8R/RM3IBkKB6TWnh/CUniXs
	 WaH5TuHxYKVDS5CMJ9JDaMSiosepBhmzt2ifr66cbbfqrdHFv7gNDvKPBiI7BIQLPETpF
	 FdY0adaS+u2InZZc3EADzMOdDdl6aYezVYRxW8fmPsjf/a+IUmwCxxu4JHoQLN2txrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324993;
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
	b=jeKswmlp5N7AO7HhUZB2aoEfsU7bVILYPz+0ojnPZsB61Bs/mwhrOkOEBm4kZRQlyzDS
	 wyoSQPLCmR24axuPbUIqDH9JbVqBzXq3mKSMwsP2yDlAGEAwNu2Vl9REO/pFz1+uO0uKU
	 qHnaDij9ssvvIjiFYA6EQ8AH3bEZF829j0BvVD6sZoE6KyaF47+SXMdh0e5E6Ay7rxn/m
	 yUw7LoCiiu2IoiLNMyDm9NsD4fJMs+DSwkUYSEf6qEVU435h15hoXt0yrqdMTzjNlhECP
	 SYlGDHRFGwKlt902SQkJq5jDddprrLHeLv7n409j8emzC8vVveahPeIppOqNhMFRrCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.134
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2134.outbound.protection.partner.outlook.cn [139.219.146.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA680606A329;
	Tue, 15 Dec 2026 08:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA680606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=RJR7d63Xj4s0b62goJ7MGWZcln7WCw/McRpE9Y3QJvrZX4tESvODMRLhgAO8T+OQ3DvD6nShjcLZrXEdnHGcuUtnnPbdzPp4LALnbUAqzj+MuTRFoAWdDmTUNOshk9qAz6Y7bpa6XMgH5RPdne4aYm6aeEofJ419A5cqJQLcLipXDX7lHtH28S1u5OQLl2bvaNOo9x9fQ3YzUZ2zzxH34PcYiAI0ifoNVrmS9Rsn0U5bAGRl87mstXHcvPwDkb+ionApFJDt4KLhpb90Cyhsk0btIrYGSNl2/AuIO5qGqi83/h/pPki9QgVLQMU48wzF5I8//TuGDtsY7ZdvE6BN4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xo8XAjacsM1YDVmCEareJDUtZ6UnLP7hNhZsMPd3O/o=;
 b=oO/qmRzDIHkktEh/zD3crx3qA7TSSfx44RQY5aCpsw4uH9skLWOHCmnqQ5Hbn1WeK4x0AvFK+rfATjNFFNjoVhtsdbqEW52XOA6pWaVf+apdokysAGfHKUFpV1UaxqdwWiSybH8ZWp3Jf9hy/28LSBJJExKLfVK5TcYr9MyHhQoVU1Tw2EzObklwQHmhnFYeXHp3xyRv3nXAjMZssmRD/ZioF8tHPHU8rOxioaTiu2ca6frYyn1Oe4nlBGBUYjp/XS71UUXmg0cNkUzI+MMDR/jcp1KH9FbBcmuhR4Nnmxe1PGgdSiR5U7RnCvCBRSuDs9JJna2xBgkmA1O+vKkgxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0737.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:56:20 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 15 Dec 2026 08:56:20 +0000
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
Subject: [PATCH v3 1/2] dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
Date: Tue, 15 Dec 2026 16:56:11 +0800
Message-Id: <20261215085612.4260-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215085612.4260-1-lianfeng.ouyang@starfivetech.com>
References: <20261215085612.4260-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0018.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::15) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0737:EE_
X-MS-Office365-Filtering-Correlation-Id: 14aee26b-0585-420d-df5a-08df5a8949ae
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|52116014|376014|22082099003|18002099003|38350700014|261021121427099003|261009223027099003|10067099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
 g1yOMszZHnstA8liawUtk0egbZkpAxHp5/Gt/UpI+gvF0TGV1SIYA5kINzhpXHkRbpQvGzj5DjT+ssLfqCSoV5M7GtBv4u+tnAWJClpi02Kken6W15ovza6CSo3XNq3RO3ky/DkE4yloGhdjLzkM0xRAWRw8uUexjjrD6SUH8P/VImSjky1NNrm2lRGZ+2aSzHS+m/zrgIEQ7fDkCs1vfIqCP8uH5IE0boMsJe67KsG2ULWbaI6B9/XCJA5SZh9V7JEyhS+Wugf9yl2c9CEBGuz/zpqiv6k97eQ4rh4iTv+eubaTvbegaUfevP5HySdu68j6oGTNsIHMB5nAkyLMS5j+QYlsoKpFX64qjNi2ItrdxaJH3/LdoWC//6B0mF9r1J1EcWlwKQdPcJ8Ac/ImkcdYSVOpaEJWe/CTz3V8zIMcpOFakZpFDRo3mmIKeqzjo2Py+3RiSo9DHGsXQPdkqCs/OGA423dsEW9Xa8aojaoQkPI4pXylUyVVUVpDTpdejD9ZRZDg0M5TJKRIDAf/4gV4MsDgGgvhdRa5TOKI/+nZHpgeDwE7G5Bxf/xS2hQO
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(52116014)(376014)(22082099003)(18002099003)(38350700014)(261021121427099003)(261009223027099003)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?AfqBjRp57DLqegMHMuTZudPmZKCPcDYLr4u2cjSNRUdrf+VwpBs733BPSYv4?=
 =?us-ascii?Q?gZCXGx4cLzvFvpRMaUF5WY0lobEn3AoplXD7bgU/6BGlow7SzLxMDuCijYc7?=
 =?us-ascii?Q?vgQBHoV//20wcXMtdPDiWkpODCtDpN6MnkG/hkIsumUSPpQ8xDslWjn+udy1?=
 =?us-ascii?Q?AAXKyNqc4VzB35okrJ0rbNwpRKrNP8bM9lliAt7nihMKi5toVCRqsQQsm9ci?=
 =?us-ascii?Q?WpA/kDSK7qq1fo9coX13QaZxJOEvCuFK/L14BU0VBzbJrTmDLRXi19YF9qbH?=
 =?us-ascii?Q?8++u9G8eXZcbwn3xi2EUvAnUPz9WLi/9hDSkVMkvqTkTDk5GEby+x7O49yTe?=
 =?us-ascii?Q?Z9vzLMUJiv0fSBdBsxTy0a3vsW0HD0U+86R11WEhy/phMwUskk2qJOOOA+O+?=
 =?us-ascii?Q?dbhZ7SIC5fa7qNUrgjV73Abx4O3NSc54DiIPVIvFZrnX4itACrWxC3hz5Nv9?=
 =?us-ascii?Q?qOwT26/OkVhL9i1Vm8jWw8UvXKC8zRWzNalxpl20gvSCFklw8GAiLHEi/BQi?=
 =?us-ascii?Q?KCppN7NYsC1FCUdm12+xpmikayCi9mXTWnDJXH2j+fSMcjsXECV7KjurZRqF?=
 =?us-ascii?Q?tQrHWvqv6hGhNPoqbZSmB3JboCjUuKBOIwUgV5RPmtIXMNlzf+0Rs/djkvs2?=
 =?us-ascii?Q?uUZHQ5FLfaOae5GlEr4ML6n6hh2zt8SV6Fsz1o1k99dFGMp1OgKn+1aAzw8d?=
 =?us-ascii?Q?1pjaw6HQ/ysPf46JBMkmU+fL/dWMKzv5mYqBaF0XiRCd6fB6HPghheSVXcPo?=
 =?us-ascii?Q?mFS9dEtwrY0OZHLnbyxaNxMMjVgYwKd1D8NVwEaifc41V3W4Fqtk5aRH6ZIx?=
 =?us-ascii?Q?ZRRCsvpaQOj5UbIwFdiDoOLsq5EjUeCzCZW6M5GZWv0QD2boJI/FF04cd2C1?=
 =?us-ascii?Q?j/ONL/3EftwUnvGFX+xt7qfeaWip/Ui2khrYOuxSXEjakeFn5UPveLX8xLqI?=
 =?us-ascii?Q?vCXTswQza/g26erTStwq3wivbkDOsXLATq/pQPcpsRMDv2r33YbNdwyGn6ab?=
 =?us-ascii?Q?4qHUq3x3cTkOkJkgsF3P6R85Grp8HwrgEDQnvOckXCPXLYDYYt9AZxw1KTDy?=
 =?us-ascii?Q?caltRgDwenTfUGbwpYbfc8UG554/sgEl54+NNKFF+AgrvtccASyY5XEOwqdX?=
 =?us-ascii?Q?ijdncpJb10Mm7/416Krbm/flFerU/aS7j5iNuqDpRPzxibvzSP1BMHiOoOFy?=
 =?us-ascii?Q?01r6BRvLF7cti0OBjK8zShw3efBFBhZX1MKe4qwW65oakd5DxPRpxmiKPxoN?=
 =?us-ascii?Q?VMgDFzY+e+hQmzMDvehfjCroqU2sJryG3ZBnW5QVh9aUhGQ7NtUV2PzyrRFV?=
 =?us-ascii?Q?jkM1otCjqh88npucafV5sC7KaQ1ZPgL81EmNnyvske1JcOT2Vo7rpTyqsJ5R?=
 =?us-ascii?Q?0ExDa3VYpO5WVHUKEwbq+N2I+fHzbtwKui7CYKv5kFwvritLLb8t5qYQemiM?=
 =?us-ascii?Q?gkihL2IlXTnQc4ubNEAy1ncFfMr/Uj4aaImzIXGYqo/D7PGEULciwtAXwAoC?=
 =?us-ascii?Q?VuwJRBZ41DNV05tQBS0oi5QA51aA2cPNBQsS8M9Rw79alvpCqvgcG4emHf42?=
 =?us-ascii?Q?7c0fqR+YVFu3ddx5SCh53nYeshfD+b3dIGv3JKBzTWsIv77kPm5nFqYaGIqK?=
 =?us-ascii?Q?RlMET+SSaP6yUuIZ5diE7JN+SDvgnhorPkKbN2YyA4rfNd4C/VZs8u6RTMxH?=
 =?us-ascii?Q?URMerb/3SZg0hLlnWY1Z2GcI8gOAsaUejm2+RXkOlYpQSXMhOc8hl16JeNIi?=
 =?us-ascii?Q?E5I/KUV9u3/0sTnZBqW7+fF3F9wDfe7Wk9dL9eZ43MiFpj68chq6?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14aee26b-0585-420d-df5a-08df5a8949ae
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:56:20.4363
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nXxdVCcCpPDjtyAEBtkCzhOuzfRUDnunfBY+SLRNRed3ysyd9ATpfPUITCBa3ZkxaBO6zdFVWGHX+S0E1ywUN6JPkgqr0OiJ58brv2hkaji4CU4tqJ77x3K2zBGM2vUg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0737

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

