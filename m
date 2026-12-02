Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219505;
	b=FcBsaajzlSV9R+Z1RysOU7KnbxUVq0l2lj/GwS/aPY27DhNoPAtx/IW+ESffyPxPW8nb
	 yS8oXM33YT/h3EAXqkIm2cIyA1jXGst2YLhYFGpOtbTHqs702Q1AiYHir7pP24VnL1iuJ
	 B5LuY/ZUFXRVB3SHCQF1MQkRwzL829cZm9w8bDVw9bbhvEr2ZRuJzOXp6jvyf/qsucM/2
	 TYw7q+K16F036JPl4WDsyJM/6fcTJKdqJjIvozSctMYyxm355hNUlOyxYXI4jGv6nDP0i
	 mj/xS5WykOOEpcEDdnbGvIFZOavQahD9B8mzW/FxEHs4YQhCFkssECDKcK/nyB2BggQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219505;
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
	bh=ocE8ikhrj0FcBXrIoioAuH8CxDQSCBN2HxJEmSMHHmM=;
	b=3EBHYNrYhsPNg0SRWGvcfhHRCZDbv/f2iXYlSE3XFSQaIwGd01DE6w5d+LMcz7etjBGY
	 f9PxhRHB8nRKvXfQnvB39icFF1+r8oCjNyzvsyPnx+vY17RM+uNnwLUiadWHCkTcfI+9R
	 KpUxTqV0DmEhKp0VTMkII1g8EpCGSI6MES5mfimGX1iS4Pmv2qdp1RxKPRB+91tUhX5DD
	 38+99U1ZRO3VrmJX6QbKYgkNPAQHpL/btPdYx6NnpRH87zZMI6p7YticW3AEd5JR4hP0w
	 RajTAeljqIplfhTTKxaaKHTPMuoeS1twANN2dnMC5KnVFYGY/B3buHGjYMS3bQr/zng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=pB4BwojG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.1
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011001.outbound.protection.outlook.com [40.107.130.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6178E606A31A;
	Wed,  2 Dec 2026 13:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6178E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=pB4BwojG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oy/9lvOPkzjwDzFznRtCdEgKCSScgpFCsrjnbDakr8DRaL2Vo5Hr9+Im8xMZACZqbO+/t0d4tEEL5WlhAjtd7C4u83pl+/AYrz+iY5+NzfstTu3f0mUxxKI3zjb8gPWuw3bjvDQIgK/XCD/TFIKskoPvN4ubrJE/qIwX/R/E+J/ATpRDckMxWZLHVv9I1ZJHmCW+3OXrf4zfXck3cWmkFnuTQSLEk7d4iEhHA4/PjQ1FLBPBV9p0PYQvwRgzbGYNDDItMcOcuFNPom/3vcOOzPHMTpSFlBLN0XXqHv8red1eV5GPKH8Ob1q9s1A4qKtxhxHf06ujNpiVus3F6lsdvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ocE8ikhrj0FcBXrIoioAuH8CxDQSCBN2HxJEmSMHHmM=;
 b=dbMc3/QqHGqxST/AqUniliRI1GxpnfbyPF6C2Cv908MomxIcDuW7ciuvPT9QsK8IdDJL1yi547Kl7v1ExEqnnwvFgTWXWx153WzjP6DMEY40ihyoc6KHWwFNav7gX8Wr0U3T2eLuoVfakRgIvyoaXdS0WgOUrE0zwzowJ13vD8UrnfV5ROpg/ZbzDSVkdT5S8DOn5OyvQucZ2vEmGDkJ9eXmMAS9kwWVHszfrUW7QM5YFgNkETDnF/y3MF8+7EF7OaLnNFA73TDtXGI9TCfazXAupPX7SIVWhzYS2q6YEemcAo6HZMYM7A402wKPn+RCmFghYcFHmz/ufetgnB4gLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ocE8ikhrj0FcBXrIoioAuH8CxDQSCBN2HxJEmSMHHmM=;
 b=pB4BwojGasMbEINnuaXooHmZloRxwTsypDylGnPHCqvkfRiRbZ4YeMV5teTgXb1IO+s+ZNVFqhmZlmf487umUH9P29aluNcZ33cEYj7tWIy0CSCltXedLTRCft/241I9AI7pUEDwbdEagH1l0rMp7zbX1UuUh1SEGHTLdFmihrQ=
Received: from CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:1::11) by
 VI1PR02MB10128.eurprd02.prod.outlook.com (2603:10a6:800:1cb::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Wed, 2 Dec
 2026 13:51:26 +0000
Received: from CPH1EPF00000528.eurprd05.prod.outlook.com
 (2603:10a6:380:1:cafe::8b) by CPBP307CA0001.outlook.office365.com
 (2603:10a6:380:1::11) with Microsoft SMTP Server (version=TLS1_3,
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
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Wed, 2 Dec
 2026 14:51:19 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Wed, 2 Dec 2026 14:51:19 +0100
Received: from pc63130-2524.se.axis.com (pc63130-2524.se.axis.com [10.92.173.61])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 1C1021BFB;
	Wed,  2 Dec 2026 14:51:19 +0100 (CET)
Received: by pc63130-2524.se.axis.com (Postfix, from userid 18369)
	id 15A7161648B7; Wed,  2 Dec 2026 14:51:19 +0100 (CET)
From: Tobias Johansson <tobias.johansson@axis.com>
Subject: [PATCH v2 0/3] leds: lp50xx: Fix component bounds checks and read
 default-intensity
Date: Wed, 2 Dec 2026 14:50:44 +0100
Message-ID: <20261202-b4-leds-lp50xx-default-intensity-v2-0-786f9b0e39e8@axis.com>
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
X-B4-Tracking: v=1; b=H4sIADQiEGsC/4WOQQ6DIBBFr2JYdxoQtLGr3qNxgTDWSSwaoAZjv
 HvRHqDLl/x5bzYW0BMGdi825nGhQJPLUF4KZgbtXghkM7OSlzVvhIJOwYg2wDhXPCWw2OvPGIF
 cRBcoriBVZZUxN152imXN7LGndCaebeZOB4TOa2eGQ9xP/id0mOKxHyjEya/nR4s4rs64ELz5H
 18ECOCaKy0rKW1fP3SicDXTm7X7vn8BF49VHe8AAAA=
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
X-MS-TrafficTypeDiagnostic: CPH1EPF00000528:EE_|VI1PR02MB10128:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ee70b83-4ba0-468a-e73c-08df507b5bac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|261009223027099003|18002099003|13003099007|10067099003|11063799006|261021123027099003|261102123227099003|261021121427099003|261022075727099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	N3Dll+Rh2pQdkkduLKIWKmxvKJIoQdRvEAqM0VV6f2DVRsi71Yb9mRpPQHMOmzqqHeGGjOAXudwNQh8ip8N+ZaBrHcG5hbjEHnOPVoInYFemPCz1ecFYJa2phupj7xhDrmCD23wx/0UAGXCGyKJB80+QzNWEPrNZ8pX/g3OeJkIz06oI5wTohP/QBLyZ6Xs439nr1s0+ZgWYHFT6A1FR+y1OELfI3T+8updOlVnJOiTAXLA50NQZARCiNM0AfbC5XCcIcaaotRrTul6Iz6gRMjDYbTIjPVl12EdPO1HLLExHK5hYOmeOCYDh2o2rH6ZMPIhzxoLsVr3JepUjY+cfQIAnTw20p6sIx60ClJ8bcgQy1mI4aNVpDZoVqG3t2obQHto9fVoZPTHCB980XqbBVPzmvU7CUsi4+VY+mStPLPKjbEpATlKG1iHTfz7mvdlc50shhuXHkXbu5HMY7S21lA6rmv4gVvQOzcjvMAUWUwna5zXdRID4d5knoxnl7BhFy56hpxb5RYTLkCw3zUuNVFS7Hk7X8ZqKULbgD3BRJTFilAgFbNYxjam8nYBJOOlCnQRSrEFyw3U6Ka5X20bexBcllkeLkVQkQ926RdiA2gPQY7vfhGSMYgySxpKQPvZ9cEd6rrBpU+p5Hmt+WlQnjnXQfoqQzz5R7R9JF+7mSrI=
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(261009223027099003)(18002099003)(13003099007)(10067099003)(11063799006)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kEBLpMVQANMtZcQhZEADJwMetE7I9kiPx2SmgbATKE9BcuCe36tMdMBRDJSUulRk/LqoOuPOWoZa/HnZBz8EBxruPUCwu60/iB0PruQsuBR/cRJnPONxYjsKaD+sEAsPLyxY4UUEGWStdqefwCGf2ZQkRKVcZxQc4DdWsnCiBpnDhbMdantN7rn2x1GYEclZdhIUEKECNz8GqWbaL7AeO2YDNBziKHx3r/EfMQD6MSxBy8dPAa8R5FsCaeL4CTPk4d+1b8jMkiW8zXzQQnyCLMHKCYcG87tfCrpJCPCZ/pFb9rllwP4QlhKBYn7g7AgIgmXoMBR9yEISS5L0deaallLH9p85pAzxxVfbmk2/BksmCiCBYnzyPvwDtyeeLuaCYTqYIAydwzjk8A39V7GON/a+5ImVxCfbtuC+92Ucgg4GC08OdAmEFcxguATerS2d
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:51:25.8983
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ee70b83-4ba0-468a-e73c-08df507b5bac
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF00000528.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR02MB10128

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

 drivers/leds/leds-lp50xx.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)
---
base-commit: 05b4738b0078f7d6f154f68068a11c8a0635e9df
change-id: 20260914-b4-leds-lp50xx-default-intensity-345d4cc702b4

Best regards,
-- 
Tobias Johansson <tobias.johansson@axis.com>

