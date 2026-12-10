Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893434;
	b=FNOdQPVawZC6fQ00pJG5iVaWm1PfkCcRHU8br7d4h9ITIe8tmzY5l5nrk2w0J5CT0P35
	 K2C2JZYXVmQ/qj41cbYzLfEGwi16hy6cYVQFGFzNdWWToNejLq07YVhapMhINnGmTwkb0
	 rBizRWbDCiT7+aT2/tgzU8nCDWzUAVDc0KD8mXX0JM3bymsIxlacbZvV7I9G5lRKLk6+F
	 W9xSKG7f88cNyHoefN8s4zL8X+pSMLah4o4i+bhB7QZAyyofJXa26wzE+3DTSpqS0aw5g
	 LYbpOtYUnc6KNknEwCZ7FSjZfgNDR/FPdAJ0Gt0dcnBzifzP1GmLlKq27a6GwVIyV9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893434;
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
	bh=ny15CY400dxZx3u/GHhtEz2HUrB1OmSo/FNb2yB8mu8=;
	b=gh+9T4L8WkkTbZX7/18KDBpluMRCuVL9NNLAtg4ZF6NFDtRaN9+eRqqO/5E1hu+IVLI5
	 4n05MAVPb0SomrGA9lwNE0WxnQHs4l7HuK7QQ3hMVHz7L1t/gVnHKe/05DscnBLYu7/om
	 1o4Ug7t5cobQbJc7PZg5JeQzJh9MKo4kN4/e5xvBrtU++lMLP3v4ZAr4x5pFYBf79vMf4
	 teIv6KMqHo79tDkxer85Mhnm5PmJXKQ9nMYFVuChm4PYM3YZ5E6/tnzJGK2kaw9b06dRO
	 VHLKEsSljwP1s+vVm85jo3cwzr6P1pKmFClv0oTyXg7NDXDP8lZ9KDaoi8X/VnteRPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.130
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2130.outbound.protection.partner.outlook.cn [139.219.17.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23093606A31A;
	Thu, 10 Dec 2026 09:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23093606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=JvE8PqMe/B3xlbdITqpJmypZuFI7LibjwWOdhNR8LVsS/T0RyzeUla9MPe6WXHn7qSSlugJpwGhcpaB42biuYq8FqaWbKuw6w8OjYBoa/iV09o94tlgQQr1KpEaaVXsHY+wDI8JZVe174MB/3tZ28hzcWiX/Bvsax30B8tCQpFvgAnKr8Ctv1vd5LXRN+dkrdeKcv6OVuT2tzTaAn0Um4uf9m973z4J1VyDbQHKcM6JONVKA8otBMPGpYgulFLV9Seuxsnu0vlEyywv0qetcdrfLyHDvCizsBXXr0Kozqm13yDskr1nt1Np6bqe+AsNFwtBOqE1CoKh9AICCeIJxcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ny15CY400dxZx3u/GHhtEz2HUrB1OmSo/FNb2yB8mu8=;
 b=YbTvaSy1NxqLBRIQXwsdJQhlCqbxUgYErAhIJ1XZ/cFgRm3SqGa2R5ph/aD8iF90Zq1TQMLviTniOEJ11NiHwdwzyApJyxjUwKEh3cfRVITpmPO0v7IF3RwfwCJQyNZo/9L0FAjGiE0Ov0Xliou0wtAHZjpVeNdTWruosdCtt4bFt+/CK6zTLQ6dB2HYbWbt/bSfhTNhZfJHc1zxrKW116TW9A+dwbDNG54evIhmhfLwTlafQ8DNkwBDOZN1jQuhi4rN7RdF7+nRDZKRoFVWXPRnJtGR+KN41pIiU9VQjgzSXI49kbFlFdTcbSTCVn6Q/JFuq1L3lkqR0RGf4SEYNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0836.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1e::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Thu, 10 Dec
 2026 09:03:43 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 09:03:42 +0000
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
Subject: [PATCH v2 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Date: Thu, 10 Dec 2026 17:03:33 +0800
Message-Id: <20261210090335.2656-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-Office365-Filtering-Correlation-Id: 19a2bfc1-a7fe-4330-c971-08df569c7d3d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|1800799024|23010399003|52116014|376014|5023799004|261021121427099003|261009223027099003|261021123027099003|6133799003|18002099003|261102123227099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	fqZh1utZO/rvzIGFcI1HS2ghfYr3mVe9Nohk8hG+FUxsz98GYwLRFSKesOFESbo32Ro8FCZC0VjAlw8E3ZDxky4euxLwxd9vWFzOnw14IshGOsmx+RsrgTOf7IG50B/yCvCpPxfpb9g6iVd/g27RBCZCXCPgbi7o0R6+3N0hnInQtFhdmAhRwUZ6WBWDzKweJRYisPyRgz7lCaNyfqQcgG3LsVPiems+G+9JKSciE3qPaZ5chedvM0TwFC9PCqNZLbKCVW/jmqIMvWaiB7WACLuB5iW8BIphvd/C/pKhluNLt1ODLZYcdj/XsYkS6+x+2EE2BS8uhpO20N2toa3KM3opgJJJfIQP2Rue1nKt8lPEWT6Kdvs+v6fRkSWpeOtzCsBVkNiZ8zSVE9J/wBBYTEByR8o43YFYCiz6E5//ZcJc+P/ClxM5A5ufEqQYBf+aq3Km6Tgkj6t7Doli+6nwhqTLkkkT4/wVV/Z5Nxl/h3SRIw6wdj6w/JQwRfAhciZcET3LpwBzsG+qfDPUw5nTyVwGhwsTQsBvA7/eGbemFripwojarHWkEb02/Mj8uj3h
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(23010399003)(52116014)(376014)(5023799004)(261021121427099003)(261009223027099003)(261021123027099003)(6133799003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?q+3IX10CA9JOhafZvblizrEYU6jD2xExCLSFfydvKPdqkeJdZAAmlrMuWAJ9?=
 =?us-ascii?Q?cq4CTBGgfBXYJeTxJa5teP5cnDW5AkKB25d+PsbCeyjmAoDI5D05qwm/ANeC?=
 =?us-ascii?Q?J1jzX7COKVoEE77cAn8Q71NI3yZwhcIPOUYN4EFq7OTnSlr5VrYgYNiG+ZTh?=
 =?us-ascii?Q?dXi49RexvHp1OjnSgMGKUX+qVv8qANC9yKLndbbmVuocdIFTwRZ7a7daEQ0f?=
 =?us-ascii?Q?ylPdInxFnGam0O6dCnvse4XN16X+A1s7MLMW+PW6e4J+9e29OK7nLBiSrVAo?=
 =?us-ascii?Q?vUq2gjqD6X2o/1NgLjGOSdaLbsuz5S0a3XCXilyYZgic1jVPWs3jnKfJi9Rt?=
 =?us-ascii?Q?n35sH+zKSRUBi+XML0B8njnY95g6Q7YFXlYuDfpcYjs24UG/VeTAPCyNDU6p?=
 =?us-ascii?Q?5jRwMwQ8Ho7JpDr9RMa6dh4M+5FZY/wnC6qPKpz973Ss5UWbvvxDncNYH64R?=
 =?us-ascii?Q?0AWVBTEDsDW5TCZ97+E7iow9ZCSZRYvpDuftOmi0aj+/YRsx8jE9CueggHzI?=
 =?us-ascii?Q?z92o13fLG4kA7Y3jJTBTh60IikwvaKO7tl0iCCmidUCTKwWxChQfvDtvHQWT?=
 =?us-ascii?Q?jiNerkcsZ0WC5OavlKtPvHYlQB9Cw/X4t5QvqFo8LlQGbPvbu5Fy5hn51oFj?=
 =?us-ascii?Q?LoumveVmqJpJiC4w2RC4DCg3wDS4Jew7726rc5fz0yhsNSqg8pcD6xgffxej?=
 =?us-ascii?Q?NsaVR5Z7jwjAjyLQ7dZxqoA51Y//h3xcurDYmlnbEEqQhGBeucHtU8qYFabW?=
 =?us-ascii?Q?4yTtyHELBZnkIV9uBoyh0xtQaBsryZnD3aYY3iXw6/Ob3aqzSfeHOsxTECzV?=
 =?us-ascii?Q?xu3OAykS+iJDodH30wRSZpJ5B0+PDpk8cL/a7h9I/X7nPXLjr26XyhG3NUkH?=
 =?us-ascii?Q?6QMQW+OqykeqYormBGyITATanhc4ExC4e7iuuZbpP/rqxABjxBGfnSh2RWnt?=
 =?us-ascii?Q?UJn+289NLanaBY89Pfg0XHhttKORDYp3KhOS1OdFJB1yJMEHOi0gVKmBoYex?=
 =?us-ascii?Q?NfWAgCgGPs8c8hEoq9fhMdzRBtqVXkukEF6vZ/teuzpUQgcKH9nGoFHF/ZYi?=
 =?us-ascii?Q?sXTpvwF7hHoXr+F+yUv5Vu8weMoByBgoleBk6DcnTIi35+BoJ5GyB8ohgbmi?=
 =?us-ascii?Q?Orbt7eHauTV9tMaoPrm+QMH/5wzE9/g2BNvM7BN47UXirBVyQjfKAAQM5kjJ?=
 =?us-ascii?Q?uio/Ra9TUVgWuyFPPa/mNb0vklcmvZ4TeJxnwlInwVqUz6SjCAxVSyChFhO5?=
 =?us-ascii?Q?nyBnbDI90UuH81qhV94m3xKG5W/eJMWQQF6HBkFecxmwScIBdwhK2SfSaz3f?=
 =?us-ascii?Q?zWTsuihnMOjjs6Ysr5L4ixEnxCAenqd6gefIb2cHabYm1Pv1VgO399q/KnAL?=
 =?us-ascii?Q?Oquadt1A669igAA6Wm1kqOCJg6MRlWn3QMYIlWiwVKqWo8Az6HwkNvX5GY5l?=
 =?us-ascii?Q?03EA84hkjm1ZXbxT/6DuNuqMv8cn4sRWp/ff9IU+3tb6M0jnZDxoULIpxYo6?=
 =?us-ascii?Q?uhjHwGlSU+o4X59oE08rZL65pmy2rivZUwQu+YzU8nfzslKBQilPyffMydPh?=
 =?us-ascii?Q?JlVMD54Hi/o/MnmrRwvTjxHoMSqthVqi3AdJ2JczhmH++/vx9pNo3ECBiDkK?=
 =?us-ascii?Q?rCHuUYHcf4DDRP6VFVAp3Ekn3kEBM9tc5yMGAdvNvaWRIasPmre1P1gWrVdl?=
 =?us-ascii?Q?jvWR6mu54c+FZPsUqB968CBDWDhfD5okblTGVBtQUxq7qXJbVqLkMWVKm77E?=
 =?us-ascii?Q?7W2lGGJnpFgPlW5aZgAMhQFiHXQ+/L6ULUuYv4MLoI4KxqwYE0Tp?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19a2bfc1-a7fe-4330-c971-08df569c7d3d
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:03:42.7822
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N9kHUX4P/KNycnGaN+boslTMJJO04iZRBi4X9DQ9wA5xNZZPSkUdDMzqtb0fk5JBuEuMoksZyenYjuCsGeLEf9anzQUNZxFFL9O+dbaoOHwxHYpORvLT8FbIgErvHiFk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0836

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
 drivers/leds/leds-starfive-jhb100.c           | 297 ++++++++++++++++++
 5 files changed, 373 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml
 create mode 100644 drivers/leds/leds-starfive-jhb100.c

-- 
2.43.0

