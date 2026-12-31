Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715478;
	b=q9Us5NbU0zzm2+j52PejEdc+s8xSWcOAQGuKu0SECwS4veG+SeTEDWe0qOhPBGSvLA7d
	 UoquWeTFqz5fzfblW68L9k7rORQD5rsV1h8a2wSUcbi46qym9QSL+pXcT1glLlRzzjJrB
	 bU6p7UvyNvHfyDIibxaohi94fKOcwaBiJVX8B3F2KpZRorRORZabE0RKfV9T4zitxHhH5
	 x2y46stp17WFBmn+thpN1F3VvUetTi/ZGWWBIui6coSPeVU8rO+E0g5CNDeuBi3cEsM0R
	 EGqGgka7/w99L2Jxkcp2lE3Hqy16ddFWVST//5iDlhJxf95pHFDvl5JRJx71paFqt3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715478;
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
	bh=e59+fs6oVguSbhj4F7kVTltLQ5bBEwWLSCRXL21xQ74=;
	b=O4broCXTx1YEnLv93tfuYyOe9VDTGmBRdBD+oR7e04JZDQ0g9q/xZnCncUqTMEU8fJmK
	 sxqQjbvNNK2dmi++XoyoLiw7jUVb0X8WRuLcmddCvz8F3KaRZEQIglze1fwSRO6eJ2Bxf
	 qPKktRr/YmHlIjTfYoorOpeToHMR7YZXAxHxGGaklNQXf9VlZ41ZXCdCXTDMwrzGn/PR7
	 PlT0Rz/bSwR6qqwz/lGGpgfskZfQby4EA5+F/2HToT14oTsbTMb9F+UPoUV8VfhqPW/RF
	 PETQ5uhAEFuzvJp/sm7bwx8yZ3lBrSD5z80bRymt8fsYINFWuoJx1sC4Y0Fmta4EK9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=n9HnL0dq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.10.32
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azolkn19010032.outbound.protection.outlook.com [52.103.10.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614B4606A31F;
	Thu, 31 Dec 2026 11:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 614B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=n9HnL0dq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WOTND/TA5zE0eCa35fEv1KyZ2bXZ+4jFVJT9igG+HRnHguHjJuR0PWN3xnCrhsgY5GBVq8AG5h9mqlkG7M5+D0sNXgCScqPH974rNixMy9n3dszu5ozhXFO0ou8eR3hRPKFrcukWn+sPg8PVw5TNfQfXS33vwyEL0bngyobMBOTIPis2TdAreZIRGUFDZEAMBMJNaoKvUvVJkuJ/tMfqj/1k5TnYkLIJILE75ZyPIGTpVUTX5vhqhHjs6XSswcY0hkUfpiBwg5aWS6HC+WBHh1JhtjNdvsHHbkgHNdQWD8HlRu6KSypudIQJyYf03R5+RnahEX1Inu8v9ZIEm1cqyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e59+fs6oVguSbhj4F7kVTltLQ5bBEwWLSCRXL21xQ74=;
 b=q+OaIFqHAIzaED8kx2abpir5jWb4YUf4+C/wrn6yoGDhCyimtOXI4zRtPH8YG/LflBhFWMeMAHZ8tnrN+GtjG37mDcZ1kYn52q2LDalOyYqiQiMkNUQi4UJW7fuVLdZUh0JTmV8Z/2JZUG29fAD08etHWh2I6i3IsoDhcS7+Zxy+zdByURFjVhCAYCaW2dcEOS9f9Kb+Wgxt4TDVbfzpU8VQGK6u5YMnsZ30WesIWyp+NVCJLQjzMYVzkpwi7ijHozND/o9uDJQn0whh4lCEvXGFG5bQi7uZeY1Fcm/LnsRqQJR76T3QBaG7/hE4AHzd5wH77/WFruwbsZKtEkM9BA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e59+fs6oVguSbhj4F7kVTltLQ5bBEwWLSCRXL21xQ74=;
 b=n9HnL0dqo6YmDWQf2KC9tSxDfY9O4rY7qTmGPtNgbBbGuee5IWBT35wgrXtPq1NVaf9bD4RVFxfb4Ak2km38g5bHVMM5XanF8MyH0No4yEzyq/X6Mkn/nUnhmWRRwf/qf7mJvnQ5A9uWdmwZ1Wbay/gMmxNVPaO3ZrPF/glj7tVjeY/WQwwd5ST2kJIBE4DpJePrIUHgUTvzSmgT914MmzEeZJd2CCFMk6MJeXPNHxH8NrHHu+MYVVVrfXlyKcb4TpzzGaRM/y4B6iQDDD7ECxQK3Ajckv56bNQ2SYK8awBjHR4izLKeZdZfu1bflL47jLU4Vao/CPmdfml4pXfxdA==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by EAYPR22MB996914.namprd22.prod.outlook.com (2603:10b6:303:2d3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:11:16 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:11:16 +0000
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
Subject: [RFC PATCH 4/5] arm64: dts: qcom: ipq8074: Label the GICv2m frame
Date: Thu, 31 Dec 2026 19:10:10 +0800
Message-ID:
 <BL4PR22MB5958F15E6E4AF587C489510EB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231111011.564824-5-liaic@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: c30a96c8-637f-4054-cbd3-08df672ec9af
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|260925184616899003|15080799012|25010399006|51005399006|23021999003|261223233016899003|5072599009|8060799015|25031999004|19110799012|16051099003|24021099003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?mDuhBbupI9oMc5l7hWY6L0nvJa+xo3nkxtgcD5516pqI8fs2zqSSSDgt0QFw?=
 =?us-ascii?Q?Ehypy3IU4Fkta/ddKlcyFshr9gtQiozU+NQUki6ABFMl6boFtmjN6dakL2Yb?=
 =?us-ascii?Q?NapqlLvP+6ujv3loFFcuCLWvTZlhX3zbNeIzffR/Xrs9d/Gsr0qb7ekUUr+Q?=
 =?us-ascii?Q?xVL2UF+/NbHugD+/88KvKl9L4oUADJgdjjAKb/7cjrmvw7ElM8SrsaXgVlyK?=
 =?us-ascii?Q?+QYs7o7ye4BD01EtV9Y02jJslcveSmPUbkAKz7dnruLlDkuDF+CkBkHlIPZr?=
 =?us-ascii?Q?kDTjtaopzc0u7fS+KpnpaB+2o+TAwdNa6HdNY1Del/xJ5/M7a41Ij3CAE8Rs?=
 =?us-ascii?Q?1Izr7AoZnNRkq205YE4zovrGnZdt7UfIj8wrPpr+BWo9HCPDoOJrRz+Krj7K?=
 =?us-ascii?Q?6jBAxuUNnq87O3ghtzRD7souTYcJ8wCvJ73D8/a65gw7kX8pqk7OOgltQQeb?=
 =?us-ascii?Q?OV5WkCX1HJDHKNmQEhVPQpRG4VNYYAxNJPwGLQiSGPcQHrsZxWnItM+1bW1k?=
 =?us-ascii?Q?iOxUeUpOyMVyH7apPtsUb92UZz9oG5cmZInLJXy9wzfh/MXM8q4o5EIhx9Ml?=
 =?us-ascii?Q?gszDNvuraeNlC0WI2A2ryynRNDSx1O5TJyy1Cm+m0m9ucz/HkThgyK4Mui5x?=
 =?us-ascii?Q?6zT+FMf3b1XQR2Gg10GSxqDP2ZdlQ3FdLTk9gePx2GcEKyQb1w8jl7FXUc8I?=
 =?us-ascii?Q?B6f4juT5dn7lyxddLhb02ZRz+rEt7vslkkSrtEbMa+rt1tbVyOVsgbxoPQ23?=
 =?us-ascii?Q?Axj2u6QmunbYzWz9V5nDYHjtDAwLr5N7phEnJ/gtiFf65QBORS+mR3XNhLSb?=
 =?us-ascii?Q?obxMewr+LfYH73/hu8xwNQ0t748u1OSVTifWVSr1QymgUHz7jncgcHYm2R6g?=
 =?us-ascii?Q?IQGEoVl9DMrazmDG4aFD/x90X/9tYgHJggVmjllbCk40yYzvzn8yxV5w8z9W?=
 =?us-ascii?Q?s2609vXdc+CYFJC0jdBtDytdp5B50zBKil5BM4Ln1Mh3OkZJUcqDJkVItGib?=
 =?us-ascii?Q?tTyve9JvGVQb+69XdGwNY14BwpUMh5FA3aTFwwIZX60Fp9U=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ts9/salQ5ja+6ZIo9YxDTPkvI11UeF2rCwlnTWAu5PbM0CFvlgR1A30fghDW?=
 =?us-ascii?Q?3k9lsyTZ9N8CoYA8jBiq1luwXsAnLuNiQrVQs0U+z3Pz+TAWr4VhHNgOvaGs?=
 =?us-ascii?Q?R2SFeE5RNHVTQC5RblfVK9NitfxL6ZsjSXRYxmecK8hXmmpySShNzY783T05?=
 =?us-ascii?Q?Kbc7Tpxp7OKxpwjA+qiLHjkZ6NJZCw0cjmjURvK5sDGXxJbnXR0QbR2vXDEc?=
 =?us-ascii?Q?9ve4xUM9VRSXVK99WLEwb4onR3X83Pr5ACiCaMNyMa3w4iDW+6h2hXbHWRAi?=
 =?us-ascii?Q?k71I6jYQ7A3KFUwCddjKAZ6ixTJ9w3vsJv3EA6kB4N4gpxWkDD8mo6Wm4Yyl?=
 =?us-ascii?Q?aWxt8mwKrRxjVpQItOyA1/xaFbltSNaz59KTIrspZbZhezcAz35UCwmWuSYO?=
 =?us-ascii?Q?WZaRyg2z2ZJyMN3YvrRa5tRvwfimme9XRT1PiJy7Adwe7fU+47NCFq70DokQ?=
 =?us-ascii?Q?CigNrLEXTcA9ZUH2w44eWmB45lyHsWoAopnKW5AshhryH3VNzQoZKToH91o3?=
 =?us-ascii?Q?gZM6Vimyhi4qFkZ+Fi8sr7sZQHieDJUf1Gw37Mv8VqTk2GFHfdBPfSO73CRo?=
 =?us-ascii?Q?SrJDWNuRLRBZbVeePLeH/+chihj9ubIh+fsMEBfyXA53kh3exrZqqBKaOxw/?=
 =?us-ascii?Q?ftbt+tDzojcaB4Wk0mVHNOQPC9k6EzoM7No+7v1U5rHXp41R+8Ty1K8rXTVE?=
 =?us-ascii?Q?A9Clsf3vY4D08MdL1mLOa8ZPZQWzJXB8tO4S3FAy0cyZY1Vb9RsKytAfsDwv?=
 =?us-ascii?Q?yglxy5bVewYk0FrcYYaQvw0XpovQPLncpVUUlZ+WENGGtiEfXkMpzzPxWWyN?=
 =?us-ascii?Q?EeCW+8X1BwOd+EYcxpRBdqO8P7A4SNyjR/GRidFBa174vKICmfCCACX8VbRx?=
 =?us-ascii?Q?4jRcaQw7cPhUR57HWu19agMGfYIjL5K8S7CbKa3UjVgWECjXdWiajHN+EJPI?=
 =?us-ascii?Q?dYiECB8z6O6om7bv6Z26MLeZVZfnl2zQ0sCxZyBo8TDQ3sTzt03fRkTCPHbg?=
 =?us-ascii?Q?dVata/5gRTAUzlvxEFTCx+8oMXApm+MKtS5oUyq5LI3Bb2cRKQMbmYqXbMcC?=
 =?us-ascii?Q?84HcsbxVAm82f8Jau+cgBMbzBMviGS+j2mHe26UyQCGr4wsDxBfDc8cPqcQT?=
 =?us-ascii?Q?T9cXe9H2FIoDruS3Bjtn5f9nfeMG0K9yZQhuIHyWwlgrurZVgnO/oCVcIW1u?=
 =?us-ascii?Q?L8RFvuzvYPAXrcAHQ5Sp+n7/js4HEXbWYOsFItmWZkgmKCRev99GqsYfqftj?=
 =?us-ascii?Q?tgF3WzjvYrclbQN0Y5P2yZJ1L8c5n7pvEcbiRRNK5rnuXArwI1DPtEK0FZI0?=
 =?us-ascii?Q?SdulDCe3QIhKyr6Cob5uI5fV2w4YcLWDUVhVIgxb/xOG7AIpYjfvf6wTRHhO?=
 =?us-ascii?Q?CQbCmzZPbYx2CwmsOuk94WvjZeTW8jQvWTbS98NRmR9OMTE/zpTcV4J21548?=
 =?us-ascii?Q?F/HH2ZHcz08=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c30a96c8-637f-4054-cbd3-08df672ec9af
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:11:16.3507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR22MB996914

Add a v2m0 phandle label to the existing arm,gic-v2m-frame node under
intc, matching ipq5018.dtsi and ipq5332.dtsi so board devicetrees can
route PCIe MSIs through the SoC GICv2m via msi-map.


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index b1093fbbc..2e86223d3 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -747,7 +747,7 @@ intc: interrupt-controller@b000000 {
 			reg = <0x0b000000 0x1000>, <0x0b002000 0x1000>;
 			ranges = <0 0xb00a000 0xffd>;
 
-			v2m@0 {
+			v2m0: v2m@0 {
 				compatible = "arm,gic-v2m-frame";
 				msi-controller;
 				reg = <0x0 0xffd>;
-- 
2.56.1

