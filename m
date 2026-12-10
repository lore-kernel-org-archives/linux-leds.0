Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893434;
	b=bagPTT23DlIGKV10K3bUlafTV+H6f3/C+cw6Do3dN5STvKQHrWqFhL4FU1yOZUys0tXH
	 e7Ehc3eoXFGvMtHwgT2D1i879qlkaKMWs7QAHmGdFiFHmskgAc+FbSffjwZ4KF9rJwVpv
	 lOfToLQiO4wF4R2w/hVwA0B9yAixa721TxH7aLSqe5u3T5BGgFaRjt/8BWOvJIBS0BzXF
	 6Ug8d8idOibrico2+Lu/6RK7lYbP+6ekWztAmHH0kc2ie49l/Wgy7WTjBVnhpuKQxJaZa
	 xvtQdUktpRdpueVh9CZM2797sxMG2K8AM5hgMr0xjxWXv/3sCEBycnNfpxxbkJMbzSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893434;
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
	b=XjhgvoKUCuoEpSg7gy0kz4zodPux0VBS0VqxqlYN3YSeTcAmKdCeexKqcEp8Ks5x4ZQj
	 OJopfKoItcT49m7AkR5LjmwmfGD+SdxmclDqPQw9vkjIHbYWcVfETVpukOhwryIldenS/
	 PboioEWhbGywyog3XNA84S7xGCtmcsG0RwPo/M/Nya7qlsMKmn2Gic5q9qrWqH1n6VmWq
	 8p6T2Kl3ztQoc18qSIsE9mPATYT2u0SRf6MpFoWrcCdJHt3vlcJJPXk5IKqXyCVSBnoqu
	 xHmZZDemcdDrC4ZRxFXsv4MZgTLi79x4QZxp2Uri2dXSVqThVN4KEoleCN8tdEH7Cew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.118
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2118.outbound.protection.partner.outlook.cn [139.219.17.118])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F3C606A31D;
	Thu, 10 Dec 2026 09:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=MoGOVDtGVVlP3P7v9p/jHt44lgufQA0aBHfgQYjjy1YhZjKMXdHHK4GGXaSBunEKntZiH+Z3JNkT+5UX5miOhN8rn7xPdP3TRrAlVdCkNYew5OhoGIMweHH89XaiEj1z50FMhkakJ/F2Nt5GCjKz1tCgU5doT7BzwjiMEkaUyapRbZnW2uXCTWA9VtffmEW5B6U2hOvV1rouV3EQ3vFEciblB5Rap/fqMNguhyb+/10egE7pGcaXZY4q9Z5kcbN6pEfkcunM3rVdHqmbfTlWYG9LIx8Lfxhr80Xz03ALCtv0V+ZJb+k+0QgIhotaItNmehMAVZ61Ony6mKrVGnECUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xo8XAjacsM1YDVmCEareJDUtZ6UnLP7hNhZsMPd3O/o=;
 b=DT4SGrqSjtkrApJvdSu6/7ji5W8kgrUChtATuv3vMCQOS8xycnN+48pQRBRbS00cD7dx9zqAB9weAoSfAJt4BnvozwajZ1Huho0938QFfrmB98keInm88dA5+70+4ScGktNbTb23gLp49ny4RG7AkxTwz2TKb42I7IaYtgDr0SO0VZTtWWqtweIwuxKJkbcbrZJku8MYfuBvhsAhtu7KhG2qOWq6GzwUWTljAhCilfclSJ7IEzSamZCZ5h4giJoQTFV2oeOE0DWUozjY6DDajcL9Lm7+NT1xLAHvqlqNewLTQt/ANegcB83RHjnfcF0QuKeZCnCGYlxnbXpgKrOexA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0849.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:03:43 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 09:03:43 +0000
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
Subject: [PATCH v2 1/2] dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
Date: Thu, 10 Dec 2026 17:03:34 +0800
Message-Id: <20261210090335.2656-2-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210090335.2656-1-lianfeng.ouyang@starfivetech.com>
References: <20261210090335.2656-1-lianfeng.ouyang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJXPR01CA0055.CHNPR01.prod.partner.outlook.cn (10.43.33.22)
 To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn (10.43.37.203)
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0849:EE_
X-MS-Office365-Filtering-Correlation-Id: 02254a78-e09e-45b1-6b3e-08df569c7dc8
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|52116014|1800799024|7416014|376014|56012099006|5023799004|3023799007|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	8Ul9S6YK2yXSTaaQmg4vbDYbKfv6d2XP8gRQEvrGe28cHgkpdhgMOeI+zAKGSknPLxAxECNQ1WerKufHsjGpc9u1O0UWGPJ4fiVVyaQ11mDByYiptiwr1Yeja0YFHXj8scduG3jXxGP/sTcwWDkfUTpCgbmKBCYQfW2XNtE7yWag8G/dh1A2As1v69AeK58yY/H4+Q07LDgHJTCjLVnzyNWIcPJAmQrhr49eSB7K8Cfo4jHFDQ/mladkWBJ++CfMgIXf8S3Osz8w1JlOLOFXjkO01elz0HLjujXcryVY0hBl3KyKsBIQyq0Amuvkn5Zt8oN8MU3DTtFYKOgW+nEPgdkFmXwVRjt2Gt+PCRStz3dcby9AvTuEUdVD9U6JcmgKFvKM4qx0vNZPgTKkBZITxYuJY93HZ/Zc7oVc6FisfnFPC88ooc0c7SQ58ChC1/oLhjfCbO8OiyvtJ48e101Ll938IezNGdTH40I63gffqO6vkuER0QqKuntejGEtrU/eI5sgRVFiCHQ0GEmVlv7THAD99P8UJtR6zNtnkWJV0JA66GARXvzaNYJDsFyac1Vd
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(52116014)(1800799024)(7416014)(376014)(56012099006)(5023799004)(3023799007)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?luXWz+zhOHeBz0H3rHluNyxkwSOqpy4x6TycX4seVr6N8NOH5y11Zu6dTuD1?=
 =?us-ascii?Q?gkL5+HQiGxnypEaHE5q0mcCMMWPRbPMFHjnziQehVRxOtKYM9mIB/CchjzOn?=
 =?us-ascii?Q?ORRTiPE4YOu9MEJ0oktMK3GzBdfs3WWvR61J2OhC9wQhXSQKntAUMmKDU3nf?=
 =?us-ascii?Q?pPJhtJj16GAWx/2aYLEu+ZwSTj7wztYjCcWPLRAECgeuQJnX8sEj+mUXeUwO?=
 =?us-ascii?Q?EvCLiP3MK39lwyY5ZxhwCqMFyCTJA2j9UJEy/24Of6TO1QI/iAmwjqut/P7V?=
 =?us-ascii?Q?1K+QIM8ap3/Kw4s5J6Vz3+cWHZnIaT8p91NctvGxbiNim4a+83lFKcmgm8Pj?=
 =?us-ascii?Q?Gf5ncGbyHTfsQT+Mi2VIITLM6wtQ8InzB67CdLcVjrZO8Hh0s0QxLghVCvtJ?=
 =?us-ascii?Q?PBntVrE97imHSp/bPRUh6wyA7o1OZjVsBuvpsUS22suXlL8792/o2/0lmCDp?=
 =?us-ascii?Q?NzY3z9yCQQPNsTteFqPi99xHPlYdACQpHbdUR5BLGK5TnY8P7Gh6iaQ6dT6c?=
 =?us-ascii?Q?Yh11MZIdMUiV+OymCdhGuxSFIwN5U6H0T7Gd27KdJyZEgmg87c2nqAdpfN92?=
 =?us-ascii?Q?Xl9sNS/dP9hWptkosReW8OmS1cL6+VqPwUA91hbuwo5l3OhD/67iDF+zmi6N?=
 =?us-ascii?Q?VRTQ0nD0Z+cjzqQyWT5Ijf1PTwEfISF1NJnI3vXUykZrxzwv6KqGoftItiaP?=
 =?us-ascii?Q?DVigJ/tSyrCtFbHatc4LRT3NrsnesPqtcxe/KAgcCgH+9g9aMJIgHIItc9Nl?=
 =?us-ascii?Q?ZgAn6I3mYVkAXzP04gt87m+xtI6Ls3l5D+gRTpJMLUkXuf7tREZFrqG5m0I9?=
 =?us-ascii?Q?Ie6INI3y/9l+2boCws6F/S2MoHWSNAWAm2cZX6LwtBHX8oxIhh7p+jd6ytMx?=
 =?us-ascii?Q?wPtakgdkdhOj2z79osXQDSXwRVIIWRy5YrKlN+En/C08ksJCv2/Y0Dvhw4pw?=
 =?us-ascii?Q?G4Hy88bU18lqRe9GuZtNddBM2THE4PEmFFW19Wa9C5/Zjw+CfZgM4IDqlZEl?=
 =?us-ascii?Q?Ys/saFJNai84rUQd1uurwaCwEnf1X0oCimesEam5z2iSBP/Gc9MJxYGW/xkh?=
 =?us-ascii?Q?P3O5XAp/O9T6DH3LPyFFqIJqluGcdf7gbaEa/Xqk0ctXa0boOl6ayLbhU2oR?=
 =?us-ascii?Q?vIcKk6Xb710J2cVVn0/vABjRsZ4jpFqeP0Ps7GGH9IXsmEh9lAX0l9anIwrw?=
 =?us-ascii?Q?ZJjO2gRxMzTvdRBNsSbnRBXhCIufySZIjxSlqrfe4wp9RbOqJfApDUHsYv0L?=
 =?us-ascii?Q?h5IQ7JQuDKDkqn9pcP79VHsw7Y54+12xkXY38OxAcNtuEnUu7j+n9sKpMCYW?=
 =?us-ascii?Q?qNN2uD7Td0IdbCYZNnhB0SYlvU7mXpqOVMqHJSU7+tl7pCwW2IQMMye5I6QJ?=
 =?us-ascii?Q?g0kJEiVdDXq5e7lcwHSqh93jXfza3LJeUf4Gna1xuJlQ+b+rEXuDGDUAVJsh?=
 =?us-ascii?Q?bOuXtxrSic5fQ8+fwJDgvD+cHXS9CWVrnTZAah7ynbx2wrnVS6LZSlp0Bu8C?=
 =?us-ascii?Q?dOjdDRJ2Q3TEfptQyFGMZ6jgEqsg7jvx1EJKgav2B4DKtIwTf7Q3uASs6BO3?=
 =?us-ascii?Q?ZUa02aKxvKTjneSFmRRrl1VTcUc7Kq7rTOfueYDH6EgN403nx699zWu/XAUM?=
 =?us-ascii?Q?JsJIMEIeNoR8YmKUwt4s0KjK7jhaE1qwJ4BqGyn3a0i+N7o4t8SjDhNvBzr0?=
 =?us-ascii?Q?O5EbmUwu41ovukjwl2BzBpsRvd1/I3VcV72a8xA8lkY9fmlYw/zXQ7+I9fSR?=
 =?us-ascii?Q?Bp0pEaOFFiTboSpoIbxuqmatMzhDbWuM8f5evQ4AjjsKD/7xff/0?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02254a78-e09e-45b1-6b3e-08df569c7dc8
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:03:43.7635
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: viK3qxcAIhN9TeQh2K7QLjLNrgIDroNwCEkSLGoy/NaOgrp+6xZ3jozEm5kE9IQ72jiXaDXvB97qOjSHEe5JZaYbzNwOZbOVy1pmlIElph9162MVlUHM/zNx8yxjupJO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0849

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

