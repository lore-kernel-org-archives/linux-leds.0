Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241189;
	b=YoN/2NvQVR7blnCGvP75KGzQsq7IOzmlxq8khVp75aJnY1r4aba9UmOqVYCj/v6o3Ndi
	 KcWTPEkM4MyHZug41CQZjbz4bJ9uf4psSiorIBmyYG0CJkfPA20h6YaO0RXfjMfFYZgmb
	 tJUzDDAWqIWvbUaX+8yC6reulVgdbwtOZCChP1KV1x6ZXbNZjHgVLNIq0SsDI5qPxj+LS
	 B+G+htqBnW8steGQ5S5Rey0j/olRDR2AVZRh7ArnPBU9SFEGfJWLZa9d/7ZRXKJy+x1ev
	 DzIJedfuEjURC40jgqMgfWwG7BWlRqyWVonIZYqVlvVDxS0n+yUCt6elvBOHqQqx2QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241189;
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
	bh=Xjp7XHWNmYsxshFmf7S2ET+teBq5sMusFhExRAZT7sQ=;
	b=WfVHgqC7vOaP2ypTeiR5z64VA7E4j3nOFtmCGMI+n8t9wJY0KZcysQ6r/w+icZ9Gm9jS
	 sr55sk3571iCElizQvLIBBY+rBGosAqDPln5BeFss5PYfOmCNg8W79eqwAIvxOXwcKx+0
	 J9Ulwt8rZO0B8hjS4iACFwM3V3+kwB+SzLn1c5bF9PFf5Hn6FH7RphyLfpKC1huuwRdja
	 c8pj14tXj2EBVAzhJu+virw1AIRL/ExMSYttKZc0wAjmjmdwRN5qJ8K7vmDrx+3LPCN60
	 oFD1bEi0Ey+UXrFczIM3I6gZ291y3PRTderbomiV72x+W7Hp6JbSB3VQiqyiPgfKSrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=BXBf2S0P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.11
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010011.outbound.protection.outlook.com [52.101.84.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CD1606A327;
	Mon, 14 Dec 2026 09:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CD1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=BXBf2S0P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XODLbELtDafImEZV1R4ySZEg2SokMI44zXcxIkNnAa9Q1JFYViNGau90vKBkamZCHSSsAHlsqQ5+gMr65TlMfDy5LXyGC1G1VSD5u3/9BqSNVM6OAtf0zcnP+XNJL0fWqmEqB6/UXs1P6IQQEhqvdEIrz9yDMhETFSbYpzm6wab8FJ1G3irV69zJQ6H7TxXXX3xhK09t51OPpoTV/qDVpy0z31btDMbiVUX3w4XwVwwYhKLp5tmMW3zNewO13K7IZuw/gqTFR5JLwHKKLMwwBSKsu3U7MqT7wV81e11nvgabN04TdK6R/PvMWmE8W9MCEYtlk2Y7UJHN5WXiYYBLEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xjp7XHWNmYsxshFmf7S2ET+teBq5sMusFhExRAZT7sQ=;
 b=MGyvtteOhswRCvXrpol1mgTPFILzqHovZDjcOkjS5qMVyzWKvWPOpoojN++lL/Q2eH/Ahx5iKe09Ge3PfHCdhNQBSomWo1kECGxoYyKYKnTSosY28PgxZ+4wtGClo2Zge0dS2Mcea1AKXNFL6CQFD0vXRFtogwjj8RfCven0sXMVDJXitm5gY08G3kWdo5cf0nqpUvpEPbmjXnH4QaOBfA1hi2HBdHlvuZB/XV5LQ+942SqkUd7TIOlYmaMXOkQ4+hGDVbSvtLpEStRksTvpSxg/6x9gi6jzdCprJAoAUjC5qMWNy95twJ0CZwNCFy3d4VQBYyShs3RxDI34mAcWnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xjp7XHWNmYsxshFmf7S2ET+teBq5sMusFhExRAZT7sQ=;
 b=BXBf2S0PKDwnDbx045kBdPqtrvajol5iEHt+ZcHJkW2sHgMR5X6B2b6CttPaG/bWhnkTxiXNw6hVn7AVbBxPlKsP35si11gv14NXUBTa7Xs59/j02j8mxXqwYbEHq5oB/LYRK96xL3/0V9SuZ6BsUsQq5Zp+r0PruJIn6cMaSE8=
Received: from DU2PR04CA0176.eurprd04.prod.outlook.com (2603:10a6:10:2b0::31)
 by PA1PR02MB11258.eurprd02.prod.outlook.com (2603:10a6:102:4ef::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:39:42 +0000
Received: from DB1PEPF000509EA.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::19) by DU2PR04CA0176.outlook.office365.com
 (2603:10a6:10:2b0::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 09:39:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509EA.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 14 Dec 2026 09:39:42 +0000
Received: from se-mail11w.axis.com (10.20.40.11) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 14 Dec
 2026 10:39:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 14 Dec 2026 10:39:35 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id D77E3274A;
	Mon, 14 Dec 2026 10:39:35 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id D2149613A9BA; Mon, 14 Dec 2026 10:39:35 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Date: Mon, 14 Dec 2026 10:39:22 +0100
Subject: [PATCH v3 1/3] leds: lp50xx: Use an unsigned component index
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
Message-ID: <20261214-b4-leds-lp50xx-default-intensity-v3-1-714b24cdf117@axis.com>
References: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
In-Reply-To: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, "Jacek
 Anaszewski" <jacek.anaszewski@gmail.com>, Johan Adolfsson
	<johan.adolfsson@axis.com>, Dan Murphy <dmurphy@ti.com>
CC: <linux-leds@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Pavel Machek
	<pavel@ucw.cz>, <kernel@axis.com>, Tobias Johansson
	<tobias.johansson@axis.com>
X-Mailer: b4 0.14.3
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EA:EE_|PA1PR02MB11258:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fe9a87b-7b1c-413d-015e-08df59c62e3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|22082099003|18002099003|261102123227099003|10067099003|56012099006|261028144727099003|261009223027099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261022075727099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	SXt/UPrGRuyxHlUXergX2bXVR10eCusm/3gRrcH2RW2zdDvG4NeR4j63NsFjCQpKo46+uG3qFMZe61KenBeuW2cF/uOvda/x7aa1JbXhh1cYuOUS1SFjLQhj2pvAXIoGKTF+I/hdQCxeprwvmCUeh/LPK1ZOxfVmejmSY02yPp6/ICiWyY3Z6RUWAWSxqve+t9oRDeBzZCCeJCmUnbV4nFGJheCPKZhwMIw1m7Ka1uOfUhpqfwJyr8FFwoDegcwsKkjU7zH5HGukx2s/hPdt3BcyJQb5eLyflNmJQNZVh3VfDcfW/RqjGBRmNSruC0C7qLeVT7jJQ43yBVZ8peqrWcpl8TIizjB3GMmW+T1ueScwg8TH9BvSkIkVDPYKBsZ7q4aTvXhjKvrzjylVSdDZhy91o5RBW2M+kMPqcooeLvOroU42GKDLfRaQma3n1tA2ooSQ1yjZZoXxlOj0etemy7NFEjRWOXj0JoeCf10nVO1edCdD11YG9cblfu1JST1YpjIG889l7IJLkT7+YZ6G17L2dYDzFoP0VedihkMJNfEDMHcmQmyGu0WY9A89qaYw9iVeBoEyIq/6Uq7hlRLA87CA5DzUJZ8pOe45/Cq6jm8te/tRlfGC10UUH9pzru380DcHLg3KdU212aosbiK2D/thKMF5Vj/KUt2H7fnicMU=
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022075727099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8QSy7UpE25N+WobrtQ6yUETCgb8Ic4aMNqMZsR79kDrWroWoOA0XUpzcKiAUExUBCiJaT5IB1zcLQKQSdagXTvinXAj0IlO1Vx5H6Fa6eFTY90ys1d+E1MdZhyGbkBrFWBKwbev0OuRIbZYZs772xrVrk/OTPVFRhdTwZmOaK2tnyKZLaPtzakXPi/q53OyMCRxI9wFEvoxpJNuXkRPdumijJu3vBmLOmolXCdTh0WZM0lCu83OF5KrSIeWOkmFPNIEJHi/qLDk8dWd0Y8ElUgn7x8KpEwjHEysFXntaoWvXFEXdFnNncl0bSHZN1msvotOrxGfV5M0CI10s8eFvbaxRY9kxeaUzAbZg+Hcp9ggMxSjIX+N4qrv/q7+h9PhFiTRzVrER/7vdmLEJPCjGKACBlfYkFNb+O0mUFk272kKdWwPfyCpOVjMmp+ZdFXdy
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:39:42.3606
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fe9a87b-7b1c-413d-015e-08df59c62e3e
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509EA.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR02MB11258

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

