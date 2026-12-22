Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932244;
	b=WnhwWiH40dUIR7LefgCsnQ7N852GgkVKDc5VbHhAb2wkQJsTbaDWTvlXS3m38BGxuDqe
	 XkG7c/di1LZkSrHYmiB9GpxNMFQ5mBGrVroGsM3abyiYPvOMuUCBs8lbKq0VgwH3OJFzH
	 tjD+KrqYKfyJ+mMcVHzcjtPJ431dapaqQzfkiOQzxCH1xytOBi86YaZjDtVuDBvK6mnGd
	 mccOjiYifFnLt4TctTiUrK+smMJr//kfPOCKhWoa7+fDiVwFHPwzRMuPJske4JbBPzeK+
	 0z7fIEve27PAFKFkbRNOTY+TNcLPIvzfyR1jalhoSr5voUIm+4EDJiG3OtsXoFIWOPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932244;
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
	bh=sWjOI4OoFxCZvJt84+hkzp3munjctpPaMrElG6SCHA8=;
	b=CLB9jnc3d3DMkjhuIn4NjTqQOY8tpNSFbmaf5w+48cH723b1uO6Uz7YMQM0urEelTxoM
	 WXF9sYdQ7vjvTI0fngWI91gm5DzHovur4XXVirjBQMVeCdotfhn5SvyxOgw+f/ltZSTHX
	 ddrNuFdp7ZYAGdbsbfG2/197yPpYIyQgIBs9k3AC92KtozrBHIm1/rKUTN6xty5urAcLm
	 oYpMSbo9jaojCM536Ii8w4qyYevqNh7wc5AlB4PusIJVkm9YmRVA9+AbdYtYl4+9c2cVs
	 1aaWnPpM7qYtQ3cpGIXhMAN4YT8Iscmv2JdYH9Nv3SNJjJF4uq09wp2hmhrKB51gWLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2103.outbound.protection.partner.outlook.cn [139.219.17.103])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60142606A31A;
	Tue, 22 Dec 2026 09:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60142606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ZK8jAuMKmfXdg2ME6YS+eHfxdV2AQyDjl2jKgsuxZ2XP90sZvQdQtyE6w83q2RYG1fjO3mDJp4fhEDvUhoSFvoeqRq7vqAjqHdlIvmUxnYiYnhiw/KL5dYlCMf2kurXFoVO24r2W7SIFoZTnM5xs57neYstDAyCRRLUuxKXTCzBqkPcsp498IvwHh2Nfx8sosPQymEBJk6Qpyk793TfS5kci3hG/MT4TV/V3rlaxrzFSZ5DYbRZPVmFQfH3DO/ab7xiKVXRw+Y2FW/J9R5nnM/K+Mwze7gWSc13MIH8bRERE8hQFaPtjpmOb+LBrcpFzg2OkZL7vmDgMq7rJIyDXEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sWjOI4OoFxCZvJt84+hkzp3munjctpPaMrElG6SCHA8=;
 b=Hkz9F2TVbm7h8VMqWowv5JJsFJ2AbdI82Mj5szlxH7euH75im3gYl7rznUw6hUCDfRPBPDTehAiX1Vz6lY0znS+rhLo0x0PKyFaL/agaZUyNYHq7Puvk4Q8irCva1stE4tM75NWoMx9F/F01w0FYUN/GHwaibcQhk9UzapuisWCsufYmKa+fRZg08YnaaWJONnWFHNfgFXTCnZwFEFB9k7JZLGzIa7nGvpa0/OqylOqqHkUoWOUdvDZiweh6Y+DxmMaEh9qfQ5PZEbFByu/0KQTj+0NzmT21fgoedxnMp6r2XEE/QH/1szhvf2NXuku0PY0//fX3RPsWz3yaAOik1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0546.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 09:37:11 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%4])
 with mapi id 15.21.0688.018; Tue, 22 Dec 2026 09:37:11 +0000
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
Subject: [PATCH v4 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Date: Tue, 22 Dec 2026 17:37:02 +0800
Message-Id: <20261222093704.2513-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-Office365-Filtering-Correlation-Id: f103a86f-67b8-4a0f-4d11-08df600f2787
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|52116014|7416014|56012099006|5023799004|6133799003|18002099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	4Sp8Sb5GmyBziZ5IHR+A2eY7MO8SC0F4uf/Wbs667gY7hBQXXHIf4/cCpfhfkzcJRO2TYnPDkS/t1cwjugykdD4KvTafIkDwxlvYZeVGExRGW5Hzs2+EVyrxlUo36M8guEolam/mHQwfwPhGeDUekZdu1VTH9tapvNtZHrITYoFFPzhMVMNFPtBn3fUbzeKODfoZivLDrO7gh9EkcAoegM/WdTt8zwbbc+rJWKdzv5p2JaDUd3yRAZC7ZslrCvytPW/fLi/cakej/L2PJSHet+h3HNbqKQgqZHkuSMS+yd2r3mS5of85rjxcgG+6fj+bZ9i7EMo3PcqrDLCveuIwHcXDhloODJs3FGcdrJVJ5qnjdg+ApkZS6mBmAZAazjnhbaaKBqeY7A11Uxuy/vO7ATDkoEudgEy2UrcVNLD4R//PzB8WFY/cDM9qHt2Nymv/U8Jx0FBBErWjqfvd+04XxwLyI2w7F1HPHDQNO2W1WFFRX3QEbAiZVEK1h0u0/JOoEwnw0pKKViC84oA/K6wqDvg5G5J8+qdXBTB0wV2Qdp6kHSb97fWbZ6MvJKq/IZuR
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(52116014)(7416014)(56012099006)(5023799004)(6133799003)(18002099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bly8ubaaJ0/brYxAR6hjGWcKOaZ6ZpLpgWrH7bBfFKAWdV0ytNAk7ykfeBiD?=
 =?us-ascii?Q?bKYSaT0yZG3WeP4zhadqUMfXMPlPkTruqtw9rRQI8d0r2IlBwAeDMXARpPAh?=
 =?us-ascii?Q?rJUsa6sBPDhSNq9zKceST5+LkR1adpU1QDKJNRtLE72QE6uo+LH0vvu83Ov5?=
 =?us-ascii?Q?I2LEztKnlJobDPaGkcNA29yl0m6glNJKgC6cOQPAAPwzt7uDyYX3g+/wakPK?=
 =?us-ascii?Q?F40Eeai2izLCjY9XKBf3xcWIltgGKM7GencIzJdERvME8uEwXuQQoZUvAeL4?=
 =?us-ascii?Q?ch0QWQyvQBq8wPCvY6yW8nXIHj1uxZTxDaS/v7ayNROZOUIH0mXqseDs4yvA?=
 =?us-ascii?Q?wt9Cgx7WI9fIeWF8tXkNiy5mTgJTPQzXrbEkvVHtl61yJcCJYM0licaChB6D?=
 =?us-ascii?Q?OMZ9Hn2ClctA5Vdr8yKBCC3pvnKDFrZnTFk8OU0HICt50AYDVx739kFL1av8?=
 =?us-ascii?Q?MiD9MH9IVHLA7oTwndXng8wI4WM941Q9b7ZL8Dop7athB2eORYa+KOK1BCes?=
 =?us-ascii?Q?+sSYpLqwebxoFYmrX7lHnsYzn1pUAJHMOdCAScIv+xInYdo8cphUP/mSgbom?=
 =?us-ascii?Q?6Unlpc5suoN5e1AOvZJKyuHA0Gtj4hMDUci5sfnC2rCm5D0X73FDjOIHGQ5p?=
 =?us-ascii?Q?A99HyA5ZwRNLuL0+HKK4SiDSmfigGw14cVby4ABk0RkHab7bSu8y/M8PUhV6?=
 =?us-ascii?Q?yjj/3jMwoUsd9JJYRGdBq3QJepBLD/2VL95e08PNSdg0e9LSSFQ+Af0inlsn?=
 =?us-ascii?Q?DDDZFQYbTI1y7fbt0KQvHaP8QBwVquAt5JG8xn5I4w4VrhVeRwOom9b0ysUu?=
 =?us-ascii?Q?2ICexeIEXOrCbRHV0xvmd6gKzOvdSxzMMWwUtiJaPjGvoXpRyQuh+EJEtIEO?=
 =?us-ascii?Q?xxsoBS2wdl0c/kQPrbVyeLEKzmQdMg+QOnMWODwpwq3+W6VIyVnw2wxp1KOc?=
 =?us-ascii?Q?aUJ9qWOLyagzJbyoBm5TOyiGohPXEhowKTYzhSel7Bb3wGnYt0k+dMDidzRn?=
 =?us-ascii?Q?p8zcoqk29SwTbu6ez3jaY8d9bfY6DDG0uy2nqLfM0JLg1wBOlALi37ZyYVMv?=
 =?us-ascii?Q?SUi8qpP+gvsxqXGgFM/RZVXi829Q1fw1SmblqogL66LRnw4FJcniIeTx83sD?=
 =?us-ascii?Q?nplaPpqKVLH8YCFkAvSySPKJaWxcK1YP6D74Ua8vgqR7kW6IcCI+hLP47tv/?=
 =?us-ascii?Q?M5FvI5NGUZdgO/5Qb75lgPS/iQePPmSQEqRcvPFv8eMHO7qxjvyw+MXC63/P?=
 =?us-ascii?Q?oBmaqik5IshanaEwrBP0wi0OwOA6/KrNiSIBfEo7UvwIphb9gUJlfR1wUNx0?=
 =?us-ascii?Q?XpHtQIjNI/IpVQyeCLJleSfjeclguy2y3ZTtwbrjggDQZ80W8qwA3qJ8DV1X?=
 =?us-ascii?Q?qE/5mVpd4Ck09HN6xgygr1UtM3RBeXoDoKJIsw+dlS9dNCJHNSx+NmxoBJvY?=
 =?us-ascii?Q?0SJEk7HEKPYURdlKaGJsu+5ybyFJ+zK83M7Rx0IePUPJ1fAlBD3tcFSbFK7g?=
 =?us-ascii?Q?P6PtoEEpaEvccQL92aceWsNg/47L4dUk56Y97HkAsq1fpAIhOxFmHZ6TpS93?=
 =?us-ascii?Q?d316SjPdiEzRv8OPe/YIcvD161Ai8uervh7KAKxtXu8nXR9jIh206FVuzEQh?=
 =?us-ascii?Q?0jmiVHhs1pE59/t+B+Aj9TabR2YHSH6yi+bMfgJrMOr8f1mY3U3OTj77r/ql?=
 =?us-ascii?Q?GZhTrhmwWHazngs/TCkbjQrZOFIgAmENdyNqVIg7LMo1e40rohCqli64kmIS?=
 =?us-ascii?Q?6SVVANCXt6afbNDZ7Dtia1a66lXuA31xS6AaIYxzw2C0AgEECmDz?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f103a86f-67b8-4a0f-4d11-08df600f2787
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:37:11.5427
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h+T3f6pF4R9pdAO6uxTGHitK/EPNUymyiMTwumq9FjShMhV+GmGU3eNhJTX7nvqzD35yEceRaeXrIXy1Ie2kE1uKZ/uECsTtmQRPsoZJNtGSaFSW6xcmPZLSHXsKI3cQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0546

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

Changes in v4:
- Add the driver name to the subject of patch 2 (Sashiko).

Changes in v3:
- Use guard(spinlock_irqsave)(&led->lock) instead of manual
  spin_lock_irqsave()/spin_unlock_irqrestore() pair in
  jhb100_led_control(), as suggested by Markus Elfring.
  Drop the now-unneeded "flags" variable and include <linux/cleanup.h>.

Changes in v2:
- Drop <linux/mod_devicetable.h>. as <linux/platform_device.h> already
  provides struct of_device_id.
- Use FIELD_PREP() for SYSCFG1
- Collect Krzysztof's Reviewed-by on patch 1.

Lianfeng Ouyang (2):
  dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
  leds: starfive-jhb100: Add StarFive JHB100 heartbeat LED driver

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

