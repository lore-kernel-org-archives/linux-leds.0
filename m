Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324992;
	b=Zf4lcpomcczLah9dwOoQZ0VDogf3REK6Pik+kbQcgFBr/duXRMgH/gCsQ3VJkg4HzzbE
	 9EyViNwyEQ/MR4ddCpEIoeKH4brM7ANJOZY4AhKTiYilug6P0fZHr7l9OdwAQkMLU/tuB
	 0ssZS1+qLAmLyisT7Cb25Ew++PWPhxwAb9YNWfg62vV++OdvsjLCUuAb3AJKbRM6RIyup
	 mErM5kfbl535I2ICf1Ff8HmF95TAzva2AgLTV6/foq6IABVQdymfssEhUPH4+db4iT6Rq
	 cYwAfqjxmPT9Bw/q0WIyQYilPQD3C6Na5Ec72XKsWM7YXNkLxVmaCzlUJuidEhU3oFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324992;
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
	b=r3g+EAdii8ZbtupiEhPIT91WNM+7YSFxeRLTVRA5OD+ip/VyO6wiaRxtQCBuFLBAM4pQ
	 jPGBO3Ot+kFkKMhABBMf02qzCDjMZySe2fQhAOdKLmbubsau0Fi0H3YQdsp0XKTbqyEUF
	 RsCYGenJbStVhYUFY2jz8o9Skr7y3zeZ/BMlnitn2PnP2H531Oq+N2E2suiCQ3fVzpkdA
	 RjxSY1+azCL6iR1wi039dSgBXn380xKCBCuAO38scIEmU/oBHbj3LdvC5l3txyN9bolly
	 Gd00e/pQbfS/gbY56mtLhbVkrGl4kr5SRPOWuBAa2NAZiGBbkgvGwLl0dVtI9vfCVJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.105
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2105.outbound.protection.partner.outlook.cn [139.219.146.105])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4756E606A322;
	Tue, 15 Dec 2026 08:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4756E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jiP3BovyD2Ia+s0vKtc3/r3vPt/sBCd9Xy8va+F/T0r5r+VSwOZ3YaRrCzrKS+vPEmb01+uY7Bg8SvnMwsydBs+uwaSmaQR5oIEJrJjSnQ513BfwUVpxDUCtR+ptVEHoJ9Tn/pG7siZgwYrqsc4rAfH6ipmyTCi9d5PS4EKhBqLcvQgUpXIWmNu1PX/QivnjbNjjQyNn9ZiJkbhvXzXYHj73u4SidkwVWqMk3//uMdFH46y38TG36Z72Njat30jxGZ1LouL+1OPEM0GPhgxPysF9sVmjHSxZkrXcNnPNHp20hoQjiBNYUv0FbEi121urxam5erfaY38GBIZ/t/uKhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iGeMMaJUm1StraQeh+SJhWRlNEByP7EmXRE+kkxb74w=;
 b=JtYnmVBhHG++mk04njvXT1p0SH7BcHr7Ns9ZiYVX+1YgpxYFouL3zD6N6jDFdVYbCXDwteq0VsRpA0HGz5WWcZiSabN+oF3oK15NDMNfvRc+ccIOg8YkLIwBfzKgZT1cxtfZFGUDM0rR19JaHjwHtabyjQUX4Z20hFBrkT3fvg5pCdUQgWOapBLDULvfrBqwAvrVvPcgz9HyAVwe2xOZ0Z2YKuSIih1e0SgWWKZghj80KzxD8m6Yy9OoeyDhza9FaNHMXbDyCApgwcr0CYsOenZ0c9pw9TXsOZ8Pa423bc5Vm4qIbHUWTdHnS2WY9OmdytdpzUH9zoewP8JyR33/LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0705.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1c::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Tue, 15 Dec
 2026 08:56:21 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 15 Dec 2026 08:56:21 +0000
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
Subject: [PATCH v3 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Date: Tue, 15 Dec 2026 16:56:12 +0800
Message-Id: <20261215085612.4260-3-lianfeng.ouyang@starfivetech.com>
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0705:EE_
X-MS-Office365-Filtering-Correlation-Id: 09a43c07-0346-4716-4cb7-08df5a894a32
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|52116014|22082099003|18002099003|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	jp409Qgl0dpWjz1gfaq9/u5OR3rbDK6opmwhCXrqXObzC/Lxa9w3KX8CVhN+q3nDc5vLtbX9dqsBD7gYy2yntc/J2T3GoQmQhLEIXWxhUsJGSHS3nBXVg7Wy9dWYAwcZ3EgqpEHCbImyk9yvcTEGCOiJyHhRI05MBgfzWZXCho7lM5ydKiRlrue0JTFAvgNFlhrHVmNm5TT4eolsMfdpwQiC+dnWCZq04fKNEe0lpciPMYEOPg8gaf6j6NbL1alTjtpg6XdWbbkcEeCeRs2gPErcKcFFPQyZeRfme18ApS9PeMeXqv/6u/KZjYTmjgycKjPtkGNcw2Ia/NImNUDDUNo7ReA4ui2eiruSaie3EybC4cCi4KFPSwRpzYMUrdmCdYp4H1wSaglurOG7aBjSn1UZbbE9ejLlNEHiX44pXJwHAvS4uA37XRQyZ7au4hHgFWnV79bldeznstShnluJp3hhdIWvhppYSSAaGBRNH7EW/g05Hb57E/NhWi0zYapAQUmofmnxmHEJGAMcfS40YJd6bucuEojoZMkQ50x6KvYu100TNplKAH5QYK/aSG55
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(52116014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OIpFmxqyR1B4IuMwgmhjOBs1Ng0FY1IzoxGFa3MSwJif/crvpQdp5dx6zmY0?=
 =?us-ascii?Q?e/WPHlKcYXT7sxnuRh2RqcMX1eqvhVb9nMzAbj6eBwb4Ql8c/K2HTNAdg+24?=
 =?us-ascii?Q?OPC0cxQWpjsFIh+YjEhyDdt+WTEe3T7srXMhuKEgsyYewNRLDjEWwnZXP/A+?=
 =?us-ascii?Q?oOL6u58dLHZKpR3q2OELibOmLOK//Iy2NXKZ2v2Cb8FXV6DkRIS/YJ7IuOZR?=
 =?us-ascii?Q?Y1eXfiHD1qrmkUX+JvNzzXgYAM6uWiYPKao/IFZZkHgICfLrGeT+yHqOYoVu?=
 =?us-ascii?Q?dumSxQWaWUvPv2wTRl25T3XoL7b1dlxT2YkJI6qDsi8uWhGKdslHYzszXE/i?=
 =?us-ascii?Q?ZlVjofjIN8wYQlhwx0ht+rfNMBGK8Yn/01r6mtmIlNyqJJigLS3GCWjCGfIa?=
 =?us-ascii?Q?+YcVnRRivPi7nfUAmF8ylkQSGPrP85sTkTZSPnQCShfCoLX8sNuV/IwZttMz?=
 =?us-ascii?Q?MrotmoSNLlPMd2NeQsMQhbG0BF+LlYMcCTJOZE+xKje9IkDF8qUXp1kZQ4Ky?=
 =?us-ascii?Q?eqUi0fJVvAfA1gtYrrmzOWUqQsgswtMt5956J2B69ZCi4kZ10ATcFCCTLaqi?=
 =?us-ascii?Q?NLiOrlf1zxv4LZRTItFe3VG7ZnsVUzfBqT8ltyc8VhDh0+hrABb5yboDE6+g?=
 =?us-ascii?Q?DO9EZpj41DKGH/pXiVgvdNM0dVum2AgPPoPbyTQdEJoXmnVhpIOSyIu38Cjg?=
 =?us-ascii?Q?n+haMspvHvGp2YoXCw+bH0R2quKszAQ6NjELLkMWg2mcoATiX4f9e3oCfYgB?=
 =?us-ascii?Q?OQKjeghqefQSo2Sd3x+6l6JrRh0oGyhkuuHhABh03DeIBykr7StZK8pwqyn9?=
 =?us-ascii?Q?yBJoEm9qn0TXdGVlsaadSdawmJEYtXYaA/WdXfTF+rjKsgoPM8JW3D4FpRCR?=
 =?us-ascii?Q?q6mzqLKOGurA4z1seo6t4oa9bYMU+chFuP818UGZ/FtmnPSMEMcHHUya08Nz?=
 =?us-ascii?Q?nqMIltdzPO8rsEWYLRwRm1dbDbFqWRZ7TRxqLlucGDIXVAfQs/afjUjOpgtf?=
 =?us-ascii?Q?NOhtyMTu4xj9Boj5oR9OhvJbBxOlaUfShkNCCuRF8epZIF6psOFhBTFz62oG?=
 =?us-ascii?Q?zDrsrgZpQOoinWXAr7omqtlmEvUlpQfSi/E/x5JiFigrPvl0lWFDyKDIk9Qo?=
 =?us-ascii?Q?KfIR44MbxRiXfRQg8jUEm3k4rTkAMmZoMlL7lRNpnNeDb7HJ/w8lB9a76/R/?=
 =?us-ascii?Q?49tPcKEFnSSDzERYEeRS/A5IQkaK2tyS+hL1rzrMiCz1/sCJEqccF1mZDDxE?=
 =?us-ascii?Q?wiE482VUzm0DkCCKnkh5akSt4xfTG1sJ0w1rD0WA+5FmJnJLM67mUJrkCwZz?=
 =?us-ascii?Q?9lG3PMeWETUXfx/PtRP774EZCVhVXkhsdcMUGLO0uBTDahTGm9rH2uiAiOvz?=
 =?us-ascii?Q?NWSG5qPDVnnYathngP/WHapOkPg60tPCINB/1WI33Ng/4/Uu+6PVKwrsbZok?=
 =?us-ascii?Q?JWKW8+fWWu9xm22XAU+fpczL/r1oVObErYewhzex65kA1ljq8UGfkmsPgJIB?=
 =?us-ascii?Q?eX36pKA50rH0zpZ6+ChAvZ34tWySezqIWgDsvMVNeoCjuadeMB2JA9Nj+js+?=
 =?us-ascii?Q?2yIAl9P726KdKoLO1hIEatHaAtyQZm7E3qM5lwMn1OWJMXRt00z8IXZpr4g5?=
 =?us-ascii?Q?b2QfXsv5uMzDHA6OBZAfqCCwp3eS6epFaaZ5MYfHyAJvDeWKs0VCh7rzEXDk?=
 =?us-ascii?Q?MfHzXH0RqCoxS5ni7gWg7Y54guTrrXQsBgy/AW94P78D7d2WPot1nj1/LPX7?=
 =?us-ascii?Q?g6lNR1Myqc28819Nbq/iOz1HN9bwY1T1f8I7UjqsVtwKPq7zO1Uq?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09a43c07-0346-4716-4cb7-08df5a894a32
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:56:21.2820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nk57SiMmnJ2P0M4oFbPsdCo5siy3rlTWeu62m9eVansl4hUPaphWYUhtt+iT8Jd8Sza8CDevqV/c5dYPyxmvl9QCc6ajBm2adUGQ2GzHjWBFCcoXZtSvxtMn6vPSSE1e
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0705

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

