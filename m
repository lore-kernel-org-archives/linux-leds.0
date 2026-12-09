Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826427;
	b=AdaElIuVhYLMOvBuUNR7Ls32Dc6yirUf5ds8DVkX3YSDb9cc/EZmHEeUsJY4pxYMBqAN
	 QOc14jTLrJlXqofBfHbZ000i11Z+opkItL80ujXFWQZd4BUlXctuRe25+GuP4Bn0d8oeM
	 1TvYCEgZtGkdsqw3L76g7og7uaV/XgoQ8SG7Ja9bWt3lv2gLIQbfLzeI5MAEXijxZ1ZvI
	 ZYkgcx70q/hzVhGS4yDIE7pjPl3DxXbu2fvjJirfvv1o/rb7Xlm8AfZq79VlqJI410+yp
	 SENuyCcbrHmdRyEL/AKV9JtAi68g5BnUPRAV+cDE0Xz52gfGR/lByzOjTOct4v0JPGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dz7+JC6QaHDYOIAfmHXNTTw63WxzcApaM6OZ0bY6d+w=;
	b=qVJn0xpjVjEx1DDONJoFzTX0777ubvq6ChvT0Sfd1TsVNpYiQbnh+AZRz/N16dvxdayh
	 vEI/kukvfpd0J0TASxDMFzxXXDbkS+7s32Q4Vb8LZYBGP2nOflY8MxwP9j9OhpyV1bSTq
	 AVgx0NHCYC9TC5U0TP4CPkWcekgAnT12ys5+TPipsgpFS+5466Jdt0yJvYcwzFAsRcAiN
	 s7RdD6/VsWzGVxNkOVik9XuPwMUoJ3YPMcjmwROPBn6NAaLTfRMcZsh1dSmKsZje1YvYa
	 cpWiFl6FHD52XjJqXsIeC29+V8NPamLku6VnavRIYl6v6jfSF+TP2bg6cDXB2NpFrkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cCcqMBzu;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gLEWMFLh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EB7606A31D;
	Wed,  9 Dec 2026 14:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=cCcqMBzu;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=gLEWMFLh
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B9AUAVr193425;
	Wed, 9 Dec 2026 08:26:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Dz7+JC6QaHDYOIAfmHXNTTw63WxzcApaM6OZ0bY6d
	+w=; b=cCcqMBzulLjfm/JTWjRfKP4ORPyLIlcpc81Wvo/GNwZxMB5cyfU5VblT/
	rwLEAuUQq6TwKxxQZhLaxxDEoSfZ6oPAp5S+gs5gvCMUFOvm43ZEcrBJnw91nJCI
	cxfLoUIdna1rwhg3EuMACSLMgUn8FvnIlFTeH7q0fvvfSuGVAbBOD8YHAT7iMpHM
	iZ7gfdCUn6znWe3YvB5X0Tgz9YQLQnaerWf7Bh48kJ9uiJ+s1e0ZkPR8F627RinC
	a5UjIDDgbOeybQ7K9Caour7z8m1IfUjM0DyqCpJBHqjugvdFo6AGpxawM+M09xHR
	OhER9/4aVonQLrXD2q5kKYcFrnTNQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jetd24dq3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:26:44 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NV4VyIv7jlCgdv22sbofQAFDHf22PTajQcY5nsS3H8pr5NHklWdpl/6BFdyHROw1BwuCJxE2wy61B0qu0ePVX/g2z8w31XhfJ6gbOm5w6yO2Cm/euCtLI7HzDbHyjzJdKNf0/4+wwW4iU6cOfvdgbPg0jFQiiOsVYNmlhZ61UB0XX8JFHeeCuXAiTe74k7aLVd2XZ3YLFZxTYpUGhzQx/z50wTx72TeV/GNTaarCsprqjSOI7xDCjMObPBcMG4aSE+rJ2CQQ50uO1tyrLA4c2aYtH6y1UuKFjc8f20xjhLcDwnhL0o21MO9BctO3WUYmOXIquXBGkjfpIcRjv82pUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dz7+JC6QaHDYOIAfmHXNTTw63WxzcApaM6OZ0bY6d+w=;
 b=ldnPAetxDs7QWRFRHkesPzWFks+1s202VRUi49bjNjYOYMUb2gny34PKY2BPRsNOa25RUH389S66/wtDbefaV4yfebZ+jWMb4Y8TbsOguMx4NMtwgIfG55XCoAJ0zMejZjvyMTFHG3Jy/KPQr5LqRdLIv8VQ4uwF8lxImEmBeDxWvs+k6z7t3cUHZtu3CPcigzYBqBfra/TnwoIiv6KdRjS/q1uPMF5yCi4qSmLzD6ybu++dMQ+YTNz99MM10sJqdJ4a0L0GlT/bRAo9x3TXkjfFUcXjr2nmAbRxCwG1AH0OP5z7HPhH+jOdHZunh7lzHAK/PAc6FyCoJcszEXg4dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kroah.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dz7+JC6QaHDYOIAfmHXNTTw63WxzcApaM6OZ0bY6d+w=;
 b=gLEWMFLhPsvHFmYqQH+0xKRDlUDq+M4nh+ODhHJ8WfLDEMhDimR7Xwv2sAa/gHPdHOh+fbU+vR7u0Rw78nykqqsTJYi0oWZ9Qrt8rQqsPMJWz+TXS0D5m3UQpksX7U1HEAHPdanlHzEzGnZdnNSe0/XNLAZ3pS55OydX7a+HxU4=
Received: from PH7P220CA0123.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::26)
 by MW4PR10MB6419.namprd10.prod.outlook.com (2603:10b6:303:20f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:26:41 +0000
Received: from MW2PEPF00014678.namprd04.prod.outlook.com
 (2603:10b6:510:327:cafe::4b) by PH7P220CA0123.outlook.office365.com
 (2603:10b6:510:327::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 14:26:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 MW2PEPF00014678.mail.protection.outlook.com (10.167.249.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 14:26:40 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 08:26:01 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 08:26:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 08:26:01 -0600
Received: from [10.249.39.207] ([10.249.39.207])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B9EQ0do2482985;
	Wed, 9 Dec 2026 08:26:00 -0600
Message-ID: <d070fd9a-cf76-496c-b6d6-a7cd01fd9fb0@ti.com>
Date: Wed, 9 Dec 2026 08:26:00 -0600
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] leds: tca6507: cancel the work from devres, before the
 LEDs are removed
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Lee Jones <lee@kernel.org>,
        "Pavel
 Machek" <pavel@kernel.org>, <linux-leds@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>
References: <4668F3AC-C018-4A60-8571-556DA4A22156@stu.pku.edu.cn>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <4668F3AC-C018-4A60-8571-556DA4A22156@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014678:EE_|MW4PR10MB6419:EE_
X-MS-Office365-Filtering-Correlation-Id: 53ef81cf-3e24-42f6-e281-08df56007132
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|5023799004|18002099003|22082099003|261028144727099003|56012099006|10067099003|261009221727099003|261009221227099003|261009223327099003|261009220027099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	o1u3ZWF9pusliyl0tLKyJzCO3WnSM0zoECyVA6ykkgA8xPH3CPbwof9XAhNN42BKpJM+F/n8rtbjLbPLR4P/+g36XSQMlBX1BkipsH9f5D7N6FHDENtL90ZE0pbBu5sCVIaWHOoW6FmPFkQiHv4uWiehlaAayiu0Ax31ZUFF3mFDgdcN2egpp2R20QDm9+5XGNzazlpsFz+sZkybhE403PgF6i7y1EkMZWJxY9f+6nAyrwozFAipQ3J2BsP3JxPrVejR/TZqOJh9h4rxXtfSJNTWFmAoT/effleHj/013tBJnsvAhfg8bc5gDFwiRDtplPYjg+M94+HhJq8oGyYwzCwukl468YwwxVc9yIONDQSQ70tzbYoiV8Xh4PVh/Wn9PZeYEKn6Z9eiAx9I/q5oRyOg0JOmkvIdY/mPKQsHoCk9TEXNjRG5DOimtByOsV3EsTGX4peSNsLfo762PePTkDCTdmNj1TE6zQoRHs2v5/glPt6T14Y0NxzU/iJRM0Y+zKIAgWtCJ0rsp0LNav5iIQwyzNAsEbuDTNZOpKDwHGhb3Mn8qxc9cXywaY/I1ZCnpQnqx0GkjS8/sCwDhiYLmSYRJ7lMAbHwFS+nLuG4C+u/Dbnm6kUjIPTGKKLX1iJ0ma+GHDQykMFkb7gJsJanB0p8XAolfMseTAnf/trVaDilYAWvKLW2/MXKTE1qh9ImcE3iAZ6uW91l1yepb4d/KQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(5023799004)(18002099003)(22082099003)(261028144727099003)(56012099006)(10067099003)(261009221727099003)(261009221227099003)(261009223327099003)(261009220027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	t4LCwei1Mw0CE0YclpN0MRQ43zak9QDb8TLSOJs3vK3HdsIyWqHMMByeGv21s/njpIqh4ielAbOHZLj9BhjnEKMm36TntWJIWl9ANmwaiVS1V9JWcAF6edBz81R1HP+4+ouzVnap2cCOz3nsjea8nRgm0YppA+7E7yaZoIhfq5IngkJ6Weuu3DmOFHwRQ1Q2bk2S/t6I9lxJ1vl3hkh26kZaYUvqTLVNWxY4kJKDkCrhmYYu7oseGT0yV4278d4c6Rj3hNA/F/1HuRjcMpPmzXjMKnKvu3vXHb6VQKIptGIAywa/5eODFNvSHv7BlyWnv+TT0GF7oetYpxCIV5O4ndQ4ZueuGV/GjCf70MJ0gHD8yiyJ/CE6BiXhgny0wpLjDtW+eZ88kkQRs//vJgeGbhHa6TQL++Tmcooi3HH90RDYkWAwQrvMNd2hFr0JUcQ7
X-Exchange-RoutingPolicyChecked:
	Bur77/OIwwa8XR2aPrXnMqPDvIQf83ENKPJFDYXXYaeH4Sis5ike9n6YjfyOhiTndwU1uzgbb8e9Lzy01pVTA7ItLvDKwd6HiGFcJgvzU3BfCfrQqtuc4/dXYWkfwf12c8fOgKJAaAUSNlP73Na8dApcxIl83aV9Qhv5udu9kAWUyy3kHtjvn8DWi8Tyl+OPnckC7prI9K1aDg2otXAg+C5AeY++ouThsuoPQ6P0UcspNLwzuzz/Shy2GId2OcEDWcvTJL71DLSfcx704dsZr9keg9qV/PDMS7cX9sxO3nyfkKk9HJVQ96AxN/MrNrlncr6d2gHhpJjp90whyaQr7Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:26:40.7734
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 53ef81cf-3e24-42f6-e281-08df56007132
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW2PEPF00014678.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6419
X-Authority-Analysis: v=2.4 cv=TtRzFzXh c=1 sm=1 tr=0 ts=6b196524 cx=c_pps
 a=1IFhCmM5qJmvuqsNitNxVA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=60309Cj11HQFHQ8wRIUA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: U2LQUHbZdjzVGvSVQrWsOU21-farLpU7
X-Proofpoint-GUID: U2LQUHbZdjzVGvSVQrWsOU21-farLpU7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX2dU8qB4PTOwu
 7NkqMxamL7VyobaP11MV/SLNFF+pb9V8r5GFenfjgLfBy3SEJWS6XBnWak5pOOszNf4N/nUizky
 sbVb2MPkw6IsLIR872oMP+mqiU12Mc68gOFTQs6KE2/qRgOyptywPNCPdG16hdfT5yIuubE4Cxm
 A4RcV8nWdO8Dk6EstYZsi/rUW4YL/vuHlmdizzvS1id7CGfkyG+COXQAnKZMpKkVzYWeZjtRkob
 9l1U/jO3H1R97KJrnS9z5F4V7KNJJbGIMCvyizvPfvCrO3V6VUKe7D5D3GSYLHfp6weA/NT10xs
 MnzNLb7P4pjHtEjaTB1LclzDXsZl1fBQxLR9VugokT85zbHf2EH1chWTb0fdUbfaAG+CzjtCuxS
 Ni4bljTJpvztC09mPSb0zXwvU5OcGS9I+UqqUL0/d6MuMRR9Jzgu9EKvqt81A5eijdAS0Wye2FJ
 Gv4DCRAOtZG84kGTysg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX8alTxYRCH5Fb
 ShRR7SJDPcmOICytf8b2h5t1Z9FY9a/9kcMXwUsFiCJ7jnbQ0H8qHftzO9WEM2YlYQHEX1RerA5
 XbPYKQMP8vx+Sm/5amZuckXDujjdA9U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 adultscore=0 impostorscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 clxscore=1011 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

On 12/9/26 2:59 AM, Yuanfu Xie wrote:
> tca6507_remove() cancels tca->work with cancel_work_sync(), but the LED
> class devices are unregistered later, when the devres group of the probe
> is released by i2c_device_remove().  Unregistering an LED that is not off
> calls tca6507_brightness_set() with LED_OFF, which goes through
> led_assign() and queues tca->work again.  Nothing cancels it afterwards,
> so the work runs after the chip structure it is embedded in has been
> freed: tca6507_work() dereferences tca->client and writes to the I2C bus
> through it.
> 
> KASAN reports a slab-use-after-free read in assign_work() when the driver
> is unbound.  An excerpt is included below the --- line.  It was
> reproduced on 7.4-rc6 with CONFIG_KASAN=y by unbinding the driver after
> setting a LED brightness.
> 
> Register the work with devm_work_autocancel() and drop
> tca6507_remove().  The cancel action is then registered after the chip
> allocation and before the LEDs, so on release it runs after the LEDs have
> been unregistered (covering the late queueing) and before the chip is
> freed.
> 
> Fixes: 1b5c2fa7081c ("leds: tca6507: Use devm_led_classdev_register() to simplify remove path")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---

This was already found and fix is in next.

commit c92d6666ffaca04015e91df3b1789c15c965e3d2 ("leds: tca6507: Fix use-after-free on unbind")

Andrew

> Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=y) with the leds-tca6507 module
> built out-of-tree from the 7.4-rc6 source and a stub i2c device with two
> LED children.  Setting a LED brightness and then unbinding the driver
> gives the report below in 2 of 2 boots with no_debug_objects and in 1 of
> 3 boots with the default settings (in the other two the worker finished
> before the structure was freed); with this patch applied, the same
> sequence produces no warning or KASAN report (1 boot).
> 
> A reproducer is available privately on request.
> 
> [    6.967460] BUG: KASAN: slab-use-after-free in assign_work+0x49/0x1c0
> [    6.967466] Read of size 8 at addr ffff88800b37c0c0 by task kworker/0:1/12
> [    6.967468]
> [    6.967471] CPU: 0 UID: 0 PID: 12 Comm: kworker/0:1 Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [    6.967475] Tainted: [O]=OOT_MODULE
> [    6.967476] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    6.967506]  ? assign_work+0x49/0x1c0
> [    6.967510]  assign_work+0x49/0x1c0
> [    6.967513]  worker_thread+0x213/0x5b0
> [    6.967517]  ? __kthread_parkme+0xef/0x110
> [    6.967520]  ? __pfx_worker_thread+0x10/0x10
> 	...
> [    6.973678] Last potentially related work creation:
> [    6.973679]  kasan_save_stack+0x24/0x50
> [    6.973682]  __kasan_record_aux_stack+0x9b/0xb0
> [    6.973684]  insert_work+0x32/0x100
> [    6.973687]  __queue_work+0x748/0xaa0
> [    6.973689]  queue_work_on+0x7c/0x80
> [    6.973691]  led_assign+0x113/0x160 [leds_tca6507]
> [    6.973694]  led_classdev_unregister+0x16b/0x170
> [    6.973698]  release_nodes+0x5a/0x90
> [    6.973700]  devres_release_group+0x149/0x1d0
> [    6.973703]  i2c_device_remove+0x6c/0xe0
> [    6.973705]  device_release_driver_internal+0x220/0x2f0
> ---
>   drivers/leds/leds-tca6507.c | 13 ++++---------
>   1 file changed, 4 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/leds/leds-tca6507.c b/drivers/leds/leds-tca6507.c
> index 07c8f8deeed8..a72836726585 100644
> --- a/drivers/leds/leds-tca6507.c
> +++ b/drivers/leds/leds-tca6507.c
> @@ -73,6 +73,7 @@
>   
>   #include <linux/module.h>
>   #include <linux/slab.h>
> +#include <linux/devm-helpers.h>
>   #include <linux/leds.h>
>   #include <linux/err.h>
>   #include <linux/i2c.h>
> @@ -733,7 +734,9 @@ static int tca6507_probe(struct i2c_client *client)
>   		return -ENOMEM;
>   
>   	tca->client = client;
> -	INIT_WORK(&tca->work, tca6507_work);
> +	err = devm_work_autocancel(dev, &tca->work, tca6507_work);
> +	if (err)
> +		return err;
>   	spin_lock_init(&tca->lock);
>   	i2c_set_clientdata(client, tca);
>   
> @@ -764,20 +767,12 @@ static int tca6507_probe(struct i2c_client *client)
>   	return 0;
>   }
>   
> -static void tca6507_remove(struct i2c_client *client)
> -{
> -	struct tca6507_chip *tca = i2c_get_clientdata(client);
> -
> -	cancel_work_sync(&tca->work);
> -}
> -
>   static struct i2c_driver tca6507_driver = {
>   	.driver   = {
>   		.name    = "leds-tca6507",
>   		.of_match_table = of_match_ptr(of_tca6507_leds_match),
>   	},
>   	.probe    = tca6507_probe,
> -	.remove   = tca6507_remove,
>   	.id_table = tca6507_id,
>   };
>   

