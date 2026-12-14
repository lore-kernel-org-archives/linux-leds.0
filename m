Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241193;
	b=UmWeoYvSnnktTnVGwCklqRqxAUcViqCXcE0X6CH+nbu4UiOZpTm0AeccDIDQ918ci0Mi
	 mnCzYMyKYkSgnRpMEVpR72Snjzg5TFUWOBj4UVD/Mr4sGmKQweAUCDqOWxB5pABbM7UcO
	 0+wylN4nGuJBlDhB/YQKtB/zWCV3ZHfaMpRiA7o0R49Mk3BBF/jeGeQMMcHcY5psiJ5dP
	 zuThd2vu5lmbJSmyrJuoTohLxGKtegaFPOgx1+epZAIadXTud+jkMIlrGNV9nESaA/M0R
	 0XhDjm7xEDYXRorb1SskaueDnPn9LjZo7JhZSRoyLuZmfnQHyfCmogdfEteP93sbAtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241193;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-EOPAttributedMessage:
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
	bh=d8JibLoraBpNjFZksza+dfeL0GeIfgnz0hyuLNaaGXs=;
	b=Ojs65+IM2Rg7zrqv3snS8Nj3AhIpHdWGfrihtfSzXR8kmgl0UVFnshVEUnxjm1cN3Llc
	 ieQYvs+GpjuhyZOhLTYJRkUoRzW0UbqcM8j4s5WRSU0W4QJ2U9S75LMF7lD5hkq9EwOzB
	 nw8hWRIZGitFr1xH+jTVynLuAd2UM9JYZLuhq6OwBR3WA218hwJQ5+qtcBwbw+ozSzHMY
	 4LbYsQiffAuKfgNDXtq2GhVcHphp53a2qnwBxd94U5ucfnujTJRIHQ5iN0rHBCBubOi0c
	 5+uFV3k87cjDYSE4WeX74PvZ5EjG0iLekRCbtm1UQu5ZZtEyumTlEPa0HsH31E8UJ4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=O3XPGWOX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.20
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012020.outbound.protection.outlook.com [52.101.66.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65824606A334;
	Mon, 14 Dec 2026 09:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65824606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=O3XPGWOX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cZqNEWgHHtFocsnXwz6BSkPjVB/tRdNp+BZ/7uW6l4dzMTtFNoNxrcHwFAiaXzdlkda1ki5hzq+hQdWale1sAAJplvEvlCjVGj+KSUks7GVOOWLOpb8Mj9owdo59MUsQzmG0ygdXDBmzgQSDBZRchBWvaepKfXD/J3yQ01aElOHfmRnbvuycK+1NgEtI6CZmF4UMiMlogvPCsK+o+4D8aXwsUPRt3JI1B8V0sKs2ZvBh0mBpL+ftbeuFuOsjNkcOkkSP/LGTz+9aTaCh5uo0M7AoADqR/fd492KhD2SlOjS5ZSydg38yvoALcVwk5IFQYVRXehuCPqKPFgYi9wcwcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8JibLoraBpNjFZksza+dfeL0GeIfgnz0hyuLNaaGXs=;
 b=uUj29U54H6HlAwIcl5WBMHqEocC5xMX/xNs4kw5cKvf08wMuckSdqAt0CTzKxASIj3qH4OiYnstnIY5Pk2/iqcFgSBosg/ZTzq3QEXWFPq9PlIqC3uzOKs9Wc4AYKzNJTBpzC5QA4+F+URUOcPfs3Um61epXL5cqWlg/ISE8GnOcN3xQzDvtQxGVJCR+mS9SFTDnepnKjJcOxrMwTmLZLWiNgvevDDprVlItLUGMgs3iIZQp3tf7X9vk3wJzmU0ZSxDpzy1UKTXF/TEupcXl1iz8rBq7xkaDfM3vCFMr5m3XeO0Xu368BH3c6Q4IKes5W0HUmdkXUz58joIhT54MQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d8JibLoraBpNjFZksza+dfeL0GeIfgnz0hyuLNaaGXs=;
 b=O3XPGWOXfbpx+8bnKYmpAuJI8I+yiY1CtdZYI+X8ww2h6DVw4/5Zx6eLk2DXkbmB5zSs04XlsXY9cu8Mnntss0o15PN+g2Teu1yMvV9/FGG2YQ+xREeia/KOSJF5IoGeSzm6GN26ome1hlTJhVSsJlrriLdae2znNJDbAjMEm50=
Received: from DU2PR04CA0156.eurprd04.prod.outlook.com (2603:10a6:10:2b0::11)
 by AM7PR02MB6148.eurprd02.prod.outlook.com (2603:10a6:20b:1ad::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 09:39:49 +0000
Received: from DB1PEPF000509EA.eurprd03.prod.outlook.com
 (2603:10a6:10:2b0:cafe::7f) by DU2PR04CA0156.outlook.office365.com
 (2603:10a6:10:2b0::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 09:39:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509EA.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 14 Dec 2026 09:39:49 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 14 Dec
 2026 10:39:36 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 14 Dec
 2026 10:39:35 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 14 Dec 2026 10:39:35 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id D607D2749;
	Mon, 14 Dec 2026 10:39:35 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id D0391613A9B6; Mon, 14 Dec 2026 10:39:35 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Subject: [PATCH v3 0/3] leds: lp50xx: Fix component bounds checks and read
 default-intensity
Date: Mon, 14 Dec 2026 10:39:21 +0100
Message-ID: <20261214-b4-leds-lp50xx-default-intensity-v3-0-714b24cdf117@axis.com>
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
X-B4-Tracking: v=1; b=H4sIAEm5H2sC/42Ou27DMAwAfyXQXAbUw06cKf9RdNCDqgW4ciAph
 oLA/17ZHdKtXQgcQN7xyTKlQJldDk+WaAk5zLGBfDswO+r4SRBcYyZQ9DhwBUbBRC7DdOuwVnD
 k9X0qEGKhmEN5gFSdU9aeUBjFmuaWyIe6J94/GhudCUzS0Y6b2M/pRxiplm1/DLnM6bF/tPDta
 o9zjsPf8YUDB9SotOykdL6/6hry0c5fbGsv4uVr4x8+AQinc+8HgyQHOv/yrev6DSFrF3A/AQA
 A
X-Change-ID: 20260914-b4-leds-lp50xx-default-intensity-345d4cc702b4
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, "Jacek
 Anaszewski" <jacek.anaszewski@gmail.com>, Johan Adolfsson
	<johan.adolfsson@axis.com>, Dan Murphy <dmurphy@ti.com>
CC: <linux-leds@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Pavel Machek
	<pavel@ucw.cz>, <kernel@axis.com>, Tobias Johansson
	<tobias.johansson@axis.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EA:EE_|AM7PR02MB6148:EE_
X-MS-Office365-Filtering-Correlation-Id: 89f397f9-6949-439b-86ff-08df59c63269
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|13003099007|18002099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	8SfrVBFqVzYBfX2lnbdXU1Fk3FhzYKrR40YnOVoI8oPa4TvMCG9UsCxPVIb5D0iWgQ4yW0EEeNteQWstaDKZRvwho5eHROsegIn/wVTgSuB4I7kesJ9YJUEUF+qqTCw5RYVfQSIojg50KLSUMXsfEhk3+/a1H3oIcMdXRDC6LSjxhzvIOsjzSb63OM3IH60nOyNwGYBpni19u4fVH1mAiX7XNvhD0Z/bs9+8zUa+mwdwwLz/tM9CgapoGClLeVU2S3+uXFKUEDjnMvoeP2AeCDS9izMEPReRlityGqpE6bqjBNHrMvDHCrC/lsUMxpC9uQuHpqjq/bwnjdKcty9BOJA/EEXQdiXisu+IgaTLuNbUwDBkZPgP0ztek6fZRoiZlk8bSpT45vthCQccfavY4Fc9GBQcuj4Hn1k2IGRq99sbuf/ZAhoceYWXyW2gld93imDR6iJR5Z5fm6hnQrGB55cc8gUBuDRGfDFUhF3okYCaBEBYDQHakfoXm4ANq3LMwUqAermFw+z20DTtyTK+rHJvNriIvadJ9gxJNwBDM4dVcgkd7zWAxSfFcAW4IEoYQ24jO9DB6ngl01Fxnbqc6Qok/8mLk+yJbBoXNpiimxtr1xA21Z3Hagf/Vrw5PmXEs9m6TO7gTRmo7lEhe2N7QA==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(13003099007)(18002099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TDxC6dTk3DRQBXop9+0Q+DPXavmG19BS1lDCZCnUycQ5zrTqs2loOejVc8SQm2sicdVGhb/CvA50pV0p3Q72nRP15OPUmZKSQGb8/kRYAKFNOYozyNypA6M23QKhInyB32PmclBHeAbbGLJjPZ+1vN6ZG8GyXoYGL94D+dEJx++zUvDWEWIdyZNYv20YgGDAK4At3iW1N4WiKgPdMLvsgiU+qXqYfPwXQpPPCQQC7I2RTwe51Mf0tne4Hfpd2XgjJuA46H2vy4yGyyXU53W2dnjz5wsCyDhtkaLOTm5g7DVg5P70QgT0SsAEyhjhMq3+RuBOlsThT4KWI1ZEzjlPNrrCI8mGYABHAFDFhXk2Yl0LmtPhQ3wwwr5UxgupG8IpakIb1U5WhYaPnZAR6gZAq30YizNgsNT/Oly2bOsvZys33TuZVk+T6I/HSCrq+OIQ
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:39:49.3569
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 89f397f9-6949-439b-86ff-08df59c63269
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509EA.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR02MB6148

This series fixes two pre-existing bounds-check issues in the LP50xx
devicetree parsing path and adds support for reading the
default-intensity property for multicolor components.

The first patch makes the component index unsigned so that firmware reg
values with the high bit set cannot bypass the upper-bound check.

The second patch rejects more than three component child nodes, preventing
num_colors from exceeding the allocation used by the brightness and
multicolor sysfs paths even when component reg values are repeated.

The third patch reads the optional default-intensity property for each
component so configured RGB intensities are applied when brightness is
set, without requiring userspace to write multi_intensity first.

---
Changes in v3:
- Patch 2: Use dev_err_probe() when rejecting excessive sub-LED counts.
- Link to v2: https://lore.kernel.org/r/20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com

Changes in v2:
- Merged the two pre-existing bounds-check fixes into this series ahead of
  the default-intensity patch as requested during review.
- Link to v1 (default-intensity): https://lore.kernel.org/r/20261109-b4-leds-lp50xx-default-intensity-v1-1-0a04a3533df6@axis.com
- Link to v1 (bounds-fixes): https://lore.kernel.org/r/20261127-leds-lp50xx-bounds-fixes-v1-0-b9f0399d747e@axis.com

---
Tobias Johansson (3):
      leds: lp50xx: Use an unsigned component index
      leds: lp50xx: Reject excessive component counts
      leds: lp50xx: Read default intensity from devicetree

 drivers/leds/leds-lp50xx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)
---
base-commit: 05b4738b0078f7d6f154f68068a11c8a0635e9df
change-id: 20260914-b4-leds-lp50xx-default-intensity-345d4cc702b4

Best regards,
-- 
Tobias Johansson <tobias.johansson@axis.com>

