Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893435;
	b=EDxvB4KbBG4KVigESp4Zi2ef3D3x2Nh4ozyDkoCOv1IZkiI/H7WcZlRXi7zr8J39kSjy
	 SZe2uyFB4pjobUzUzuxN2N0cTyBdz2DGTbwlZtgl6XQ1XdptNQupjogDiQDGl1nGino3Z
	 1o6BiyDM1YHN6Kso5Bdgr7Px+45zGJrVJ0GxhEyvJPIRdDE5fF4qinItXP0ILFgCesrv2
	 hoLDKNbPkRMQ2yvTx8yivzMasC4JCN7VysgTvrOVYzkc3NqQirZN9m3cr9+A1ZgS7d7Ic
	 AuIulEp1/dqSgfQB4T0TA9kcP9Fuw+1iPKcYDeLgT+zR4zZeH3mGJ7oBkdq78EDQsBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893435;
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
	bh=+Pndd/5hKKgOBZydrNYxY+yEwOkgrlZ5nvh/299cduw=;
	b=g4hlExhR7WRZ0+MteKI3SQUYgLcYJuNM8jgfl0VGd0jo2hANre5lnLEDIrhswEGqA+pL
	 bhRtRxrYO9NucijcJ8sa9Mx+lMD/7UAq7Rwf+mlxLP4SOfQxQzZg2nWpXqJpbkawhhZhH
	 HzPjd0GQRJJ1TxXKYq4p9k7YF25NhUqYn/mgU1aZK6iyiNuF5Z8v9/kdYnlRicXC4YXiA
	 FjegQ/92xEY5m+HVnzcMI9rQtPgSfvBLmE1zr/8PxzyCz3VHxVOMz2Ma9RFjFw2by3PG8
	 ssCSGjXQw4a0xphDI6dk6Mh0WL0MQ8dA+Ax5HMIBU95FqE50ygAxh4+IJQ1A7VJ9wsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.130
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2130.outbound.protection.partner.outlook.cn [139.219.17.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA20606A32E;
	Thu, 10 Dec 2026 09:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA20606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=aALPGPM9YeVPN7Mg5PlrDNj2DdffHWDCAgirRTl8Sc1S29Cm/UjA4g2xtoEVfUWr7nxzFXnPMtMWz1DJy3ysaELcSUqz5JigRFxpj1iCj9kLgeT0y0FJiahfQHQtezgErLkpcLXmuR75Mly5rgGQxOQGVB2kbnJGwoU02MKa47WTd9EFKhotsv16D2T8OvhLYzDD1gvD62QlwM4PqMxgGNj7smMNkYDGg1+xR6X4Oi99WYGltF21mSa09UAeUDXayHeK21TQHjPJ9EjxinpN+a0b9cLbqboJUZAYp3wdMkdLylFwx2TxTGAiAEUmgEt0CV+QPcxdNtAz59lOGja8Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Pndd/5hKKgOBZydrNYxY+yEwOkgrlZ5nvh/299cduw=;
 b=fZchJ+j6sVYYvp2YLq5fWGFHdkBMga/F4uEtKIClcUVZitAnJ90prkRVf+ZKwhvDUKaCEFjnrvJmd87GoxhxAW3eeGnhYMF2YQKw0n2HWqsViKMPMR4Zc9UHYkb3zcJdUsQpWK97f7lysSNLDwUZt90HkKbts6Xs14WGCcm0KRzV4Onw/vsdJ9F2T15G/8nR0E1wL1/EZIUZ8kXEXezJLFEE1n1wtkdpQcM79UtKDPQCV9d4MzKLqq3cPzkdV3/3gkCuK9pr+Lf0DjKpPC6DeXgJTszrLj7+80eqaBVK3KRH7yrQAtqxri4KbCytU4xLOFSX1RIVWflD8OLQX4+cIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0836.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Thu, 10 Dec
 2026 09:03:44 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 09:03:44 +0000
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
Subject: [PATCH v2 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Date: Thu, 10 Dec 2026 17:03:35 +0800
Message-Id: <20261210090335.2656-3-lianfeng.ouyang@starfivetech.com>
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0836:EE_
X-MS-Office365-Filtering-Correlation-Id: 10151231-5203-475e-3cc5-08df569c7e5b
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|366016|1800799024|23010399003|52116014|376014|261021121427099003|261009223027099003|261021123027099003|6133799003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
 Lq58R6e8w4RAc5iqcymMm4L7W8rCZS0Beq7PbiUxmELREnlRieGiF8vOobhzcxnT89/hWz4Ca0/c4eIFqyHR7k5Se+McustOjQaSrOPGGZBQ/IpYoTImubdmu1guRhE4rS1+8vI2rUjZXnNeGK6/nEuY6yp0R+uGaU66tdO6uoHeaLnT//cVfGqwPjDmJvf+7bARDsSTMqgwzTxAw4xnoKxFWlF+uQ43KuQapmlH5FdTN4ZQNbFcsM2KiC7q64mJ+/vyzxuAXNuxdfPNaobxn0UGXvO7/Oz5yoArXFBPxTYHsvgpl7jCTFZFhTwUcg1aOrPeClgCPqV6+etrNqknO8edItNDmSvfxBd44nK7dScKJQkoZYRczfZR6QRUcRx6Yh/I0YsYYBJtMXcAPNZ02ZxBSLrHKylhV8fBjEOriyfOLoEBJAgaKSGNgCWC5r+keUGgAYae5sOqGMQ4QJpaNbtWMjPoj6ONl4Twti66MM6n/cdL4Gl+7niZ0XZqFvSxZw61pVRWELfMbcXthmNna4uZsRNHEm+iGp17pvitjKZ9qGyuETGJZiCYGcwJg/ar
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(52116014)(376014)(261021121427099003)(261009223027099003)(261021123027099003)(6133799003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?0vQzwnI+QkoKw94CVB4/YnU6D6bA1zmhqkbCxmIn5eFl5Cu9cPHf/NeGHRFh?=
 =?us-ascii?Q?4lXc4ZX0FxwFnR5VrXNm6EzmmT8JZG+twsXJlQO9mjDf4Vcjbx+KX50VJRJd?=
 =?us-ascii?Q?Mr8H7NQDsCzhAlwVcTfumPP6S+ATfBVYbo6BCk398JJRAkroaOytf7fLEgYv?=
 =?us-ascii?Q?zaNQGJ82tJmGyE2zAK03Fqzx/IxrKtzQAfPnNASe641Wuw5KkCuz/umBVKkW?=
 =?us-ascii?Q?hGQdASqe9L8HclNxFjcLec8gOeINDR7ZBIBjZgJmHO5eKOpzvdrDbXEeoqxL?=
 =?us-ascii?Q?qqweNSPrHleAgYAUd58wyfLGDqh5WZj1hGwFaXIDE0Xa04wU8NhNShcN0mZe?=
 =?us-ascii?Q?dWpNvVCnHte4NKkD7XRicE4Dt+DdY0RnMJ23W7vaoNky8pV4h60rykLbHhgF?=
 =?us-ascii?Q?HmCgjYGdJ3Ztmx2p8O+6ofxT8gMdRJ2OZBlZZbEQs5BeZ9Cr1mQ8XFhu3jI4?=
 =?us-ascii?Q?8dzQAsAd1i38Nf9WxvFNgxv2Tfp7PnyhPjuc8/rJmR/Q7KKj7XG4CvFVJN+l?=
 =?us-ascii?Q?1FNdzddYPBIHXDfO1RkAc4YkcPI6g0jbOPtt707D3FLGuNBFvChzwAwH4tNx?=
 =?us-ascii?Q?BdVOHpogJa/p4HoPMvjEzXRB8rbFzFL9izj58mW6+Y0Kpu+78G3K55x4vbPS?=
 =?us-ascii?Q?yE4Se1SDxB9k1zUZB1Tg6zLQ97Q5+fK4qyFydPjmfR661yWyiBpD99prAZAT?=
 =?us-ascii?Q?LP6O5srfbDd36aWkzxPdMmSFBFZyRyhNSWPWkTkRny50vqkETkeLLUg44spv?=
 =?us-ascii?Q?BFCYmm0IdAO+BbrVbZ4eN2pwYUhsC8woWbGy/Uhvcf8fvcEnTezTIY1EDaWU?=
 =?us-ascii?Q?Kz+qlu6Z01RFSq9R/IFUP5wCh8+QyGZrqMiM+Rx781Bgo03/RH8Pp6finyUN?=
 =?us-ascii?Q?VsQMqGZDz1PAcx4+9ZBFiLe5EtmWQoAJ7urlrBrnyXbsU6ran/O7ev2JcbXu?=
 =?us-ascii?Q?JpGhqyrp+KiEK7zmJV+XnnkWP0lUhZeLSzohYPE3AjdR10xH/hDBOaysmIUC?=
 =?us-ascii?Q?vYZS9pOnLMrJeAsP8NqT71ASbjYwQ4QnFww8tBMpr8Ur63GE3NZsGYOpqNx4?=
 =?us-ascii?Q?cFYmobG3eUk/Vl+Qta4xtOkV3mBy9efzju1hC+Vj60vLRiObAIvUxL8esLKy?=
 =?us-ascii?Q?24scSjw0TUNy4JFNZMefovBDU5S0at6BKj2zjQaYplo/omqCeG/spTX2uf99?=
 =?us-ascii?Q?3Z4X+q94fsGL5UA9oukjOVuBSS8r+628hDquNkKxdrFBgOcQzyGCCjTDcJmA?=
 =?us-ascii?Q?Fcab69hdAsRlbYz+0eGXkhMWHaptdY9ZvILsRO4rRHGg3EQr1NlzvD1istDx?=
 =?us-ascii?Q?XJX/mKsUkcPZwUGZRGvobtVAqG5rV771XfqHxBOhq7g56IoVAiDgSiFzLC5g?=
 =?us-ascii?Q?fWa8EuKZqCU/mUzGAuteUNVUjDEMKcT1nkoDbQt5l1hitxSgH82e2QDyq76I?=
 =?us-ascii?Q?lkbkFmE2Z1mN4dgYHF63LaLCiMiBF7L8ue22XzzpBTbb/7auK6KsGWqPR1AF?=
 =?us-ascii?Q?9F5GdV8wnAg3Qv7DahLAlZJwNQ2FK7TgaJkvlBbt3MXfhn2qgUkF/wS6PObk?=
 =?us-ascii?Q?oXdQJoEVBH7Cu2LqR4QzSr7Vez2ZIOo0muhkwh91JmC5+doiTwktHf6dCtOT?=
 =?us-ascii?Q?kqRMIsAlEe6mp8YGKTcKvgCPp3FSI61dqMN+MjY+OgZwSh62lMSEgWqskNWP?=
 =?us-ascii?Q?dcUcdDvY9urUixfDRMf+K6iC35kjLcKZRyXvnyrOkSt6v6tvoXLMRWkQscZs?=
 =?us-ascii?Q?H1HHvB97dwge3PJqv/Zwnr+TBiGAVdcwpC+N0g7rwlvgf/dEpwiX?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10151231-5203-475e-3cc5-08df569c7e5b
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:03:44.5610
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G3vYNRUK1DEwuo6tpF9h1O/pkhehtkwwfWB2+TpmN/fhP8LRndFIVisCxhpeTdpxBIsczGaOkbfz0rUMnRuGnMnzLyREQTOoqyj8jRZr0v76GHIoV1lQ+bYLf7CIME/f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0836

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

Add a driver for the hardware heartbeat generator of the StarFive JHB100
SoC. The block drives a single LED with a programmable pulse width and
period:

    on time [ms] = 40 ms + PULSE_DURATION * 16 * 1000 / clock rate
    period  [ms] = 80 ms + NORMAL_PERIOD  * 32 * 1000 / clock rate

With a 25 MHz clock this gives an on time of 40..711 ms and a period of
80..1422 ms.

The hardware uses this period only while it sees bus activity from the
CPUs. Otherwise it uses a second "abnormal" period, which the driver
does not touch.

The hardware can only blink, so the LED is registered with a maximum
brightness of 1. Setting the brightness to 1 runs the heartbeat with the
last applied timing, and 0 stops it.

blink_set() uses the hardware timing. Requests are clamped to the
supported range and the resulting delays are written back, as the LED
core expects. An unspecified request (0/0) uses 500 ms on and 500 ms
off. If only one delay is zero, -EINVAL is returned and the LED core
falls back to a plain brightness: 0 for "never on", which stops the
heartbeat, and 1 for "never off", which runs it with the last applied
timing, as the hardware cannot hold the LED on.

"default-state" is supported. With "keep", the timing of a heartbeat
that is already running is taken over.

The clock rate is locked, because the programmed counters are only valid
for the rate they were calculated with.

Signed-off-by: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
---
 MAINTAINERS                         |   6 +
 drivers/leds/Kconfig                |  12 ++
 drivers/leds/Makefile               |   1 +
 drivers/leds/leds-starfive-jhb100.c | 297 ++++++++++++++++++++++++++++
 4 files changed, 316 insertions(+)
 create mode 100644 drivers/leds/leds-starfive-jhb100.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..cf43f0fc47f4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26893,6 +26893,12 @@ S:	Supported
 F:	Documentation/devicetree/bindings/interrupt-controller/starfive,jhb100-intc.yaml
 F:	drivers/irqchip/irq-starfive-jhb100-intc.c
 
+STARFIVE JHB100 HEARTBEAT LED DRIVER
+M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
+S:	Supported
+F:	Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml
+F:	drivers/leds/leds-starfive-jhb100.c
+
 STARFIVE JHB100 PINCTRL DRIVERS
 M:	Changhuang Liang <changhuang.liang@starfivetech.com>
 M:	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d78542..1cadecea3f8b 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -1001,6 +1001,18 @@ config LEDS_ST1202
 	  Say Y to enable support for LEDs connected to LED1202
 	  LED driver chips accessed via the I2C bus.
 
+config LEDS_STARFIVE_JHB100
+	tristate "Heartbeat LED support for StarFive JHB100"
+	depends on LEDS_CLASS
+	depends on HAS_IOMEM
+	depends on ARCH_STARFIVE || COMPILE_TEST
+	help
+	  This option enables support for the hardware heartbeat LED
+	  controller found on the StarFive JHB100 SoC.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called leds-starfive-jhb100.
+
 config LEDS_LTC3220
 	tristate "LED Driver for Analog Devices Inc. LTC3220"
 	depends on I2C && LEDS_CLASS
diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
index 4d4b089156e2..89d13dce37fe 100644
--- a/drivers/leds/Makefile
+++ b/drivers/leds/Makefile
@@ -89,6 +89,7 @@ obj-$(CONFIG_LEDS_QNAP_MCU)		+= leds-qnap-mcu.o
 obj-$(CONFIG_LEDS_REGULATOR)		+= leds-regulator.o
 obj-$(CONFIG_LEDS_SC27XX_BLTC)		+= leds-sc27xx-bltc.o
 obj-$(CONFIG_LEDS_ST1202)		+= leds-st1202.o
+obj-$(CONFIG_LEDS_STARFIVE_JHB100)	+= leds-starfive-jhb100.o
 obj-$(CONFIG_LEDS_SUN50I_A100)		+= leds-sun50i-a100.o
 obj-$(CONFIG_LEDS_SUNFIRE)		+= leds-sunfire.o
 obj-$(CONFIG_LEDS_SYSCON)		+= leds-syscon.o
diff --git a/drivers/leds/leds-starfive-jhb100.c b/drivers/leds/leds-starfive-jhb100.c
new file mode 100644
index 000000000000..0d24cfd5b030
--- /dev/null
+++ b/drivers/leds/leds-starfive-jhb100.c
@@ -0,0 +1,297 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * StarFive JHB100 heartbeat LED controller driver
+ *
+ * The hardware can only blink. A brightness of 1 runs the heartbeat and 0
+ * stops it, so triggers that switch the LED on and off, such as
+ * "heartbeat" or "netdev", do not give the expected result. Use the
+ * "timer" trigger, or no trigger, with this LED.
+ *
+ * Copyright (C) 2025 StarFive Technology Co., Ltd.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/container_of.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/io.h>
+#include <linux/leds.h>
+#include <linux/math64.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/property.h>
+#include <linux/reset.h>
+#include <linux/spinlock.h>
+#include <linux/time64.h>
+#include <linux/types.h>
+
+#define HEARTBEAT_SYSCFG0			0x0
+#define HEARTBEAT_SYSCFG0_ENABLE		BIT(0)
+#define HEARTBEAT_SYSCFG0_PULSE_DURATION_MASK	GENMASK(20, 1)
+#define HEARTBEAT_SYSCFG0_PULSE_DURATION_MAX \
+	FIELD_MAX(HEARTBEAT_SYSCFG0_PULSE_DURATION_MASK)
+#define HEARTBEAT_SYSCFG1			0x4
+#define HEARTBEAT_SYSCFG1_NORMAL_PERIOD_MASK	GENMASK(19, 0)
+#define HEARTBEAT_SYSCFG1_NORMAL_PERIOD_MAX \
+	FIELD_MAX(HEARTBEAT_SYSCFG1_NORMAL_PERIOD_MASK)
+#define HEARTBEAT_SYSCFG2			0x8
+
+/*
+ * Timing model, with "rate" being the heartbeat clock rate in Hz and
+ * PULSE_DURATION / NORMAL_PERIOD the register fields:
+ *
+ *   on time [ms] = 40 + PULSE_DURATION * 16 * 1000 / rate
+ *   period  [ms] = 80 + NORMAL_PERIOD  * 32 * 1000 / rate
+ *
+ * The normal period is only used while the hardware sees bus activity from
+ * the CPUs. Without activity it uses the abnormal period in SYSCFG2 (base
+ * 1280 ms, divider 512) instead, which this driver does not touch.
+ */
+#define HEARTBEAT_PULSE_DURATION_BASE_MS	40UL
+#define HEARTBEAT_PULSE_DURATION_CLK_DIV	16
+#define HEARTBEAT_NORMAL_PERIOD_BASE_MS		80UL
+#define HEARTBEAT_NORMAL_PERIOD_CLK_DIV		32
+
+/* Used for an unspecified blink request and as the probe-time timing */
+#define HEARTBEAT_DEFAULT_ON_MS			500
+#define HEARTBEAT_DEFAULT_OFF_MS		500
+
+struct jhb100_led_cnt {
+	u32 pulse_duration;
+	u32 normal_period;
+};
+
+struct jhb100_led {
+	void __iomem		*base;
+	unsigned long		rate;
+	spinlock_t		lock;	/* protects cnt and the registers */
+	struct jhb100_led_cnt	cnt;	/* last applied timing */
+	struct led_classdev	cdev;
+};
+
+static struct jhb100_led *to_jhb100_led(struct led_classdev *cdev)
+{
+	return container_of(cdev, struct jhb100_led, cdev);
+}
+
+/* Longest time in ms that @base plus @max counts of a /@div counter give */
+static u64 jhb100_led_max_ms(const struct jhb100_led *led, u64 base, u32 max,
+			     u32 div)
+{
+	return base + div64_ul((u64)max * div * MSEC_PER_SEC, led->rate);
+}
+
+/* @ms must be within [@base, jhb100_led_max_ms()] */
+static u32 jhb100_led_ms_to_cnt(const struct jhb100_led *led, u64 ms, u64 base,
+				u32 div)
+{
+	return div_u64((ms - base) * led->rate, div * MSEC_PER_SEC);
+}
+
+/*
+ * Convert a non-zero on/off request in ms into counter values. The request is
+ * clamped to what the hardware can do and the result is written back.
+ */
+static void jhb100_led_calc(const struct jhb100_led *led,
+			    unsigned long *on, unsigned long *off,
+			    struct jhb100_led_cnt *cnt)
+{
+	u64 max_on, max_period, on_ms, off_ms, period_ms;
+
+	max_on = jhb100_led_max_ms(led, HEARTBEAT_PULSE_DURATION_BASE_MS,
+				   HEARTBEAT_SYSCFG0_PULSE_DURATION_MAX,
+				   HEARTBEAT_PULSE_DURATION_CLK_DIV);
+	max_period = jhb100_led_max_ms(led, HEARTBEAT_NORMAL_PERIOD_BASE_MS,
+				       HEARTBEAT_SYSCFG1_NORMAL_PERIOD_MAX,
+				       HEARTBEAT_NORMAL_PERIOD_CLK_DIV);
+
+	/*
+	 * max_period is always larger than max_on, so the room left for the
+	 * off time cannot underflow, and on_ms + off_ms cannot wrap.
+	 */
+	on_ms = clamp(*on, HEARTBEAT_PULSE_DURATION_BASE_MS, max_on);
+	off_ms = min(*off, max_period - on_ms);
+	period_ms = max(on_ms + off_ms, HEARTBEAT_NORMAL_PERIOD_BASE_MS);
+
+	cnt->pulse_duration =
+		jhb100_led_ms_to_cnt(led, on_ms,
+				     HEARTBEAT_PULSE_DURATION_BASE_MS,
+				     HEARTBEAT_PULSE_DURATION_CLK_DIV);
+	cnt->normal_period =
+		jhb100_led_ms_to_cnt(led, period_ms,
+				     HEARTBEAT_NORMAL_PERIOD_BASE_MS,
+				     HEARTBEAT_NORMAL_PERIOD_CLK_DIV);
+
+	*on = on_ms;
+	*off = period_ms - on_ms;
+}
+
+/* Apply @cnt (or the last applied timing if NULL) and start/stop the LED */
+static void jhb100_led_control(struct jhb100_led *led,
+			       const struct jhb100_led_cnt *cnt, bool enable)
+{
+	unsigned long flags;
+	u32 ctrl;
+
+	spin_lock_irqsave(&led->lock, flags);
+
+	if (cnt)
+		led->cnt = *cnt;
+
+	ctrl = FIELD_PREP(HEARTBEAT_SYSCFG0_PULSE_DURATION_MASK,
+			  led->cnt.pulse_duration);
+
+	if (enable)
+		ctrl |= HEARTBEAT_SYSCFG0_ENABLE;
+
+	/* Program the period before (re)enabling with the new pulse width */
+	writel(FIELD_PREP(HEARTBEAT_SYSCFG1_NORMAL_PERIOD_MASK,
+			  led->cnt.normal_period),
+	       led->base + HEARTBEAT_SYSCFG1);
+	writel(ctrl, led->base + HEARTBEAT_SYSCFG0);
+
+	spin_unlock_irqrestore(&led->lock, flags);
+}
+
+static int jhb100_led_blink_set(struct led_classdev *cdev,
+				unsigned long *delay_on,
+				unsigned long *delay_off)
+{
+	struct jhb100_led *led = to_jhb100_led(cdev);
+	struct jhb100_led_cnt cnt;
+
+	if (!*delay_on && !*delay_off) {
+		*delay_on = HEARTBEAT_DEFAULT_ON_MS;
+		*delay_off = HEARTBEAT_DEFAULT_OFF_MS;
+	}
+
+	/*
+	 * The LED core falls back to a plain brightness on error: 0 for
+	 * "never on", which stops the heartbeat, and 1 for "never off",
+	 * which runs it with the last applied timing, as the hardware
+	 * cannot hold the LED permanently on.
+	 */
+	if (!*delay_on || !*delay_off)
+		return -EINVAL;
+
+	jhb100_led_calc(led, delay_on, delay_off, &cnt);
+	jhb100_led_control(led, &cnt, true);
+
+	return 0;
+}
+
+static enum led_brightness jhb100_led_brightness_get(struct led_classdev *cdev)
+{
+	struct jhb100_led *led = to_jhb100_led(cdev);
+
+	return !!(readl(led->base + HEARTBEAT_SYSCFG0) &
+		  HEARTBEAT_SYSCFG0_ENABLE);
+}
+
+/*
+ * The hardware can only blink: brightness = 1 runs the heartbeat with the
+ * last applied timing, brightness = 0 stops it.
+ */
+static void jhb100_led_brightness_set(struct led_classdev *cdev,
+				      enum led_brightness value)
+{
+	jhb100_led_control(to_jhb100_led(cdev), NULL, value);
+}
+
+static int jhb100_led_probe(struct platform_device *pdev)
+{
+	unsigned long def_on = HEARTBEAT_DEFAULT_ON_MS;
+	unsigned long def_off = HEARTBEAT_DEFAULT_OFF_MS;
+	struct device *dev = &pdev->dev;
+	struct led_init_data init_data = { .fwnode = dev_fwnode(dev) };
+	struct reset_control *rst;
+	struct jhb100_led *led;
+	struct clk *clk;
+	u32 ctrl;
+	int ret;
+
+	led = devm_kzalloc(dev, sizeof(*led), GFP_KERNEL);
+	if (!led)
+		return -ENOMEM;
+
+	led->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(led->base))
+		return PTR_ERR(led->base);
+
+	spin_lock_init(&led->lock);
+
+	clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "Failed to get clock\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, NULL);
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "Failed to get reset\n");
+
+	/* The programmed timings are only valid for the current clock rate */
+	ret = devm_clk_rate_exclusive_get(dev, clk);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to lock clock rate\n");
+
+	led->rate = clk_get_rate(clk);
+	if (!led->rate)
+		return dev_err_probe(dev, -EINVAL, "Invalid clock rate\n");
+
+	jhb100_led_calc(led, &def_on, &def_off, &led->cnt);
+
+	led->cdev.max_brightness = 1;
+	led->cdev.brightness_get = jhb100_led_brightness_get;
+	led->cdev.brightness_set = jhb100_led_brightness_set;
+	led->cdev.blink_set = jhb100_led_blink_set;
+
+	switch (led_init_default_state_get(init_data.fwnode)) {
+	case LEDS_DEFSTATE_ON:
+		jhb100_led_brightness_set(&led->cdev, 1);
+		break;
+	case LEDS_DEFSTATE_KEEP:
+		/* Keep the timing of a heartbeat that is already running */
+		ctrl = readl(led->base + HEARTBEAT_SYSCFG0);
+		if (ctrl & HEARTBEAT_SYSCFG0_ENABLE) {
+			led->cnt.pulse_duration =
+				FIELD_GET(HEARTBEAT_SYSCFG0_PULSE_DURATION_MASK,
+					  ctrl);
+			led->cnt.normal_period =
+				FIELD_GET(HEARTBEAT_SYSCFG1_NORMAL_PERIOD_MASK,
+					  readl(led->base + HEARTBEAT_SYSCFG1));
+		}
+		break;
+	default:
+		jhb100_led_brightness_set(&led->cdev, 0);
+		break;
+	}
+
+	ret = devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to register LED\n");
+
+	return 0;
+}
+
+static const struct of_device_id jhb100_led_dt_ids[] = {
+	{ .compatible = "starfive,jhb100-leds" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, jhb100_led_dt_ids);
+
+static struct platform_driver jhb100_led_driver = {
+	.driver = {
+		.name = "jhb100-leds",
+		.of_match_table = jhb100_led_dt_ids,
+	},
+	.probe = jhb100_led_probe,
+};
+module_platform_driver(jhb100_led_driver);
+
+MODULE_AUTHOR("Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>");
+MODULE_DESCRIPTION("StarFive JHB100 heartbeat LED driver");
+MODULE_LICENSE("GPL");
-- 
2.43.0

