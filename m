Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241189;
	b=Wk7IHOGWuBm/+qRuoKfVKbdwsZrmLhFBz4cZl04JpoYqQWsozIXc7zCwM/R3nsUJLJYk
	 ZDfLZlicek2zbioX7ocH1LNIqGbJnfKgdiSzT2q1AenigFz3H47N75jSnw0ESZnEVB739
	 eB1PvJFtL6th8R+1XgRYz2Xsp2Zro88u0BNkWyiDZasjCD8EPnaQxoINH+MyYODK+k6W2
	 YOeiCWNwmKm/1T8YXAVo2MGpsHqsZb2Mfku0VOnBNqUvcLZam8z0zPdh/C+AxK2mzzbVV
	 XfyB+dunWkBaRDDvI2B4M+7KVfR1zliUlLfbGCk7q6nm19bKaXts4RIMPAft0vkGyhw==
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
	bh=TwJzpccxnXSnSmZtvQHfdHEW/oNcG3kLQ53jpo3OdpE=;
	b=I1fn+5MHlDGXXbS+nt/8p7WGITTKcceIevyOHvPUfFxava0k4dchMwDCvxuQDWidrhxI
	 YQ7fw69Ykb9uxyj3WK/jFucVUHP18gEyHR7bIKiC4GjTQ1sXGGzNhn+1uXYcYFmuxF5XU
	 C02w5lncHOzMscnJHTDcn6AZtY8ab45JLITUrWLXKUwx08ruaLWj7QX5ZEYo45DO149BQ
	 WS3sBdWUwmh+jSCvDSzQwfwhYeVl17OgCZ0JNFe9MSspGB0VE66faNARMN+/kd05lSEd7
	 Es4JtEP12ZfBIqUcNmcIGEbpBWF7BEoSh0NPSm4JlTghJBC1280cw9omXyK5E3lLWig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=PnRe2b3F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.50
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010050.outbound.protection.outlook.com [52.101.69.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA91606A31D;
	Mon, 14 Dec 2026 09:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA91606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=PnRe2b3F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i0WxYJTZEwQpjw0XQ97y8Pm4WE6cOprUyEdwR48xSxHYxDtDJ3Vnp02sw6cc87GTKxugFGVyw7qWlkljrtVMEvujn6AYrpMKKQ4g4GFW+0UGOPkQRZkT4DndEQJxeJ6c7zL5pn7AeVfraixK5Zme6sHBBhkR8fhVHoC7xaNEm2GXnFMnZmd0wyzPzvOeOk+njfHCIzb/1tCSmhw1chWWxtEFaMnzXJ59+wu5mnuBryu3NzA0qmwy3uAIMkBUHl31/sm5RxVRXkV2uQhnkUs4/55YnyfZs+J7OTR4DOiEVhszcXXpphLlFrkx9+hjHlA5Zi+IYp4enoYy+oxu6A6/1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TwJzpccxnXSnSmZtvQHfdHEW/oNcG3kLQ53jpo3OdpE=;
 b=TUlKkCQBuBhCdSQhd01WEkK3YTQ3TDIYFomzoOQScQ3H0QGQAC4jDjEUwruxhtdKvDbs0iUtbLOddb79SmyRqwG+5+p3dlFji/0UFne1JOJoPinSUsuJ4tacQSq+7d9Gu/rHzCW1nuxi9h9xFc6ZYwb7Mkbaq7rCbGa5djhv4usstuWGLftgCTZMllSJdXuSIrsgDuGKsSTgYNVhwmfuvjMgnP9WEZjQSQTBvrXB/cxkZDUheLtvm7D3sQHWmpqSgIEmsvJGJylVBGIfZ2dj91CQwmpGjBNnB9Wud0gBKYl7Gmr2+t8765epu6lo3kYS954UlhyiGpaHpR0QU6upRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwJzpccxnXSnSmZtvQHfdHEW/oNcG3kLQ53jpo3OdpE=;
 b=PnRe2b3FgDRWuE+fbyXA9cQcyvHeTHxUD+ddnr4OMglX+/qrgWOrFphFXDzwxqJNsbI6g+9GDkMYexnUqn0T8VUNx+IfqcnE9usQM2LJcGTUS2iyRCEadjtYm/m0Vebb/22eWWQYCSyTE/s6nAYK9URDLMVhFssBoR1NhUiwUPA=
Received: from AS9PR06CA0400.eurprd06.prod.outlook.com (2603:10a6:20b:461::29)
 by AMVPR02MB12528.eurprd02.prod.outlook.com (2603:10a6:20b:776::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 09:39:45 +0000
Received: from DB1PEPF000509F9.eurprd02.prod.outlook.com
 (2603:10a6:20b:461:cafe::4c) by AS9PR06CA0400.outlook.office365.com
 (2603:10a6:20b:461::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 09:39:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509F9.mail.protection.outlook.com (10.167.242.155) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:39:45 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 14 Dec
 2026 10:39:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 14 Dec 2026 10:39:35 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id D939C2751;
	Mon, 14 Dec 2026 10:39:35 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id D6176613A9B0; Mon, 14 Dec 2026 10:39:35 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Date: Mon, 14 Dec 2026 10:39:24 +0100
Subject: [PATCH v3 3/3] leds: lp50xx: Read default intensity from
 devicetree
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
Message-ID: <20261214-b4-leds-lp50xx-default-intensity-v3-3-714b24cdf117@axis.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F9:EE_|AMVPR02MB12528:EE_
X-MS-Office365-Filtering-Correlation-Id: dc54ef02-7122-41cc-a72d-08df59c62fd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rPRKIG9H4KaUQipWTXGaXVO88wNP4541qxSOCd9uXGcFcwE/UGV8dO8FfwBlBXdlMoX/hjbLSelBxslvCCW5X9DibwsGwAbxx5neMaN9HAD/OiTWD24oJbIL4upd50M5YJaCYOiErb6qzV0KPICRJSSaHfxwul9gHjmqfvlSQU+IHvuCKDMmAop9lhpJe56lLSoE9HTL/kPMlEatrWc5N8u1CfIWMkb1T3Gw4B6DDUXeni+gP2iEqeJTex524zlitmRZQrTgSzVN+TL9iQnQ5l6JEYeTB8/cqfmwtYhxRXV+Ptkp5XtfYxwsecMnajdNrtYqo58cluTeNIgkvfCSz+DZuR0++zkXU9ft60plMEic0xka0thSEDiYpTld66mZ8HSuFnVHS48gkHLkNWEQaKzJmpFHfGMZRsRAam7ku9aghSgKJTqfbQO8mBrguVnQN+GGk0+bQlckNs4vqKfMFhA0ZqqH0lGtp+mwA9WhbLqLNSRsD3KfODxyO+yYx5lE82Lhn0BepLA4vmkOBU9F6fg6NMy0bv89ii0+wX4efIeXTM+LUIPgdzSJKyIUdsYE1sotqg0L/3M+Fs+dWhXU9ATOslin+mSMV1YARqBDBOc/rfwu9nRTc1OZsjpBiBn52m2rPZJTcZUxPgEkls8ruLwhzmp50Xp5C7mY1Q1khekPBulKPwzmUcB4FXKQMp4QmWOdwyjSwuc1mOi5LbxMWg==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7ptv32rYYYMA9Qo8EYNeWOQXt6hykGSxTDCYQSvUX3P+/vcVpUWT9g0cToNh8mqnk0IXtx+ZuVe08OJViZ0X9HvqnR2hHWMFkMfM5syXK+DjoX25jOHwUkmB4nXYFad1AA/89TIMZ4eUJpJbUk2RkcTkSiwnHjxm6thvvGmElJi76VOyQkfS3GusIMW5+0Vs/LigGk9Je7HeP41uYImn5fM+s0Tdh317tf2VUsZwYPBNgf7OY564KNI7xGWpH+uAGkECoCzQCYY3kdOxDCgk+i4WXja4Za3zUQjxMmO2R34JHVbBX3ouN4Glartz6Uthvk6M5ga6dgg68SWW1c6BKA0oXsvvHcpC86Ri5/HXbLE6ufRoZcQt+pqjzYy6f4HXqxqdrbM+cZHo2YHj0kDdIC512CeuWR+bgzSgHeIPd4x1twjwbT5PQVCgsqLdzPuJ
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:39:45.0011
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc54ef02-7122-41cc-a72d-08df59c62fd0
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMVPR02MB12528

Read the default-intensity property for each LP50xx multicolor
component so that the configured color intensities are available
when brightness is applied. This allows LEDs to use the intended
RGB values without first writing multi_intensity from userspace.

Leave the intensity at zero when the property is absent.

Signed-off-by: Tobias Johansson <tobias.johansson@axis.com>
---
 drivers/leds/leds-lp50xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/leds-lp50xx.c b/drivers/leds/leds-lp50xx.c
index ab69ac962e4d..7ec6a258d78a 100644
--- a/drivers/leds/leds-lp50xx.c
+++ b/drivers/leds/leds-lp50xx.c
@@ -525,6 +525,8 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
 				dev_err(priv->dev, "reg %u out of range\n", multi_index);
 				return -EINVAL;
 			}
+			fwnode_property_read_u32(led_node, "default-intensity",
+						 &mc_led_info[multi_index].intensity);
 
 			mc_led_info[multi_index].color_index = color_id;
 			mc_led_info[multi_index].max_intensity = 255;

-- 
2.43.0

