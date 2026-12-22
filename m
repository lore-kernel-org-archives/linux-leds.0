Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932245;
	b=BnzBt0ASbY3evHmla46aQcUdpbjDn0LarKGKU3JQ/L15okiI7NP8yz5fMbmL7yNCNC1t
	 j7vjezi9qYWKMc5c7ZmDWYX8nVhwgw1gqvtQ8Ep7CO2Bo+qOKwQwJGNywgy8XsPCtbRli
	 htCY6zfriThQon8A0bSN8MSzI6zj2m6Hs7/SMqATd3JcPkM205Au1pwxS36w+2tOZXvPy
	 BXSnc+9A3vl+xQem3CRbj2m3vvCvvetcBaNrCg10Xzs7T58lmmnhIKSId6s8VGFfU4/jh
	 TRe7h8eeoL4BFhPIZTdbArRGKGrbpqSSkBwTYaEpGY3ZR0R76PY7kjKPwd2765+0QnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932245;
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
	bh=iGeMMaJUm1StraQeh+SJhWRlNEByP7EmXRE+kkxb74w=;
	b=4TPnKpnIQxHw/69Y3HrCpcvpiCI4hzgmbNfdahQ0RAULQtWNd4KQ/qqlWcMgHgdGaMjy
	 aKfKQm6Bo1UlxNUyuIZ1CcYmHSgbHcpDyoEqj8HSz0tSZleo9FqWDpISHwUtUQPFrXxBr
	 6BwHEcizAxETw4Ej3x009NntzceAC9qJ/xBbjlNiZUl26gdjaSncVheftSJDTG3m32Ptj
	 rhXw+dSZdymw1h6lWpYm0l1bVdSUaOuVZ+HVJQ1Sa5sifN+IWeldNQh5s5WvhTJmcwKyG
	 BcEQ9yj4FkleDXQn+nsPi+fhnxAutud0DCKIxkCrD7ojAdiNRetYYEi7gNECTgcy92g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2103.outbound.protection.partner.outlook.cn [139.219.17.103])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13308606A33E;
	Tue, 22 Dec 2026 09:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13308606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=DnLUQJ05OIlm6JRyusYezOYcEkoaJhslRm+HuP+NGUVMwuFpCLhsNyk/rDhhgDnbXtz/rUmGyiL5Gtr4kgdAXzywL+pdHmi2XaMmRYGLHcV8AuvvDs4x5rs1w7NJ9oW2yfxjKVPwDsASbsL2dMzgVbyJdkECKU+gG8TfFx5aC9BVXNhpHF5WSaiBuZYMvORc58/sjrWd8VwPmxWS0b3Q/fRjb8pGHbfpUTzbZxsXmvixi71tR+ZXL2X/ztdZsjCtC8KZX6LA5GqHPWzoM+0Dt5PZV+GnKEOi3245VxFhj16rVbfHgCIYznqDpQJN1iYHOQy+5ZKJ4Hyjb7EytdDHqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iGeMMaJUm1StraQeh+SJhWRlNEByP7EmXRE+kkxb74w=;
 b=HScJvTf5oFeASMEVvOvtUAD7EmSQ7cl2fFgatcUpEMDtKaY8vqnBNjzpM+sqv0yTwhlIYiB7+8bvm5nKydK+kNENexcYRtJ96yzN533Oc76hdZE9B4kFXbJB8gG8sfSzwrt+7yZaefil6dSaiTOUQ/x0+srQeF9lKCU36FtzD1E/vQ2K6aoXiy62r64kCxM8d4NiY0DD9cxPK+UroF27/J4/DFPl/kY2+eJGN0YW8o64Q5kvX77xLhIZwEapL5tZJxUf3CnTvwM65DmwOkr2ab1l5L0MEQvNvREqu/45ueWkQp9UyxxSv0VwCO/wUA/eusQ90BTSQPbDoZDsGisfcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0546.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 09:37:13 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 22 Dec 2026 09:37:13 +0000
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
Subject: [PATCH v4 2/2] leds: starfive-jhb100: Add StarFive JHB100 heartbeat LED driver
Date: Tue, 22 Dec 2026 17:37:04 +0800
Message-Id: <20261222093704.2513-3-lianfeng.ouyang@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 2df11729-5f38-4fd7-6195-08df600f28ab
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|52116014|7416014|56012099006|6133799003|18002099003|22082099003|261026121527099003|261021123027099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	1NHbb0KtvxiSHQop7Ux2TZtVi+UU3DziSoegxkRsfCVknwSzj1AdlsJLjGOCtU4/yhCgmaseKjdEdr9zEZvLvF41FnGQpeQtfWQyZzxHYWQewXpvojYSy8+eApaA7y2WrFnOy+0pLwVRy0nuih0FQIVxLKutJ+BtpEZjgFj+iH3pD2HrpknHh2Eu2d2V0KpeytZ6JQYOgEJ8pVK6FS3fVXt+hEAqiCYjx2AuBSkQ42Y1IHsx9h8tyh6yOW+pq0vlXJsCSDwgG1FR4Lp4kkmcBWfj8ceD4yvvjX5+EdWQ3CA//AtdwkYRlBr6nq4N0CgfPo8HFTjVm6tk93NvWlb1qANczsJTprRtI0/kCtJr8ah6YEEIvuBS5FTBBjRYqsA/hc9BuVaXAkWE9xtR06Gwo9MDGRhpavs1WeWJ2faKpFaoaeL4TjZ71SgjBld3ZokOE6cGxESJ8HK9P5SxMndfQtNivM1r648EwWLOfZ75IMXcMyoKm5A8HRoUxGpebPMS+165i53ANXkODbGdYgvTChr5acoMIDvHAs6OelqMBx+3SI5tSoGdb1n8Y3xWJPxp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(52116014)(7416014)(56012099006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261021123027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fkpBTWcYAgqpZL4FP3FY0GUQsCEl90hW5mmo/zAloJVUFVI4fkuFg1iw7MGu?=
 =?us-ascii?Q?c9+wORP99ixWepH4YjZCgEarXh8+/jl1sbnbtPnXebkGFrIk+1KIm90PSLq4?=
 =?us-ascii?Q?GbWRaDZPtBqKR0epJpHh27Byh3xI/vMhAeN2bvvVfwfw4LS+tuDk2jEpwghb?=
 =?us-ascii?Q?vVzB5hZmnrlYS3+hxZOhmr/T6BiCbNYATopa2KEdXV9Hs8Tw6OZIJwF+ucXW?=
 =?us-ascii?Q?IGXkjaRz4dkwIfxHcarXnrewECjVZVTmYKO24SC6SO+VeH0v5BIAcIbkKOMr?=
 =?us-ascii?Q?ZjnoIwUkPqM1zAPrF/cYBk54YexV8a14UpYoP1A3239dfI9RZm9+6LkQb/rZ?=
 =?us-ascii?Q?GaPeHvnOIoLUDLdY7waOfQuiRFYz/F9d1PIMDlPaX4cBna6tyl/A6YxU9wrq?=
 =?us-ascii?Q?2QnOPNCaTMRRHebaVwK3hjrlKlUKJhecO33REngUyvAWmzHjbaiPIQs4+hRl?=
 =?us-ascii?Q?R8m2xMrf7BPsHHEyv4YX98vA31xyXZsEonaEhsvwcqDxDdxodAj7qoi7diXe?=
 =?us-ascii?Q?/fcQfloaGFmyFHtcpLAZe3CaVjWXWpyhCcVQSz3J6wK6tECRjPh/zYvGhuih?=
 =?us-ascii?Q?Ft9aX0xVWyRzwbGDOoaZE4JoChlar4NBKr5FxRDeouyZFN4ppLiUtFah1Z1Q?=
 =?us-ascii?Q?F+Bo+hcVt3YBsD7RL6ReBdXGuYwAOhMp2M9Wocd3tGzjXpbce47BVKNddtiH?=
 =?us-ascii?Q?pTAYk2h22KR1Vyidw3px4U3nI+CgLErlKO+qe55fNie7FhMk6znVdsLbs45M?=
 =?us-ascii?Q?1TbGDO/UegFos5d2q6+Yln5eSYE1aOuKPzj2v/1MVaMsG08gpBP0PG5kNj+C?=
 =?us-ascii?Q?uXx9gCc72NWnVDcYkseYvK5h1qiT8H5QlezYzWJtJnFAOUvRq07b3SxOOi+4?=
 =?us-ascii?Q?gMTC/aNLxAWqECl8WQTtsf0ro/KY2ZwxyqQk279IL/injSAc3QApxUxzVWHQ?=
 =?us-ascii?Q?HuHokv0tcVayEmJkNWcpOMasxKhtAivNTxvmbxF8SeMcpXN3ihtZzvV7lfkx?=
 =?us-ascii?Q?0eQyqwhqtjDTOva1hRCrFY4gKV7M71RTYpnZ1IZFCWu4Rd78TWzCkst6dLjV?=
 =?us-ascii?Q?FJn7KGW/e9bq8HH7sBByS/MTuSxEkIdv5l0Q+D16p6VIvqjb8iH3Vx6rc4uV?=
 =?us-ascii?Q?wU41GWAhdUzvQ5NfmonREQrU5l7OkvOC5GMcbxAppooAGQ+Rk6mNOFMYcZCU?=
 =?us-ascii?Q?+S0WNnh8N36hwqANFOtD3S3sAxpWlCk3Of1S0RNrK7RFDafDaBOdz6+IKSf8?=
 =?us-ascii?Q?zwqmkcr5hSqrPPa8Dwt4RwloAO6eUuINtjT/y3LFdOKVYtkVZYnTjguca4vF?=
 =?us-ascii?Q?/AxAwkak1c6zKS5mrnd+F4imxmvdkU9rMNQ1e3A0hm3ShOMaxiCGQHtjp2E7?=
 =?us-ascii?Q?XPHKI9f4zDGZIvaukk6LYWjNkbMbWn1JR9wfg8YQvNVEpMXyepCHtSKtHKtr?=
 =?us-ascii?Q?+za+ww/dtuI4Yfoc7yI1uoVB+xcvQkBnr6un1+JTd9XsUhe5j9+y0lOnjyyr?=
 =?us-ascii?Q?GaWUJ1mKkddb3fb/Mdsin94Nlo7TVgbwwCJokOIb2xDZE1gM+tneAbPZXp8k?=
 =?us-ascii?Q?pwCBt0WCPCCb8FVWwVYNMjD8TAW3HKZ2CPe4vJmcRM8S5pWbzRSteUePEACw?=
 =?us-ascii?Q?tlBF43Pxx1N5KDraU5Ta2nMZ9/LiTz9K1LJLJZTADWKmxFrMBCr6RbXh06qc?=
 =?us-ascii?Q?tE56LKCdr8J2Uldm7+2uSOx5L3Rgvv/SN7bLno8el1DMKA/ppv2onUyKS8EZ?=
 =?us-ascii?Q?8YtIehPagzeu5EfnjPj/LxvV2TTlBfLcy13Q/0TO448bLO6IxfIW?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2df11729-5f38-4fd7-6195-08df600f28ab
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:37:13.4014
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 34iABjjdb3zwlGe6xe5BXx2m+vQFbi/LTeOHHvob7khplWNAKUS0fMEPcMubxKl02V9sU775b708RyiaeAPcC/oEb++Xkw0Evop6Vj6BNDj0oPlsKteAh4KkrnH3+Nje
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0546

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
 drivers/leds/leds-starfive-jhb100.c | 295 ++++++++++++++++++++++++++++
 4 files changed, 314 insertions(+)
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
index 000000000000..cca9936d79b3
--- /dev/null
+++ b/drivers/leds/leds-starfive-jhb100.c
@@ -0,0 +1,295 @@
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
+#include <linux/cleanup.h>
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
+	u32 ctrl;
+
+	guard(spinlock_irqsave)(&led->lock);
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

