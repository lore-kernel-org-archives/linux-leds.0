Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219491;
	b=2g7+EXvZilSyWDV4Ls8cpmy/GBWBA3eSJDhGrJIbkKePYl8/HyTLCCTXJhTO/BuO3YSf
	 UeCWCo3PsQWjiiWzEVLyJtTOrovP/23XM6CXT5wRtoTCVlzT0HQ6KSSbAlWsusLE6wiMf
	 doAcWAZNnmlAP6okr9Rz5u5c9KEr0Efky+V4RIsGXAyZSY2RpdHb9KW2jFauqfLnjJpB1
	 UHdiZnDrFyeaeBW8qmoeMPkR1XAGMWYoY6MugK0tcvq2QwBqMCkqLfSFRW/eAh816yhCd
	 i093Nw4qM2BRcpzxjNTi3Hmb4O2w0muxeyrDsIq8Pk5Brk3KG56pc3avV3ayo6a2Wxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219491;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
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
	bh=Xjp7XHWNmYsxshFmf7S2ET+teBq5sMusFhExRAZT7sQ=;
	b=Gvs+TMfZS9hid6Img5OIJiSf5zyBWUuWhoi3xG0F+5JgOgyDWr2jo/vnV2JyiLoCyoym
	 JDkIjG58nYPBowVoOdLOga0hadep7+d9IF5VWJrv16OkpEtDRO+Tqbu1OWhkNJsbW9W08
	 AfJIPkk6D4rVH6EYD6NYTaSKrUN3e3LH7EDSq+HlGqfrbGRkW7NN/8Gqv79kqGLbn3D41
	 QCgUc6+AgF3F84N01Zs0CRkeEAmiE3U66sTaIh798de5FopLwhUSlZMibZZqaKNQD1hAr
	 eNHSceRrl2917577JbHI/+ZnQD1eVnn09fEAr8QUyspoDP1NobZ8EcniQEI6raB4t3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=mfHsWUwN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.53
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010053.outbound.protection.outlook.com [52.101.69.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C6B606A32E;
	Wed,  2 Dec 2026 13:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C6B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=mfHsWUwN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p/pEb6UFu4kHOkFU7PIKwFp0PCcd8OokLLoVlHFl/L01g/xh8DL8l7FlcY+YOyDAsgR2NEXUtSnRLwluBdtxiGKLQfCkeSk4P24EdiPbbmweF5lXKpjY1FA4JSQil8MKgmQEFwnqBfG54uXQPZoQyIMw35b8nJT3VI7XJDxp8xrEDQi7XebFzN5ersdO1dJQ1TIeVYMHiqplkQ+puoftyGxumeNcZHf/YTeINLAU9yhjzpjjFWWGoyQ7L2m1SdDtYul3VGZkODTcZU/aaUlwZ4XBa7lcWXZYYHi9CjYV51Qp0031tee9pJfVjjox34HU/WnjQ2WYxvVTiwCJHfgkNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xjp7XHWNmYsxshFmf7S2ET+teBq5sMusFhExRAZT7sQ=;
 b=o6stZ7+OUXY5hvyNhcPTxV7bFw1EBbpC6qZMsh6yg+I1frtmujBdOwUp1SuFFYBg04dlwDS54fYrs0PT4RBeBkvDbxlA2RhEnPNVQ79GKkmN3Sx7QXW7R8CHviZq7jPsfQp2vm2hz6FPvEok5IqNRQx/qoQ9MjQt6a4WnhbuuErw32QJfYnbTUbUWGuZFtxW9nN7K9dSVefhN1ZPvHCPqQEiMOcArfl3DUE6ceXJLpWhg8gtXZ+z2nhIPjV4F3sR2A1UkLbHQaG7L0xRrfgRFDU92FHpurxEQP3k2H7+D0ZH+0h/Nl9SnjOdXRhgqmxKt5gnA07wkbtT1ma76KoYWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xjp7XHWNmYsxshFmf7S2ET+teBq5sMusFhExRAZT7sQ=;
 b=mfHsWUwNtgV612izuEdjFPWmG3ofOeGU8MkBQwCDm/XRyL8gJ+kxkVLLgnjeuhEOWlk2zBM0vMkKrYLac6bEUauZj3FV9m4CQd696oHHf912OTmSa25D1CGPnW0kndI5BZF2ySHbLx2+fmPkj3ZE+JGpqpoL2IxP7eiZB9eMDII=
Received: from CPBP307CA0004.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::13) by
 GVXPR02MB10666.eurprd02.prod.outlook.com (2603:10a6:150:151::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:51:25 +0000
Received: from CPH1EPF00000528.eurprd05.prod.outlook.com
 (2603:10a6:380:1:cafe::ae) by CPBP307CA0004.outlook.office365.com
 (2603:10a6:380:1::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:51:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF00000528.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:51:25 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Wed, 2 Dec
 2026 14:51:19 +0100
Received: from se-mail10w.axis.com (10.20.40.10) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Wed, 2 Dec
 2026 14:51:19 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 2 Dec 2026 14:51:19 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 1CC3928D8;
	Wed,  2 Dec 2026 14:51:19 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id 1819661648B9; Wed,  2 Dec 2026 14:51:19 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Date: Wed, 2 Dec 2026 14:50:45 +0100
Subject: [PATCH v2 1/3] leds: lp50xx: Use an unsigned component index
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
Message-ID: <20261202-b4-leds-lp50xx-default-intensity-v2-1-786f9b0e39e8@axis.com>
References: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
In-Reply-To: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, "Jacek
 Anaszewski" <jacek.anaszewski@gmail.com>, Johan Adolfsson
	<johan.adolfsson@axis.com>, Dan Murphy <dmurphy@ti.com>
CC: <linux-leds@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Pavel Machek
	<pavel@ucw.cz>, <kernel@axis.com>, Tobias Johansson
	<tobias.johansson@axis.com>
X-Mailer: b4 0.14.3
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000528:EE_|GVXPR02MB10666:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f6f8124-d13c-4a93-1936-08df507b5b54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	J/VGBblaOZU0PRI9p3b/Amtmwt4OHoSJnADdPIKccd1LNWX635QWjMNoPawQ7+PiLYJ/hYrBO6xB0rAmdaSPOUYkM/z6nSQjq8aX4IUPikjwq+s+xMZRAIpODAflKb2y3OGal/YIFXQ2J/7xWLI6QvNs77yrqfwkMNOy0jy5mn9bFxaz5zLZKQQalOGzrTBEqQ55BYxzfgX6GznUPWGiNrrpnVoo+EkzvM1JhwEJi0cHUxAo2pB1FBIEB4zwMHJzSqZ2MdBNfLs5/FDkmP/TXwnKaY79T/Q35aeIrYd8qvvEz8Trg61aDrHnxf4uVhLMrCe1eJDDwpPsiDZV3r+Dt56Ugj2dzPUbkYqwTgSBQybv9s6eyPH83T2IzN7FXDHYT9Bd/MLMIATEvMhZJSjXl8PZ4SD+PSqxUy+oyvnOwmbA4FabYuGSxLFTZ7KCAoKOm3/KxYfGXFNzd+EzwOUEdBDOMnX1wwqUE9Nfh0z5wXK+ULj9jm/mFueJHz9YnyzrjOG4eh9piIQJB1FHLDHe5Cj3rKpEttma+9Iv/GnP7BuURLRvv2BPy1r/ZFo9ZRkbKGpfHzruD7VGON4kdd/p9IV/CTkIaP83yCd4QfuVG/cBjiZ3UKeih/8BNjq8kFDw7SEHJa+m7HpwvrQOcwOR/4i7htyoTeagqy5s9ogD7Ls=
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PH+12r6etwI8n6ArjZfFBAoDDJFfYPLP2OgTJvWCyk9B7oZkMNGcU+Ybpol9Xh3POqRB6Lf6pDBT2JL8bT4saI5SaG3TIwn4CHCryp/BFx1P2Rs/Pt1S7FMME7B0077N5xP7H8hN3HVpx+kEoyqroScy+ddQhABmdSFHtGhPE7MyTNLLmZ7zGKfvlCzE4f1pFe/HPx69x3YtMyvz+Inxp6Z2LNrJ2nttqRwyo3lzehbooQGPuuUOFwkO0LW0HPZClqGt0FYg0Dhd3lwCacnc4cMc6UW3yQlJ4SWL/fu/NC3TbEW0KNXDKvTInqKla76edRYXE3k/YARrfM8fmPqFQVOFFTxvEZz57/6yihJR8LNT3nEUKO1aUvvScIp8GTjns6pP8OViGdyC06RnChlnhdSXl9ETCf4ms+FyAUk+1OaXg7YnAvkjTuOtH0nE2o+P
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:51:25.3142
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f6f8124-d13c-4a93-1936-08df507b5b54
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000528.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB10666

The component reg property is read from a firmware node as a u32, but
multi_index is an int. A malformed firmware description with the high
bit set is interpreted as negative and passes the upper-bound check
against LP50XX_LEDS_PER_MODULE. Using such an index then writes out of
bounds at a negative offset from mc_led_info during probe.

Declare multi_index as u32 to match the property reader and ensure that
the existing bounds check rejects all values outside the allocation.
Update the diagnostic format specifier accordingly.

Reported-by: Lee Jones <lee@kernel.org>
Link: https://lore.kernel.org/all/179442102947.44545.9103121805533352120@kernel.org/
Fixes: 2e84a5e53742 ("leds: leds-lp50xx: Handle reg to get correct multi_index")
Signed-off-by: Tobias Johansson <tobias.johansson@axis.com>
---
 drivers/leds/leds-lp50xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
index 20bfb315bda1..4d4ad0db96af 100644
--- a/drivers/leds/leds-lp50xx.c
+++ b/drivers/leds/leds-lp50xx.c
@@ -506,7 +506,7 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
 			return -ENOMEM;
 
 		fwnode_for_each_child_node(child, led_node) {
-			int multi_index;
+			u32 multi_index;
 			ret = fwnode_property_read_u32(led_node, "color",
 						       &color_id);
 			if (ret) {
@@ -519,7 +519,7 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
 				dev_err(priv->dev, "reg must be set\n");
 				return -EINVAL;
 			} else if (multi_index >= LP50XX_LEDS_PER_MODULE) {
-				dev_err(priv->dev, "reg %i out of range\n", multi_index);
+				dev_err(priv->dev, "reg %u out of range\n", multi_index);
 				return -EINVAL;
 			}
 

-- 
2.43.0

