Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241191;
	b=wiJy7UGMYliW/PogK+JwPUhsDAUJ5hmQ1NX3+dQI5it9SB+SsDYy8U17d0McrJqMDO/T
	 TC3W0RW97IKxUlTfaSsu949RyetDldK4zBFWSitwsP/4NWkpOyDWd4Oe4omnN6rNtjgXJ
	 R1f2Vjp7TsqVXHyKIObI3eT7kCbhto2lqHVDQ39GTuiB/gSLKspSn4YuGYWzUmqq+vCGg
	 XujAdqoeKTPfAB9auY8y32f5Z0fljt+ySxvnNrBkn2hDl6IY0Xsk9ZdldEGUQApF0v40J
	 jeOXDJoQLZ3jwjrLfv7tiMdvFoZi5Ml0vAMFcf2d3CXbU1cnMbauhCEtjOMcpieWBmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241191;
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
	bh=KV2+xOh8OdkuXxqC8am40Qv2zTdpoMuSLNUvM3IhYFE=;
	b=QFcN2TGQuMCx7f+EJWEny7knX1mO7peqQqniVI7CDow2bL+uFx6sNAcCMp3+IOPBVPq6
	 QAaHIw8G0SC21xF4llIacz2RC+DtSxMPx9xb1V+AEXWsMTygMGM7Jst2LAYWcpo8/npa5
	 dGoGNry1VoE5tjFgBt7uoiK8jVjfG86VzdzA3kf9a92LcpjAtwtwGY4q2qs6G5iqsOsUY
	 KFaz6lOUytTCUiiRZRdekZZA9XB/CN9YHmnEXwnn+LPKGwUnOEACKAy1UdQsyrU7TkW8s
	 qfSDQ8fkJEYlCaoxKnZjTGzTzT1tWoAALO7QgX/6hzSYkR3Gr7vwbo69pwa6acKCsFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b="SmlxP/7w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.34
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013034.outbound.protection.outlook.com [52.101.83.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34A4606A32D;
	Mon, 14 Dec 2026 09:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34A4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=SmlxP/7w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QSOWJFD5Oe7VwP0w8V1pZQ+ra/7WCwKQLsKFnuOItKoO+Zu7i9q21Mm3B7UG5a4dBFK2NYdXKqfREi/sorSFcrDozdIytLDMSDc5oyOotsQIIkB2DIcpWTsmJE4Kzod5VPU8PNvv3zkUs24xXOKeWohX8X2sm/joFRCW6sQGyUtJIqVpbWw43JYRq2do+8QOUXT0Keio00gNSqSu5KbrcIjcHgzEVwfes7cAOOEqSSD2LmxCNTDcAILsEtBZlQEinj7Zv1HGdCb4TO5XJZgDgwPo6MO70AcVHMyDn7LX6yYwH2NKicVqBbwnKLKBRAnsTiDmzGLw7lVM065w1g1l7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KV2+xOh8OdkuXxqC8am40Qv2zTdpoMuSLNUvM3IhYFE=;
 b=CoVwaHknJhxx4tyR2wLhkey+lcyyH6eWZ9VklH5w3/bMe9tA9taaYqdVs6YZ4ZhC9TY7gh6DqJmJHboVQYCrKMAK2ODKcXBUyNqZQVxcrVsVhUuTgDr7pRNsNmfOZDaYqnfdCNxE598M3o/i7gcTzy73bpXRzbyw69BuyufE75alnHwRlm+RFmkNc/4lGuqcGs4J/G8fU6UUr8mox1E5lc2E/NcJBI3xnKzZusauLlUZyTvDEhVrJGGb+/phBZXJXPPvbUU4pY8vkbTY2RsG52xcaeWjE4lnxJ4kaQcXmGmeddr/Jwp6vz2lBRsxS+KqcOU5heJVvgmJnKiTIRCUhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KV2+xOh8OdkuXxqC8am40Qv2zTdpoMuSLNUvM3IhYFE=;
 b=SmlxP/7wNsPtsxSZU6pCoUE04X5sr6TwbPZMYigvTEiSIQw3+/v4lAtGFeQTdpezDyZrnYpa7gZ2t9Kn3vea96t0iiJohoHPnvg3l4ir7/gr97apbZn36yUR6GJg8y2f171cKSlIs7Abo+jmYDDcVqj53pGaF/D5UGJZHkkk0yg=
Received: from AS9PR06CA0410.eurprd06.prod.outlook.com (2603:10a6:20b:461::28)
 by DU4PR02MB11335.eurprd02.prod.outlook.com (2603:10a6:10:5d3::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 09:39:46 +0000
Received: from DB1PEPF000509F9.eurprd02.prod.outlook.com
 (2603:10a6:20b:461:cafe::30) by AS9PR06CA0410.outlook.office365.com
 (2603:10a6:20b:461::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 09:39:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509F9.mail.protection.outlook.com (10.167.242.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:39:46 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 14 Dec
 2026 10:39:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.3.243) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 14 Dec 2026 10:39:35 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id D79F4274E;
	Mon, 14 Dec 2026 10:39:35 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id D40C9613A9AA; Mon, 14 Dec 2026 10:39:35 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Date: Mon, 14 Dec 2026 10:39:23 +0100
Subject: [PATCH v3 2/3] leds: lp50xx: Reject excessive component counts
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
Message-ID: <20261214-b4-leds-lp50xx-default-intensity-v3-2-714b24cdf117@axis.com>
References: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
In-Reply-To: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, "Jacek
 Anaszewski" <jacek.anaszewski@gmail.com>, Johan Adolfsson
	<johan.adolfsson@axis.com>, Dan Murphy <dmurphy@ti.com>
CC: <linux-leds@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Pavel Machek
	<pavel@ucw.cz>, <kernel@axis.com>, Sashiko <sashiko-bot@kernel.org>, "Tobias
 Johansson" <tobias.johansson@axis.com>
X-Mailer: b4 0.14.3
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F9:EE_|DU4PR02MB11335:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fa1d955-6617-4c7f-3e45-08df59c630ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZBCUD/rEdVpDipQTE0ynyZRsvlhZjWZ8kqB7aehxHt/L7Z680ZvmyHnLFdvX8MG0UlZ0HXpgbPtQ3F2WGncyRTqdXF3XkzagAb3++z5uE/o+5vzr9cwFw1xPpQ6Bpw3AxFYmCm5kU7putuXEi8iGN+QuyMrPeRufx/T+/sbIOZk0NF0Z8usZ+QtOxmC0bG7QjUeNRX3adeCW2JOtPG0agPQfy8fl+ts60e6NtZ0h6k/e7ga9jTl6Wlgm1PyomyVrTSpslUenuCVVGLXSJyTQuACAAuJs60WLZpV5ayY125WmEyN6nj6YzohqY4SiAZ7E+w4JB6WPzZ8YNSwf/vEKaQZRvaoCvH+9/P5uMg4TWS/dlYnr7gjoPAUkPAOXeTVhReFFWtEcAUgfNjhE1JLrBitMwBm/QHKxHNbMj3RUvBo45mN1oqIyxLPfyfgHqqmiCcTHsNMWCzgnF2Rk5piuRKn+gQEVZxIp6ugCj0mjBlg7UOYxpieIGFvN8TXmCZ0Gv9zGi89MjX7YB6NKDZidJNvV++drA3KzecIheypUGdbIsUskeBoHGaiX2/a6VQD9El0ngmJ743Pj1FOwabHszZJTLJYDneGKcIWgFq9nYU8a2w1lFDMqzdrJ8a7e1mImVr4YiByAVXkoPkNb4EWzUw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bljPKT6xEDd+atVp3/HfDcGyipQ1T9D/cnG44HeQy/xsSp21l1SRf0gqSPH3sAnDAIZxCSipE9paWMPejgEfQvG7O7vRk1XY0oCyi2mrw/lG5ThSp5bJ6XCsyp4CsI59jGrhyFhZ1AU5lnKFjKeZruDL8QusrakO9ShCPn0XXTX1jC+vNHUt06jVa5HL/W0L66wkwX+4tHt+wzsGvikx1QBHXQpqiEMyO4TOMahSWUB2KzNuTIQNpfc8pJwBKnu9yHcqt//M/bo8xHDpUoDiq/3LaGutcB9HhnuIGtQSbgvNJeB8V7Temg14BzQecEZ5tQBw/f8/6gLvPyl+HaarVg+O8KzHeIkmKZbT6qv0EH06jsK2nHxKDSBVtSjselcXetNtoo6viSED+LzFU3aWzV9z3APvnziSymRvPNVClQIyYX8/+uiwqHzXeP14NE4W
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:39:46.4331
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fa1d955-6617-4c7f-3e45-08df59c630ab
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR02MB11335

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
 drivers/leds/leds-lp50xx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
index 4d4ad0db96af..ab69ac962e4d 100644
--- a/drivers/leds/leds-lp50xx.c
+++ b/drivers/leds/leds-lp50xx.c
@@ -496,6 +496,9 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
 		init_data.fwnode = child;
 		num_colors = 0;
 
+		if (fwnode_get_child_node_count(child) > LP50XX_LEDS_PER_MODULE)
+			return dev_err_probe(priv->dev, -EINVAL, "Too many sub-LEDs\n");
+
 		/*
 		 * There are only 3 LEDs per module otherwise they should be
 		 * banked which also is presented as 3 LEDs.

-- 
2.43.0

