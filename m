Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219489;
	b=ncmF3H/vv1MqL10cqu7L+xrHD5l7ow2PHjIXMwCfFXHbDlzlgfZs68AyrM7n3bnX6Vm9
	 +i+KX4NVJbrh9sr0+BaeDqmVQoxeQnnotjdkXbYFtIIzvvVW95BJwT0stO6uX46Bzmj0n
	 sdFAuWrcvUockh1qE9u6+tTmT5Ixi4dqzn1z6HpTlQsWn3AkPAlW5FF2iB9YIbX1TPs4k
	 I0cBnhU9vtwZWvDFAQFoqtL4p9E60m2SjIWm903pdnqFxtxpaofYLZkux7CsA2OdiE6R8
	 wudI9UONZWasUT8s2ZQsxIQUSD8G1RMhSN9jwwmF3tSaeS29I9B3NjGUiWSxA6YKm5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219489;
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
	bh=B7p+vUNKQtCEMXgOr+rJp7Og3er+NA7bjlImxCHFpsI=;
	b=Ye/uRLE2MDmHvbr2xjt5h4UgdSFU+q9I2OcTaYcVqX4heVP3sX7lv16KKCVTHgBtjacz
	 RBlnijwUfGhsbPCqpvrs+gSeg864TR6HPEh8e7/XyYhlWVYrPKf5U1eBBLbFcRFtEEWlH
	 50yxcsU6H84GQ1VG7CDEEBELUzm1/YMLgDlnvhI8kRy8gNGg4VS4ce0xrCgmwhL0JiW8f
	 tILW8yq0/zY/aPDsAeaetdrLzHg6W4QrFjZ5F8uVCF8jv6cwP8G1AxVafIfhEMuVMvrFx
	 u5K+1y6m+eiYVINEId4lWkoE08HyB/V+VNAPEOr4AlxmKKsbC1L0iTiYPNu26i1x3Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=GHmX50DL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.42
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013042.outbound.protection.outlook.com [40.107.162.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7548F606A31A;
	Wed,  2 Dec 2026 13:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7548F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=GHmX50DL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OJbg7bIj19F1c648w+2jgRfMDYHcyye9TXM5D5gbmv9/4HtQKZVdZ+C0kjQbMqH7xvlXQT00Q5MxK2+UrqC733/oIBPpf1jpPxo2yntl+SQN1NbhELQGkcyDvhB8TulWaC+CCuEwl1W0ookfIRDBxj9dXMd9cTKMsYsZ1ycoeHza7U1IvNF2fH+mTvO2EX3I9nK6Nx3X3dq7MS616z9j0ySEETGXP2KhJcR7pVYMOYVjedrg7WlrboZGgnBbQ773zXqf6fg/+GkCVoh5u965Gg4ZlM2apz+pQTXD9Zt5HZzWeETy7mqoQVJ6gJTGixPPeP3FlMpt0ocU5sda/d/zUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B7p+vUNKQtCEMXgOr+rJp7Og3er+NA7bjlImxCHFpsI=;
 b=J1Cs3PpJQQ7jl5MCqGwm6Bm7bgAUfOrNpipc0C4pOdrOGkT332Wik2oJ8YnIR+F25MwTTFJFNb5TMBxeDKfB7ON6eUjFyfh+BHpCpXUClF9fYQZmp4MkH8DzlhEL6E00FUDjUP502r6OG10Kqveqi4BJGvHnEMkN2pEaTNdK5XVbBA5B2jATD9kzydgb8A59mDs6IDNYIXd18+7IsQvEjMqMsHcHCMtHureKNIL7G11yRni2xWY+eOflQCHeFLb0GZDPBW/NXF/eLb6C10Fld8SL1dm962RXcpjvqZ93qlchTJum/cIQ83lhsiiZR09NeyN+ScdYFaabr7junwPPnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B7p+vUNKQtCEMXgOr+rJp7Og3er+NA7bjlImxCHFpsI=;
 b=GHmX50DLlwMx+T4karByFauJ2OWVqGg29XyvzDMhGZJUKWc3ZQ16v12kEkXeBR/Ja9450Y5qqkmXfB28Pk6oZdPJ++A/nV+apDMVjhbrj/Hqr6bKLdjI4+3TdaHt1X5Z3L3GC5ik6/p7pBCKTohjGR15Z5lsCmU7kIh4fbvZcX4=
Received: from CPBP307CA0002.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::14) by
 GVX0PF6C155ADC6.eurprd02.prod.outlook.com (2603:10a6:158:401::b14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:51:23 +0000
Received: from CPH1EPF00000528.eurprd05.prod.outlook.com
 (2603:10a6:380:1:cafe::a1) by CPBP307CA0002.outlook.office365.com
 (2603:10a6:380:1::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Wed, 2
 Dec 2026 13:51:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 CPH1EPF00000528.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:51:23 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Wed, 2 Dec
 2026 14:51:19 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 2 Dec 2026 14:51:19 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id 1E5FB484E;
	Wed,  2 Dec 2026 14:51:19 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id 1B339614E9E2; Wed,  2 Dec 2026 14:51:19 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Date: Wed, 2 Dec 2026 14:50:47 +0100
Subject: [PATCH v2 3/3] leds: lp50xx: Read default intensity from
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
Message-ID: <20261202-b4-leds-lp50xx-default-intensity-v2-3-786f9b0e39e8@axis.com>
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
X-MS-TrafficTypeDiagnostic: CPH1EPF00000528:EE_|GVX0PF6C155ADC6:EE_
X-MS-Office365-Filtering-Correlation-Id: 87ba9df8-17a8-48cd-a04a-08df507b5a33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|18002099003|22082099003|11063799006|56012099006|261028144727099003|261026140227099003|10067099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	spVlpUilAnjkcMDxZ2Ik/OOKtzgRxkXhu8SpvnDuVSzeUN2AU/CwlUIJEv7Uu6IeYW0+cTsSQp4Y6Gd8TZftMGgLVMGeGBdFM9HRZj57c7o6sJtS/OHORrPDi5Pg35q/yAvG4fviB89QijvAE1Hclsmp39HmWc4ElPV6XqIcVbGJr2ZEy/3skmwXMbj3oWXDxZT6zKSpEKpQN45Pat3nqY3VGksw8/U15O96T1uLcFTtGNekjOu/YhUZ/z/QYN/jNyQfUjpnYdqqqXRm4cmc+FZH8IyrxRRh9CRbsmi2JEhlcB7B4ShYnjqsNci2x4RbhpROiql/G1hLCOAtXGdJb913idjUNKFM5e5kIjwoZtXyh8oTrkPbwH0DIWZvIoXH1LUStU0J5t2nYUZ8KFfW7QvZiLW/Cv4JPjJnVRN/8+M1fDRwd/BUEZ0T+B1Pe3SGtWt8wACbloKc+ew9qTyVDQReFpnSZdLJXM5eWSZUfMgtrcETMM5jCnywwmmiW/cFRTRsydLGQsGBCj/UOMTnROfK4eDmgRJnxsD8cDN+PmvgidY5OjcuqJL2VfdM5t8bwSDnhgum4Y+Y0elVk7Inlj/k3rzD3PW1mV3KFFS9opxrz0LnsjlynWhK+QQUtd4tE1X4gwt8LmdaE2QjQCy/XayN/GN/bnKmUAIP5ao9g8I3JxroDmKOdT3p8wrvQXFwcq/nWSRYuHwhD6uOlCjasw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(18002099003)(22082099003)(11063799006)(56012099006)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ELIveZ/6YhnUAD91th8u/ezyasHVyxbFsV5ajz0dz1VOeo5vrAdeHqeilWnXJdP69p/CR9PGTCaW5jqTALFDNbLQ0meZBZT5wtVPjr+mCv9MWzA7ElDdGpCZs3LBCxvAJvplncpJdZ2VJ/HkknH/qNgISqmWOJcI5kFIqTEQfyFFyzvRJeBYxj0m49Xji+iHZxYnukimeUhBL4XOZYN4I2mbNvsmuljWp5XNGefFUOx/RT94s7kMSfuv4hYE0MlupCEzy5rFXIvmNPZCtWj9IDfAGxNjsC/5fsGc2wjzcusRAQPmQpml1Pp39AOfVQhRQMC1XdXCSQ6uD65GIQyS6VaFLkVsS5ElAjwMETmdekUsu2V5xS0iW6GXRydgSxedTG54gI0UA4WOUGg2ElEu6HAMXPxmeWzKm1W0ekfdNQskwQlYY9U7++YhOifaZFPv
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:51:23.4241
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 87ba9df8-17a8-48cd-a04a-08df507b5a33
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000528.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVX0PF6C155ADC6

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
index 4da78e6ad0aa..0261127c776b 100644
--- a/drivers/leds/leds-lp50xx.c
+++ b/drivers/leds/leds-lp50xx.c
@@ -527,6 +527,8 @@ static int lp50xx_probe_dt(struct lp50xx *priv)
 				dev_err(priv->dev, "reg %u out of range\n", multi_index);
 				return -EINVAL;
 			}
+			fwnode_property_read_u32(led_node, "default-intensity",
+						 &mc_led_info[multi_index].intensity);
 
 			mc_led_info[multi_index].color_index = color_id;
 			mc_led_info[multi_index].max_intensity = 255;

-- 
2.43.0

