Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219490;
	b=D35Scj26mfjh5AzI6nc2ZbO9uT1veKEUhbD/pCYk4XcIpWBGh8wTR6rwZuIL7No0qAoN
	 DdmKZJEZkx6JEtGKYLv074tTxle1eYZ3fKf6FkSN24z1RBbJ0w6qeiJPVBgtFi8r6Dwqv
	 JPSr688QJvU+SaoCbDWyAFoKiwwmAVxuQ1jeHCvQXb2pOv+A3xoIvIN3E2AIM6IYVjlPA
	 3npUxVLi/wwLd02Pzp5GJjJfUChv+0kMDqnXxiGosIIAK3WWIRW/YceVX7oMIL/MuVzR9
	 K10yN1cfCQQziHXAb0nBc8HG7ykV7fFhBxKDPeLxiEJyPXp6DLOv2SjKW0g5apMMwVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219490;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Shu/b6pKPIqtxbyW/84hiaCw8uL/rqrfcggvN4lPkK4=;
	b=lhFitSg98cSWxNck5P1ppfIucd3Jk7l6/TAtnq8yA8ZefTd+b3v1mc7AxO+zQOzYFf6M
	 3i423kYvhwVNN1Wk8kH96WKMzA1jYc5XE2A+644I1FcX06qQLWJ7eIGhUoU1e9t448ZbM
	 EXmH+imSJXrA9EAxLQwdzKD0yD2ShiMKGL+ZAG+ZwouL4c08GXHWEdhJDEr9+yWidQ61s
	 ynsoRBBtjfBkXUhcctl2kmZtaGbqwyTXAlpV1kBh7VLjazOVVjXH0SI+yjq2VzWPD7F3X
	 IDjhEl90AkxtRXtEZSgC0Wsg95KGTmDxtenhBrJ7K5+BVhyxD3Um8hD9YgPiLjcR8jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=PtGWbPEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.1
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013001.outbound.protection.outlook.com [40.107.159.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C8EB606A330;
	Wed,  2 Dec 2026 13:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C8EB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=PtGWbPEt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HpB3qDrSlWJS8BB2kpQEkb4gDuuToasFaXWCk/8r/T0fn/W9qHlYfPlXep/KBMNinlowBBLVXq04O6wlLy5L8esXlXMalMlbNLeGfrwCVN6vMV1NkAiQsrCuDyzyavEwqO0Utvs7tb1eTTTETCfaMJcTtHwHeUQEfzM4Cx2MPcbPtIXM30P2rB13TF3D/J2W1d7bMO1FutzH58t2EXO3PO8fipXh1Ny8hfE7iQ1vg0cEIrDkm70eobd7MplNRNHc1nQ+dpN4R905gCrDPbPYDBIDaMpFuxBV1bJpIRoiyAPGtmEGEB2ONomGI1FOm+Hl7jdGpL2gKzTdMUpM+cbiAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Shu/b6pKPIqtxbyW/84hiaCw8uL/rqrfcggvN4lPkK4=;
 b=YZ63cmwt++bCS3iExXY2t77jkMgMyuAEsglfHK8hn6WyomCQkXFC4s7Zt4UBNDSQGSwxDz3CvVZda70NBFnCqjUL/lyD7T+/41yk0pWHPqzt3/Dm2MoJRMUmBPkD0Hq9Ep7pPVZ/O8fjTi2UWRTRInZjrNTX4pY0d+Dhbz9whkJava8EPg7Rzc+MAakfoHOzXKgEpiiLXBX5fxhHwCflLmDonsxJp6wJXyVc6y51Ve1hubGElBuxT7dDhi9wOnSFej0mzWcoJELSUdere9++mY7xQ9fGSrbMDPo4deGLBGNHMhCstAOPRBvxcFSAruK3/IU7ngESvn/MMaJmTMVd4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Shu/b6pKPIqtxbyW/84hiaCw8uL/rqrfcggvN4lPkK4=;
 b=PtGWbPEtj78TNJctac0HwYKfld+Y96SaBbCrGo9A0bzKttiTeqhtopM5A95J73qRbBMN47Z8maEWn6zr+HAwKU9HgXlUHt5kZ1h8/qInLkBXgTzibpLOYe6l1eWSf68Nbz6tr+aK0lDSYftI291s83AyWkWiWaSuY2ag8JUcPRg=
Received: from CPBP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::15) by
 WA4PR02MB846666.eurprd02.prod.outlook.com (2603:10a6:1d0:109::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:51:22 +0000
Received: from CPH1EPF00000528.eurprd05.prod.outlook.com
 (2603:10a6:380:1:cafe::29) by CPBP307CA0003.outlook.office365.com
 (2603:10a6:380:1::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:51:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF00000528.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:51:22 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 2 Dec
 2026 14:51:19 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 2 Dec 2026 14:51:19 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 1D85C15EA;
	Wed,  2 Dec 2026 14:51:19 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id 1A0DE60A9580; Wed,  2 Dec 2026 14:51:19 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Date: Wed, 2 Dec 2026 14:50:46 +0100
Subject: [PATCH v2 2/3] leds: lp50xx: Reject excessive component counts
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-b4-leds-lp50xx-default-intensity-v2-2-786f9b0e39e8@axis.com>
References: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
In-Reply-To: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, "Jacek
 Anaszewski" <jacek.anaszewski@gmail.com>, Johan Adolfsson
	<johan.adolfsson@axis.com>, Dan Murphy <dmurphy@ti.com>
CC: <linux-leds@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Pavel Machek
	<pavel@ucw.cz>, <kernel@axis.com>, Sashiko <sashiko-bot@kernel.org>, "Tobias
 Johansson" <tobias.johansson@axis.com>
X-Mailer: b4 0.14.3
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000528:EE_|WA4PR02MB846666:EE_
X-MS-Office365-Filtering-Correlation-Id: d9ad6f60-c4f2-4186-580d-08df507b59b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	NDZJnCNrWVqdGMWlKG6FTRcWYDaPPvKo14dfC8Bq8mHbx6hpv56PX2gCYxv/Hva+Ss86cmPNjZEEMUTYl06Kc2UNn/agslMW7s9vglk9tPC+ryJ0oT2i1LfBXQc4mtHhss8NS9piyRIbAE0r/vdxcuuVKZA9abMDn/81Op26NPfW/blzrZoU5VfPXIFf+CZ6XgzwJu2S+I+RYWm/aellaslVfcwgO95+8qS0vSVZP8zjvqivN8YrXxEwLV7Eryvq+Y/0Jhz8aYEM1r7SHhYUNg35x2yCsqAK4QELwCB6snz/RRcmjDUuf9pu2NLoUB3Q5Fer9kvzstK4V8knyiHUpCsgsHduB6qHSXEMIm5csP/u4xZD2eCvwpoBivrmDh5xcAHT3lT7gC1i/mfTcBkEOB1713qzIaToOneGd/kL5jKCihrUWV/qIk86JNG8n9SbwITSt4kCym30UuXeW+PjJ+BDUgG9tgbZM3VpVqzkihErv9A8ffU4uWmKbULhIrVnURLjacY5AV0dC1I6pCcoMCHE5ZREuz9TGUKF4I/45K31O05gZE1AqH+OGmTPj9NgraTwtshwuT6leY7w3/0BiWXcOuvI/ASaooTVWFWyMV4ci8qXHHdsWcsDJ/u9qU/nvNj10wjHP2uyyniFpD2acw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JLSKXQqYkqvCRiOrHHHp2mGKw4ZffYIeiqAPAtcRZw9fbaYBqyqgLE84LlNjaOo6VKfxOlDvRJEvqSzEmbsdMFUKJZkQ2vhrRMuEzx4hzg6AWL3ttcboreHdKffG26VJ8/cTn/UhAitDJNAouY7pIxhrBkKwF8Lh9lS+mhSamTPrm8dhASm6XDxA8ekcIFZpRKozWybQrFsZcSm2XIh+YpIqJI8pz85O8Is6NwiDOsl/hzRwsAqac9D6dOH2KSafLZ4ap3NAGejLdV2m+TKIhzhw/nAcn9rNsqn2AkZPpeqztDBa3wzk4xwR00F79p1yN+B25guqQkqd9p0GCpOJoGd5WEDGcMD/+rkCX4ONd5+KAlP2HSjFukkEik35w5qj9459NYebo6UD5mGdLljUoC4I5c1gP75kV92FuHdRxiywAIVmSvSwbr/9IDkoOeWY
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:51:22.6171
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d9ad6f60-c4f2-4186-580d-08df507b59b8
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000528.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR02MB846666

Each multicolor LED has storage for LP50XX_LEDS_PER_MODULE components,
but num_colors is incremented for every component child node. More than
three children with repeated valid reg values therefore produce a count
larger than the subled_info allocation.

The brightness and multicolor sysfs paths trust this count, resulting in
out-of-bounds reads and writes.

Reject firmware nodes containing more components than the allocation can
hold before parsing them. This bounds num_colors without changing the
handling of configurations with up to three components.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-204991@kernel.org/
Fixes: 242b81170fb8 ("leds: lp50xx: Add the LP50XX family of the RGB LED driver")
Signed-off-by: Tobias Johansson <tobias.johansson@axis.com>
---
 drivers/leds/leds-lp50xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
index 4d4ad0db96af..4da78e6ad0aa 100644
--- a/drivers/leds/leds-lp50xx.c
+++ b/drivers/leds/leds-lp50xx.c
@@ -496,6 +496,11 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
 		init_data.fwnode = child;
 		num_colors = 0;
 
+		if (fwnode_get_child_node_count(child) > LP50XX_LEDS_PER_MODULE) {
+			dev_err(priv->dev, "Too many sub-LEDs\n");
+			return -EINVAL;
+		}
+
 		/*
 		 * There are only 3 LEDs per module otherwise they should be
 		 * banked which also is presented as 3 LEDs.

-- 
2.43.0

