Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715448;
	b=GMM7JZlMhE/d8u5nKxcI87a360cfdjzEvh9tVFK+Nk/diYRhtzpbBicvsywI/hS/sDzD
	 tNit/VtVQJO63eFvFDKarJ+AqJSCmwuoLhxDFzjFaD8x80mFi+CoLjZoR2++FUeBvARu6
	 +BGeasAtGW9Ws/t7JSZU5k1sQc/eqX+JzwA8AAWmBRBAKmATqHSJuF1//II2cFqO65JlU
	 kMrbnlJVTG15GVniXlZZHKhWdSPYXtTLfV6tR+ROfmt8TbZZ06OpPmjKSz35xPwjLznRK
	 mSdHakLK7dsDsAofux7v9ikCoDFGuBGtpDBY2VrU9kSmZ4awITGXi3hy+x/GfwPJnxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715448;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RTCDTEtEMmEr5hMIuiUE5v8GlKCEgLjy1xmLQa3UvE8=;
	b=uVNynwAPoUcumTLjhmP3GbgR2xE7e5a/kt4sLZE/6nv+W5LvUpHhVtnyJpLsCIfyzhj0
	 Y0T29S4pvn2qAIVDqT6CvIe30TH+HRiYHblXCDWWksfqCxyT/BtJasNAHiXL1maWHksFP
	 F53TJ6WqAMq8qMsjiiGt8hQfSz046sbGK/uM38lJG4YMP72EB7yr92pH8rjIj5MfgGI/F
	 mesj6TLGqTRZ29uTR0YMUglpYRLfeDU334oKW3Hnb3EzcNY14MYJHR3WqV877nmLmj4hF
	 LsY9OWECKBeMFzXDrjQTWMZ3jkCIp3GvLr1gbFQ7hfqKnMw29trgYGwDEspZDLzezQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GyJOvoN9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.0
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazolkn19010000.outbound.protection.outlook.com [52.103.13.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338D1606A31F;
	Thu, 31 Dec 2026 11:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GyJOvoN9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZR+/ZJ3/iUh9SFYQCzGtpOUn32LGgCC3M3iZCyrU6Uu5QlUNyW6nuKNEHOKKLk6MygS0mGbnHvkJF4QxzYXolNGsxfJ0Stgh68yECIAsq7v5yDj5PHyflUOH3bx7mOZTrQmTkprwXbDE2JefCYg6snKVzUtD7SbHT5YYJwnT6THHKAoLChv/wZlj39MBg54K8r3fIhGxcHUFaHVdFpBa78VHEC942vHXaoNhX7ohgU6XInxl9/1i44NcJadbrGg/YfVLZkbk9YoIgTB4MRglNjfudR7IHILdpxh2RgEmKmG2LxRlkMhBsEkhLJMWCIr/et3rExI75lGfLQHo9MYAgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RTCDTEtEMmEr5hMIuiUE5v8GlKCEgLjy1xmLQa3UvE8=;
 b=F1mppfpE1gkJJ8C6ohaZ0DCa1dLh3F678RubT914Ns74yuuAfbOtnxpsw8a7GlDLGQsEkjmCa4SHBpnfLx0cJwtn4l7R/d3HpwT1PctgXLbc6+KkF+OfWFsG88HN8A0ql3SuHgJnEvzEO4zTHEZvp9xNct/v8sbF7g2wArMjBrJKRocBNkCeDSO8hae1jIPZWs1zTcJjvraVh5bq2zT9SrOMJll8ClgdGY3J3zI+AS0Yz/wfYQ+C3o9z7Lz/qgk9wGUVXEXBl8DGgOawJGHNwq93/NMItKNWYAlwimmsKuy6jTCGXFNSZauKJK0rjeakZjPrR78YHc5oGeIFi7U7RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RTCDTEtEMmEr5hMIuiUE5v8GlKCEgLjy1xmLQa3UvE8=;
 b=GyJOvoN90M8+ZqewcrulR7dA+Tk/kEL2abeUfZRyxKwIql8972UGU9S9gm7b7qmhbCVUs/jOYTnMmt04Q4kRLOTUt5LpcFlwg6LphDAV7pJdAxe3DrCmsTJ4y4SFIe69uPlOQl/N4VNAEj8wqiwbruA8EmhZomrQXgyQz9DguFchQs/XHiE/0/UHfpfzdyyUMzkEiR0d2l75zrJU9AEFGm91RZqerOBJCVAWs4gBMn5zFdn4cAY9HrR6m4TQxaBiIyIb0SkXEp5Pdu4C4WowqLIWElWBIf/P1PlAlPIWMBwA7HcsfYHlMr3/Ma35JwSFGYFKFO+Qhc/FzjyNEcdkcQ==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by EAYPR22MB996914.namprd22.prod.outlook.com (2603:10b6:303:2d3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:10:45 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:10:45 +0000
From: Bai Yunquan <liaic@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/5] dt-bindings: leds: common: Add LED_FUNCTION_SIM
Date: Thu, 31 Dec 2026 19:10:07 +0800
Message-ID:
 <BL4PR22MB595805ECBA25033671B584F2B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231111011.564824-2-liaic@outlook.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PR22MB5958:EE_|EAYPR22MB996914:EE_
X-MS-Office365-Filtering-Correlation-Id: 416af288-8361-44ef-ce18-08df672eb777
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|260925184616899003|15080799012|25010399006|51005399006|23021999003|261223233016899003|5072599009|8060799015|25031999004|19110799012|24021099003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?zX/3cEX1jjdV8HbI4Cf6uXHyfkWq+lLxClmQCNKIjff3nyf/ELscdL3YuGnf?=
 =?us-ascii?Q?vbEb4OP/d3ohTwBiJ1jIp1qLccdUp5knS3swMU05/7FVOs07cAaxOjliEQVW?=
 =?us-ascii?Q?8DIPmKtp7OIlFfbCEkyRNptv54/T6i+ycBnHY6sNrgpE3bGY/a39MEcXKHn5?=
 =?us-ascii?Q?smvLfXWLB+FIc4nvkt3JiUcg3LN2VdO2dBJnQgied+csIbbE1Q/l+eK4Zokk?=
 =?us-ascii?Q?irTIUTKL6WjZbCp8tGzJwaKA7kWzOXB/v01B7RJphNrU6SahfwvBJVPognCY?=
 =?us-ascii?Q?/e8HAIxtVLbqgHSv7aZteahIo+/R3QfJp7R10QusNncZZlYnuK1xjk1yZCR2?=
 =?us-ascii?Q?lvHJhl9rnB1mhTtbtjuus4iLvlN4UFyEDHDGTDOrzeZQMDBYIJzxFS3K6VRr?=
 =?us-ascii?Q?AA9rGQ3SObLaT62JXUonvvExSfQPd5/7riuyAiajBKDTNcC4Kya7YRUkwxSK?=
 =?us-ascii?Q?w4XAZIiZb0ICLJj2SuVQclA9giQ4ciCwW5XB8EduYxGZxhH7h4L7MJgJQj+F?=
 =?us-ascii?Q?23XUcQWT/DrtROu9DSVw2OPgWz3vOlI3zWQIn4teE1DReclKI0DbA5Bc+TyM?=
 =?us-ascii?Q?Oxi4XPwZ9GA+XccYkITv4dewNzxv+jB4ZS7pjp0CodQvPBRxQywv7i2au9I+?=
 =?us-ascii?Q?abs/6OtQfQlYwVuycKi8seJ7xPMKi38xQgGBi7v0M4byV5pJUpKuFZqTK3Ph?=
 =?us-ascii?Q?YcCx+yYN6wlB+ZLIE5P12NumPBAFzGQ6p3PRvuG7diOgEHkf1lIVbAvwN/sX?=
 =?us-ascii?Q?ckkqdukJlSiQ1D+VPhhIfbno758zOEHZZdDO4krmDome6sQBEF1L+3TRMvTy?=
 =?us-ascii?Q?BJCB/iZGNrP4zzDhHzae+sFfB6eSbYikscWCtL6RVL7sy+85bqKw0yNCOyWj?=
 =?us-ascii?Q?9qSEajAEQ0ujF/iVXSWx3rPd//iQ88CDMBRxBZB+vC4Z1NCNH29RBCLGCd/F?=
 =?us-ascii?Q?pm4WQ7qp3DU1lX+uPqM+Hw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?AWlh1aWytNLn6oZjlKy3W+5oG46cB8TtcBOny5Y4yKLly1O36ooANIp4XBpR?=
 =?us-ascii?Q?HJjuJXJgqTlZQcKDdDE/vT3s1aqRWYtnKvtroiFXJx22yxmf5XWKJhXiDavG?=
 =?us-ascii?Q?rHmDj6VgNoGoRIVCdojE43ncdUeChckSdMiv/2TjfzaQCie0grgxm49z6WF3?=
 =?us-ascii?Q?NSs6w2MM7VwjbJrTAC8eSryyMNEmDvGt4DO6iswVWygp4nEPPwmC0GYQ0tSy?=
 =?us-ascii?Q?8xq4nUrrhuLNTxMbRAz8poIzt/wqeJbwCyIYlssbvWsvqWmgV9sVJUJrwOn6?=
 =?us-ascii?Q?Zh9rMC5RWxh5s4bcrRtthkJ1DBCbw7gItHF65kZbikHHv1cwlpzLE0sTOyQT?=
 =?us-ascii?Q?euAbXY2/NpDulxTjSYl+vU4VVExi+vpx6y4sntvzOy1E0MG6M9HnJrThEgHE?=
 =?us-ascii?Q?Shoo56eETWjDDt538M1PwY7/BDB/CMwnijzExn2ygc00Mk5t2RuPs9f7aQ8o?=
 =?us-ascii?Q?0CZ7NJxk3B5NMZkslKxneffkAHjY9Je/KuQIc28+yWThM1sRKHaeg9hsn+j8?=
 =?us-ascii?Q?3tI0pQbUkmkbm0C4jhqnsHUzrd9kXUUJzH/RPd6VUFLmwa/5DWCaPwU+MwKk?=
 =?us-ascii?Q?O6RTJCyH3BcTwMFPwHTVF1mXatIQxt+s/vV9D9u3jVGTkSVQA9VZgB7kxPRh?=
 =?us-ascii?Q?xvZm3KPdSr7bgupAFo3wF/39fM3hpjZIF1Ybpm2Uyo8+iTW6Hr7zlsGDW5Hn?=
 =?us-ascii?Q?HlZ176SO9nyOAbOfNclQWVFpJgDVFysO601kbZ8zZAJQGVWtIFu2U7u3j7AE?=
 =?us-ascii?Q?mUFQ/ghng55CRq5eXFxBWXyCGTcmDQOmKwcf9HnFbtWLzYKoEPvryu16Aknd?=
 =?us-ascii?Q?X9Jj94/I/lxggy2ORJkgHFr4A94ii4gr/E+3JXOdvQK8/JbJ2AUaiw2W2t0R?=
 =?us-ascii?Q?fBMiPHsKoGJ0gCZAUlMUXyJiTY4z467C8HP4IVXjEm/pqS00Ei7ZCGR3MCYX?=
 =?us-ascii?Q?9OC/7r+VE03nNQuQUUU4dX1VBLFOwMhBrVIb2YenfekbmIdUCpEC+HiNYjzi?=
 =?us-ascii?Q?5ogUB9bGhC+4m6xiICmo05uJMHDw3Zf76MyRAhtAL20dljpJxtFkSJn/Sdm9?=
 =?us-ascii?Q?7e9W5WlQpl5DLML7PuyyWyhFdBFajrUqqev3/Zu4Bthcp4S1RUWVn+SEjUR8?=
 =?us-ascii?Q?l2hvNhYEv05YjX79Gqj7J5ddSvQNcCwlX8K9xxuQrJqDo6E6FE2qnE05KoOz?=
 =?us-ascii?Q?Jd5dHvqfR51HTovpP+9nDJyaQx504iHCIqProDwHdZmiig/34EL8IRNBuFli?=
 =?us-ascii?Q?NFiaA6byvym1SJZsNwbmd9zNwulE3rOICXF5YCfbeW56pNit+JUCxh7uE4Yf?=
 =?us-ascii?Q?sC7a1Sv1se4IbnpKBdYL3R0AiOlDlq/tgk4h2I70eFl8bhW0W34RmRdu03rb?=
 =?us-ascii?Q?912oeHcMOneRkXCrBgQkyrOVbWhsOZIkMvHmzeq6aPTKgfI3vwKhPlnb6TeP?=
 =?us-ascii?Q?TwlrqpNWBek=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 416af288-8361-44ef-ce18-08df672eb777
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:10:45.8045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR22MB996914

Add LED_FUNCTION_SIM ("sim") for dedicated SIM card status LEDs found on
cellular routers and CPEs such as the OPPO CKB01 (SoftBank Air Terminal 5),
where the SIM indicator is separate from the mobile network indicator
(LED_FUNCTION_MOBILE).


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 include/dt-bindings/leds/common.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/leds/common.h b/include/dt-bindings/leds/common.h
index b7bafbaf7..820efc693 100644
--- a/include/dt-bindings/leds/common.h
+++ b/include/dt-bindings/leds/common.h
@@ -97,6 +97,7 @@
 #define LED_FUNCTION_PROGRAMMING "programming"
 #define LED_FUNCTION_RX "rx"
 #define LED_FUNCTION_SD "sd"
+#define LED_FUNCTION_SIM "sim"
 #define LED_FUNCTION_SPEED_LAN "speed-lan"
 #define LED_FUNCTION_SPEED_WAN "speed-wan"
 #define LED_FUNCTION_STANDBY "standby"
-- 
2.56.1

