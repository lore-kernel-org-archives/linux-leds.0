Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797324992;
	b=mDJKQu5HO5nlmntSZopEvqf4iemZC8aZhQN5UpAHk/PS5Y8zAqRNsAjrkt4zuJ3cbwZh
	 Yvm6KoTd7DthcQYWWy45CKw4v3zfarwrkcHUrv9GSXo+4cOsQEOHzNrn3hKUDa7P0S/oX
	 dsgnx9denF0i4DRAXITyxxH9EXq1pTAB3zPi+zwu1KMert+L8P32CrmLchuJC3jPAyi4u
	 7KqkAM88b/7dFYtNuv8A5shQNFJBMxlm3JAwloGxC1iwfqhCKy36/pfYY2oaXCQbQ4ogH
	 rW8bhZkEBj+UnHAu887tujPq3LYRVzoAWDZpgPkCpz5s8h9EiX3p9O7R1hFEWdPmyHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324992;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zifGWr38urH5jqEpfJ83LQml38CsNb3OC6Fgzdrb/qc=;
	b=PSkyhLjYkeTvr2Dhglbuxn+0wgE9P5o4Z+Uc+b4bZyfxzSKeK/PxjbK0KtB2JYiw3PZ6
	 xBEUIEHnpc53lcoSmn3nRPoTbhdcz+yV0wccR7wlE5QBhEEURlZlnnWCVW1v6tSrNg9Gq
	 qWcuUOtXUy5FmO9nZBQjlaqWbY38y3jxM4f49KSnasYGv51QhMtb6g384urvGMWysh54T
	 tJf/0g0Iq/Ka2p4ea8gGR6os9Wq84ZB811v0gwRcrM1h0AIjwvAgpr4uXm1llu+sS0h9M
	 7KI1/EmNK2ebqmJd8QnVCVLJH5iTKJspRfStW+kj+E4+Zb37V8IEH7TTpO3lBYHVBhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.134
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2134.outbound.protection.partner.outlook.cn [139.219.146.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D02606A31F;
	Tue, 15 Dec 2026 08:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ekbK1BjFZP9PRZD6VPv03Y6NNaMp3seg5cod8JExYCwGDHqwkvpG/XK4P9wxxOJxHly7Y2w4wYZI48PSLXEjA2W+62zJjZhODF7PMdfydSywQxkyC986WD0pQ27Ljcim9FzzP+kDspANTl+Ccj+Yq0+1pWLMw/P9ther4Wkfc4rmoCjf86NAJVXZsuTpCil8kuQbOqwbYPkztqDQ4NEgC6ps5mvNBor9PCt2X3nhf5sRIOyr0bOpv6VF5+LJu+MpoL/vDx5W53FiwK0TEwqX9L06/6nUs4Bpf32mPnM2O9h2OOoJvJWGrh0ufV8A3S32eXtMudZVhQTz0DWAnXV2qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zifGWr38urH5jqEpfJ83LQml38CsNb3OC6Fgzdrb/qc=;
 b=ZFNVEng2Xdtl3VVLVyV5lvij78ZKtkR+ctEZUCgHU4Cd+GjSL8sU09mCxqKctWdmIsG+AuRbcPuqvYBKl2ykiyI+bZ4CGXf7lpIbQpyW21gbxzbe5CTk4aQgrvHQrlOjbxzdIuevfhLA+LFIWUAzwXpQbaASTN+tCzK7bBCgHo8I6Z5PCsEBL/3HwV8kDQHznJTA1kFNjralhAoDfTqHxWGlubzZCNWnlIlbck+kVbs78+5gHnO8WE/wo0FVfOcUTw3oVJXCBYH4+AWzOxht2gCMR4C2rfPiCAXE42jgH02OyvJDFZuH8wErQG/anbmRc7Dia+/jKoy1WY4wrJq/Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0737.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 08:56:19 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 15 Dec 2026 08:56:19 +0000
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
Subject: [PATCH v3 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Date: Tue, 15 Dec 2026 16:56:10 +0800
Message-Id: <20261215085612.4260-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-Office365-Filtering-Correlation-Id: af651bdf-8505-4f49-1073-08df5a894929
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|52116014|376014|18002099003|38350700014|261021123027099003|261021121427099003|261009223027099003|10067099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|6133799003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	a44TrMhJtUiV6ccKJpqqsmyVyLBGpOaKLA3qACJynD0eF8+oD3d6BmP8lA6mA5ZtfYe5cgzJ5Yj5sh1n38LJwKpMZAlln3COu7cu2Im7bW24V2ni6FjWC41/GoSMP+Y0jJNrBfKkM2NEP2jdjvEtWyvpYdX2fxmgoT+lZmthpvr9PsNhzgY0BvRRSIjU4nGC5u0Cc6/+B18HAuuhb9xu87fViDE44XLYZUPqKTqKZJ9usydgiDhY9gLVRukbPrAeZWUgTncjuCKgWfChDqOLbTgfkbvCFgQ2ujXluX8lVrabU/tApPxkd8zJrIgy7VrOm1bA94XHXV8X11WaKOcOvW/Oz9hn5p3GZPzn6XpHhCJz/HiIIQmhVaOJObZeUSky/w6Oj/bS+R9LZL6hgNgFPX0PYwKoDq8g5G38LZyrooQC70qZ+KTxUKVyw+IK62zEa6GbCdBjI5Mii9dApkmF0tWSmdJVzxF3MuH/v7jni0I6O7wJvLhG5NFffiTTeoWPpgHwP0i9il8fN9GT1oAC+YoZHI7Ugyv3W/iGyXe+wLy2VkLPCdKkO36LSxgFsGpt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(52116014)(376014)(18002099003)(38350700014)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?jIBS8KXVVF7dLPMEXlbPFqHXjzufbctvsHF5bb7CvgKqRXxoI1HpXv+KKwxh?=
 =?us-ascii?Q?MOuinBsuf5NkG8+kvp8Xovtbyd8nOCIbTD2TNRM2fjgYHakrBE7ixDhMnIpz?=
 =?us-ascii?Q?ZmWLl2Sy1+ZQcaQjHw4bmY8EYF98JIeO3lVVlsU24pYBEvZBlV0+SrbTpdDi?=
 =?us-ascii?Q?0a9vsCqpY67jrQ2z7B9yrY71Ub4YbhJvp1jYr8/2QVMQk/0pDSvFrEnJnlOK?=
 =?us-ascii?Q?/YgLEXcfEsrIkljUb70rV5MMC129LdNrkEjNt1yXls8Itut2wHcA44teCApM?=
 =?us-ascii?Q?UomVcjbSTZRds0QUBwodFVyOJ5ZjNYnVZsLc0YlHyz5YoY1nIb9iZpthJyve?=
 =?us-ascii?Q?eZcKxv5g1KMqpyLRhOF4O36qbBQfOPz9K8cgmeDq+FUvYJzUVCW/LdJOpLcX?=
 =?us-ascii?Q?zEeelLO2+FAljRIs1IfsmhhTLGjPLUUKToJ9GOm5kvHa0M4OTT7bQbW4I/S+?=
 =?us-ascii?Q?BShRE9ELoSuCwZqeb7S/IYgt13w7+AZmSMq/74LKKkz5enYmArhZh5dD+044?=
 =?us-ascii?Q?/MQtndF386eVKopV8XlraG5du2bE/iJADPdelRfcOsyktC0XSHmN9uOctfmR?=
 =?us-ascii?Q?QVgfGApx12bCiiseT+59CsbG/HVZ+T7q4CCv99hiwtmgDDpGgN+wI3/78zTt?=
 =?us-ascii?Q?AUmhfYuTL+6gyQe8/XJyYGxjpeK3hXAcUmAbNWvt+hMUjxaoCrmlSyYF0L0I?=
 =?us-ascii?Q?ednORSc1nuYTOT7YzZNnX5ydTJX6JaNRGm8GVsLpatwxFjgf02LWFnUGtj4r?=
 =?us-ascii?Q?E+lmfwKfaH4VWcO8y56SOm3WQig5MzFhhPxhkfl1tL+yVgTTewgaZq4sILNv?=
 =?us-ascii?Q?sbAbJKhfd4Hu2fNS0O2xmgMLE5NuDArYeFLil9L1IQi2XqMVgT4sJmRiZq6T?=
 =?us-ascii?Q?aBV9cEbbuPXhrI9ZCP67kmp3CNJxyjHH5fayBmljsWdWgZN3N+3QC8mXpOWJ?=
 =?us-ascii?Q?iyLgVWmKujsofDytGgEAGBJ1KsLSWjZ1A6DHKgxv3IU8ad6h1X+9PP7WUXwe?=
 =?us-ascii?Q?em8xJLWNgcV5/3Vg4ScCQPVFqRVoXKnaLdxliZULhRKg1GUG0/e72GccGt82?=
 =?us-ascii?Q?ZOw5g+Shydazs14YToiDTbWG30lbqC47R1SXTmBDrShowSjUGz9X4iW/Tr8P?=
 =?us-ascii?Q?TDHxAPJLuwHjTXBTRywjaQIki0YEwZ8ORiNd4F9YWAgGK6TDBk0/YBlGW912?=
 =?us-ascii?Q?x3BULX9Eim3MHqUxDtPe4GrJFzLR4rSyRJgibJS7f7f9aj31mPkh2wVRW9mI?=
 =?us-ascii?Q?0YxK4BGzmRvaD0GjKUY6jh0QvpoktOAT5kZ1eqIbnvA+irGhdHJ6rDAnGyo5?=
 =?us-ascii?Q?EpIRI3Im5DgrAdUeaxKvfk6fq3SwcrmjSwiQ6qmhcLvSsVW/JLZgRng9k6gW?=
 =?us-ascii?Q?Os62m00K+9q+8PV5D5PuHICPgdfA1Y2BRF5PU8v8Q9C/LLutTHWK+g9SMbJ4?=
 =?us-ascii?Q?nquivtD8h/XtgV8S4CbyChTiHOTVkFIOKQX6SKhpr08yru1T/7JbPQR1Qc9o?=
 =?us-ascii?Q?E7elQHS1/+fh/AHGqbRC+1Fnglg7+HAVfKWwrvMbnLbXC4PvMCrqEt2xREUW?=
 =?us-ascii?Q?quZcqow/K0EqklZ0v7ytjlmdyTPY00b6e9BfS3RtuvaOPhm35wGUYihV+si3?=
 =?us-ascii?Q?QfigftyGos4GkDvBSZqOo1LSYfe5wsdNTZJXPeGRSTv3pAb1i38z555nt2u9?=
 =?us-ascii?Q?+WC6VJ1vuRNKcXtllyBxojudWqtWswFauhE/6t4K3WENwnxqaIUnpjrLN+/Y?=
 =?us-ascii?Q?qOdNKRInUTidifXcIwy6re+TKdPquvoS1UrLKGU73Ywow4/Wk1b9?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af651bdf-8505-4f49-1073-08df5a894929
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:56:19.5539
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aP6hXQVaIgq+DSXx8OqrxbtFTls6+x90zC5D04dOZHrhHwCkhLDFdjsB1fcmko4HN2nyESPi2Ixbytk72fK1x5vmnZ/v63v8ooqZBH8t8hYnLjLOkuGZFRFEyqaX22Pi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0737

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

The StarFive JHB100 SoC has a hardware heartbeat generator that drives a
single LED with a programmable pulse width and period. This series adds
the devicetree binding and the LED class driver for it.

The generator can only blink. Holding the LED permanently on is only
possible by muxing the pin to GPIO, which is outside of this block. The
driver therefore registers an LED with a maximum brightness of 1, where
1 runs the heartbeat with the last applied timing and 0 stops it, and
implements blink_set() with the hardware timing.

The hardware uses the programmed period only while it sees bus activity
from the CPUs, and a second, longer "abnormal" period otherwise. The
driver does not touch the abnormal period.

The JHB100 device tree and the clock/reset provider of this block are
not in mainline yet, so this series has no DTS change. The node will be
added together with the SoC device tree.

The series was tested on the JHB100 EVB1 board on top of mainline, with
the JHB100 device tree and the clock/reset support it needs added
locally, as those are not upstream yet. The timer trigger was exercised
with different delay_on/delay_off values, and the brightness was set to
0 and 1.

An AI coding assistant (Claude) was used to review the driver over
several rounds and to draft parts of the code and the changelogs. I have
reviewed and tested all of it and take responsibility for the result.

Changes in v3:
- Use guard(spinlock_irqsave)(&led->lock) instead of manual
  spin_lock_irqsave()/spin_unlock_irqrestore() pair in
  jhb100_led_control(), as suggested by Markus Elfring.
  Drop the now-unneeded "flags" variable and include <linux/cleanup.h>.

Changes in v2:
- Drop <linux/mod_devicetable.h>. Since <linux/platform_device.h> already
  gives of_device_id
- Use FIELD_PREP() for SYSCFG1
- Collect Krzysztof's Reviewed-by on patch 1.

Lianfeng Ouyang (2):
  dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
  leds: Add StarFive JHB100 heartbeat LED driver

 .../bindings/leds/starfive,jhb100-leds.yaml   |  57 ++++
 MAINTAINERS                                   |   6 +
 drivers/leds/Kconfig                          |  12 +
 drivers/leds/Makefile                         |   1 +
 drivers/leds/leds-starfive-jhb100.c           | 295 ++++++++++++++++++
 5 files changed, 371 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml
 create mode 100644 drivers/leds/leds-starfive-jhb100.c

-- 
2.43.0

