Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715489;
	b=wCqif9ED96TnISBAF1AcGuU0tP+wHGX//fjfdGfnifonEPUgEhl2o/DroBiCirx7ocve
	 fQZqbZZR5i36cXHU9L+6z3I5DWcSUAPeqNsDepZAATPnbRA8QudoO/jTP95gJOzNVnUZX
	 ojtksrr8IGAdopt8J2ZTd+kEI3KXbJBknVH/D9BRo8pPQX1cqLsR/24D1qOHT1j2zP8/r
	 vMBZw1wGtYJbccQbJMcbhl8FnSr8j9eQX6K+H9+X9hrMjZUazMUzpMqMujJ0Z7EOs1TMH
	 8AXbjnDfVJcX2HXuFUGJxsR59+N7+gSxg3B9uzMtTkV/iHEIxu7CobS2S1wA48TbXmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715489;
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
	bh=HJPoYrGTUgsdCB9FOUajjuQE5lvXAu6ZqB0MVqpubQs=;
	b=Sg6UzfNxmSUNyCWyTdATLZs+oRWcGHfzgCGim/FIHMrgGJ4TBBb1JV4lp/NbeuFrIDS3
	 OXNlJmiSxNOhIkQZX3NAa/rdcChvmLd54Cf1jHVSqVOGf6hiDsvgisP9yJBywr3nreTzG
	 yQoUyTEmNUbFg6zNGJ0zDLh74WGaSE3yIg1NRiDkTxTgzml/iS+25xsHlENHn4zUewUow
	 fKv5AIMih6kOkrph/Iid0nwkxaqMWGFLiKYn8cGFkBGFoC+vmAZHmWsyoJfXo+nbuQlAc
	 jrltfhHMcsAJYphsmDV3awIGIsPw3UgNbDE0notRzOrfTJPjHRdEGj/QEwaquAaVGWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CZT3xtmI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.57
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011057.outbound.protection.outlook.com [52.103.14.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDDE606A31F;
	Thu, 31 Dec 2026 11:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=CZT3xtmI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eAd3zTMOKQajfiC4DYq17XZKksvcJxU+1vnRDlM2rlG9DEps76iZAbvP3Lz6H1qNYZaTEOmWm3cJwc6+A89l58BbeeY1BHKxOl/o8mknHp4LWInKDf6xbIKZmqhwl16pkShCkpMBtwTM78+8We+ge98jMDpFOvUlUYCT3ZZnTDfOpVxQUmRGn+04kWAXUv4yAeiDrAUiUeT5jdwWlF4jfoPrcAksUxt94N7H7z7+Yw3SOiJ2MwsnYtKUzmXBaFlwaHcmXRVB3DnO0pBH3k/mEwovrcN0l868fi63mThim+bMpkX8e4sWKimXisxpG6XwIM669xkslvXX9fknhHHXrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HJPoYrGTUgsdCB9FOUajjuQE5lvXAu6ZqB0MVqpubQs=;
 b=HKB8ddOT9eUceWzrTbqbOP5tEJ12tr/VTr0jULR6vlBQ99PbCcMir/qWgw0R+zEqvgSN0I/qoCaYsiLWjtH8UGXa7xJVWDhIPAKcnP2le4hXHId8OQI6C39tCPIah+zJcfZprV6WPihEVGB1Jkhr8na5nDo5TYU4JInALFXYAMBCkVy4nDehOlrK2r5TW3LsSsqfIgDtPFiRxWp6hhPCXVQKQWMfD/qwk4/qM3WlwIdwQh72GHb+sx2YmUCxtBmRarQxM+/OkzOLmmYTT+ljfBhXyjdtQIUNnEqEHe0B+qkSfR5oeMtMCYtSqnhQBiFUkgI5vuJ0w8G3v7P3LGTRFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HJPoYrGTUgsdCB9FOUajjuQE5lvXAu6ZqB0MVqpubQs=;
 b=CZT3xtmIySobbJzY3HQqyyWZ+wOzcb5biIWkxEbuqd0ERaMaPiVoFnVRudFQIpW4Nl+u1MvQh8r2NTTRHeWc5PevBDyg+hNiXQ7aCDr475XJz8lBFnwXx3MGXRE7jNH0eyE07XepP8KWJs4ED+LG9+DxHh5aFMfYmiLiyy3kI3soZaM1qdKsVrlqLAYkKrUmrBw3mkIUgQC2cOEW7lVHTnG2Hg6LZFVWXnM7PKaK6d5sVCElJrgm8HiL970AEKqXGmJP+DHMiuSwznaxaD5Wy34vxxxeR6e/reJASSRBrFJatWlu6fLUbK3bCybZxqw5Ia2ErUlty3J8AeiWv9AF2A==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by LV3PR22MB4483.namprd22.prod.outlook.com (2603:10b6:408:194::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:11:25 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:11:25 +0000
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
Subject: [RFC PATCH 5/5] arm64: dts: qcom: Add OPPO CKB01 board support
Date: Thu, 31 Dec 2026 19:10:11 +0800
Message-ID:
 <BL4PR22MB5958246D73B353E899863F01B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231111011.564824-6-liaic@outlook.com>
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
X-MS-TrafficTypeDiagnostic: BL4PR22MB5958:EE_|LV3PR22MB4483:EE_
X-MS-Office365-Filtering-Correlation-Id: 66e349f2-0df9-40ec-96fd-08df672ecf42
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|12121999013|25031999004|23021999003|15080799012|24021099003|16051099003|260925184616899003|25010399006|41001999006|5072599009|8060799015|19110799012|51005399006|261223233016899003|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?6S4WXiuIH7qMb4QZPrDcWVnoDN06wFIyv0GbvXF/WoLyOYZWNwtGqSeTIpK9?=
 =?us-ascii?Q?qMSaIDeSnAFNMJ8cPwlPsoB77eWDvHdrp3IK06NHL1gxE2dGBHaXOLAdG5mB?=
 =?us-ascii?Q?T543SVC6nP/HJcvlYkL4QLP/eG++oFI35rXVPBBwnWLFRfvH5ADApZeBTGXO?=
 =?us-ascii?Q?5LlS/c2cLzx/XhL8+gY4gMgZFzVkk6j4Kw3ZI/ISyutJeDwTPGL6tWJzCDa/?=
 =?us-ascii?Q?WCJyFHCKaCAA2HtZ9ENWgTnn3SX/4z60Qtkmp9ryASttUG51aLT1FiUBi4FD?=
 =?us-ascii?Q?DcWLZl3B9T7stVpdiBQrvfglwXmHJOdVKFN3ezUJ5b3RsZw3TU6//ox+C+VE?=
 =?us-ascii?Q?uGfcihPP8gDQIBr8WubHqBKavKnAp+0AqhxeQP9y1XDe75h6ZiDVFa6cs66V?=
 =?us-ascii?Q?f3hmrOeRp+mQmiCUIPtNx7x2/hoeTN25kdLYK3eAsQ+kAoXj1GGPsFgKvjzk?=
 =?us-ascii?Q?8KYWlacyfFZNc4BnjUTgz5sskez2vsmADozXUygi87yD3OJ43McZr5m5DwS5?=
 =?us-ascii?Q?7lpyOvZJJ2BnKNQykr5/LvA9lCRE8ZZknu2hsuXru94VZgaU2IPQ7Uj2Bk5K?=
 =?us-ascii?Q?3joKE/WmDggparFg9D2THiF52Q2VQJhdfjBUf6nqZmY3eo55d2WK1plLmIAJ?=
 =?us-ascii?Q?SWTDPeM2LEbv+0g5eZrr11NOzyG9kR60u+bRVTYa6eTS9PufZr4EHXTFFUAJ?=
 =?us-ascii?Q?QIEvGYSFZYdTIlr4sPsE1kjl45zJVvTLRCGaBiXjSR+ElGwb2qjgiqJa5X5o?=
 =?us-ascii?Q?TQEknmeFF1/RUYHu56Fo+k3cNjM+3qSwJDUKZ4888ZaUV49j0++PRdpmE8hK?=
 =?us-ascii?Q?511vykpPAwVi4hNPXB+AcY8a34h8Pkdo2uF1PuqPBxO8JICEZf9Wg+OPDU1p?=
 =?us-ascii?Q?3s0JhzZGcWHp56JfgcCjLL3+bg3qcyqMSToB4/0/NXOOS9dMc6cQat5MpFt5?=
 =?us-ascii?Q?B7rAxDI8ZcTML0PlYWFL9sq2to8pMQc/EPOl+5AZsPdO5mXcOqxHujz5Lu4u?=
 =?us-ascii?Q?LgM4kM5C1q1j2vyD8ewMvIcaKB7qk2cmIDaANaKjxVr1VK58Skc8i6YRD6ZH?=
 =?us-ascii?Q?xfxoi2/e?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6YKFphw7O3UZrUEyeOL2AK/PA4VisauS8TsNEy5LS/N/dUEjyuItV7hxEyEv?=
 =?us-ascii?Q?r+ephQ2rFkJVX83B1goDKI9ZJZrdh3bWitX6ZkCXQchvvprVXGY2Pb6oB+Br?=
 =?us-ascii?Q?qU7IGpVeGTCi2NyIEb0ZfaEUTyOlSSwYpT4aZNX9AkzBT2Vnt5L1HLPjF6Nq?=
 =?us-ascii?Q?3jPfh5quwvF9CCiocOyVR5zhXU3GMCCWNA5fxuWxjKvVO5GNlXpPRQo5ksOJ?=
 =?us-ascii?Q?88f/1C6DWWdt9Eugl/nMmG/N+4koUghbUsGO/WkHhzEtttkr/5fuDOop8jhT?=
 =?us-ascii?Q?ebqwcpPwebLF8LyFqIPSaG9t2YHJBGfud7u+MsopGE6jtwLVqaoxfigae6GL?=
 =?us-ascii?Q?qe32zP8trVSTNoGOVdiePg83p2cPVFxnZTSoKvHR/44z1mLgKtGlR58MlXSE?=
 =?us-ascii?Q?Bc9Befq0sTrJOKfhD3LlOR48IE6LVyZjg1f1Cot/4hHg55aI+53ZvBG1pRMe?=
 =?us-ascii?Q?5E76wJVhW4elZziplIuhoBxFypqOt8ybPswq4wNLlWximk9SP52uQVbfD5f2?=
 =?us-ascii?Q?CPDsivxt8MWi4rj1XuOOSLPgUmYdut1Wc0ejUUnLvYhzmVQdCJDzA5tmYgUo?=
 =?us-ascii?Q?cvzfb8uddJdjMw3JPUOu6P/AdXWocxiNAvrY53SzrBHSqTr728UC4OoLyPlR?=
 =?us-ascii?Q?ASbiZG1CxKzMQ4k2nhSGN/8ySUUsmXj0g9Q1WYZaIsFVbPW1dRQUYwxO2/hw?=
 =?us-ascii?Q?nUy+hXJaZYxmKXdUBt8A9cobQj0dyFshfRJGRAg21XcP8tnbzgx/9ouUgUJs?=
 =?us-ascii?Q?0KxVCnFlDe2EPa6rHBfI4J46XNPf+jX//UbVwjD31MYBOsPq3wtCy/Po1ibE?=
 =?us-ascii?Q?QxX6/kpnaS+9vEYPqi9Xb7Q+9QvwSu4ZAQe9mZNKrloPCsBidkLRMRCOME6q?=
 =?us-ascii?Q?U8HdJfA6zecgNcXcoj+ERcNlE757avIXrXRI6TlAcpT7DIBt89XvMM28B16R?=
 =?us-ascii?Q?8jZ/1F8PpTi5+30cBnedTZuJcyoRHmZ1uE1pxkp/GLuAqPls7RhMJh/vK9nm?=
 =?us-ascii?Q?ixUL0C433zZKRgF0p9mcKTEbLPqGGK28sj18sCAuwlFpb3n5/OyraXZcqrHL?=
 =?us-ascii?Q?nt3snIy7KpSEDs6OzRuBtBKwUJjN0QKEYHGkNN/KcLlh15c0DlAae0NQAcBy?=
 =?us-ascii?Q?ovE2uoyEp/H9BhUUzFihSDNSZCdXHWYU4dCTlp6VTKiBq8mpvf9EAfFtEJFo?=
 =?us-ascii?Q?SjNm9+dKdZNXZmSUxqs5fsKCQRaem1mXm55uqXSdaAhvrJO5TCkwjMERQSG/?=
 =?us-ascii?Q?Ex/k3m/TpgdSpMRX00SCOx6Y9VrJ3R4fquPaQHEy0SsRep6/y2iGo9EeXRaG?=
 =?us-ascii?Q?o7ob84m4z/s/cMmuqvsYfVBWjPjQnMKusNG5hmnzzFWcfKvmpx/g//bVwOSs?=
 =?us-ascii?Q?Y6L7CsOQHpqsvL4b2K6pzJXADmjsZq1QzrKI2RJmBNtYCfFRu1ThrVFC9wg9?=
 =?us-ascii?Q?vWuLT3vsGRg=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66e349f2-0df9-40ec-96fd-08df672ecf42
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:11:25.8223
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR22MB4483

Add initial devicetree support for the OPPO CKB01 (SoftBank Air
Terminal 5), a Qualcomm IPQ8072A CPE with 512 MiB RAM, a PMP8074 SPMI
PMIC, 4 MiB SPI NOR using SMEM partitions, two QCA8075 gigabit PHYs
behind GPIO37 active-low reset, dual USB 3.0 host controllers with
series-chained rear USB 5V power control (GPIO12 5V DC-DC enable feeding
GPIO4 VBUS switch), 2-wire blsp1_uart3 (GPIO48/49) reserved for the
onboard EFR32BG21 BLE SoC (GPIO13 enable left inactive), eleven
IPQ-controlled front-panel LEDs (using LED_FUNCTION_SIM for the
dedicated SIM indicators), three GPIO keys with explicit TLMM pull-up
pinctrl and 60 ms debounce (including the front-panel signal-level
button mapped to BTN_0), and an embedded Qualcomm SDX55 modem attached
to PCIe0.

Route PCIe0 MSIs through the existing SoC GICv2m frame via msi-map for
requester IDs 0x0000..0x0fff (buses 0..15, covering the soldered SDX55 at
01:00.0 / RID 0x0100) without altering HK01/HK10. Keep GPIO58 PERST# on
&pcie0_port0/reset-gpios as expected by pcie-qcom. PMP8074 presence is
confirmed on hardware via SPMI VADC/regulator readout, while USB PHY
supplies stay modeled as always-on/boot-on fixed regulators until the
exact board schematic rail mapping is verified. Downstream-only Ethernet
switch/EDMA and ath11k nodes are omitted until mainline bindings and SoC
support land.

Based on the author's OpenWrt DTS.


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/ipq8074-oppo-ckb01.dts      | 378 ++++++++++++++++++
 2 files changed, 379 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 616596156..775b6ae5f 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -56,6 +56,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= ipq6018-cp01-c1.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq8074-hk01.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq8074-hk10-c1.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq8074-hk10-c2.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= ipq8074-oppo-ckb01.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp418.dtb ipq9574-rdp418-emmc.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp433.dtb ipq9574-rdp433-emmc.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= ipq9574-rdp449.dtb
diff --git a/arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts b/arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts
new file mode 100644
index 000000000..81e5e0dce
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts
@@ -0,0 +1,378 @@
+// SPDX-License-Identifier: GPL-2.0-only OR BSD-3-Clause
+/*
+ * Copyright (c) 2026 Bai Yunquan <liaic@outlook.com>
+ *
+ * Device tree for OPPO CKB01 (SoftBank Air Terminal 5)
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/leds/common.h>
+
+#include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
+
+/ {
+	model = "OPPO CKB01 (SoftBank Air Terminal 5)";
+	compatible = "oppo,ckb01", "qcom,ipq8074";
+
+	aliases {
+		serial0 = &blsp1_uart5;
+		serial1 = &blsp1_uart3;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+		pinctrl-0 = <&button_pins>;
+		pinctrl-names = "default";
+
+		button-level {
+			debounce-interval = <60>;
+			gpios = <&tlmm 34 GPIO_ACTIVE_LOW>;
+			label = "level";
+			linux,code = <BTN_0>;
+		};
+
+		button-reset {
+			debounce-interval = <60>;
+			gpios = <&tlmm 60 GPIO_ACTIVE_LOW>;
+			label = "reset";
+			linux,code = <KEY_RESTART>;
+		};
+
+		button-wps {
+			debounce-interval = <60>;
+			gpios = <&tlmm 15 GPIO_ACTIVE_LOW>;
+			label = "wps";
+			linux,code = <KEY_WPS_BUTTON>;
+		};
+	};
+
+	leds {
+		compatible = "gpio-leds";
+		pinctrl-0 = <&led_pins>;
+		pinctrl-names = "default";
+
+		led-mobile-blue {
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_MOBILE;
+			gpios = <&tlmm 18 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-mobile-green {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_MOBILE;
+			gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-mobile-red {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_MOBILE;
+			gpios = <&tlmm 42 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-signal-red {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_INDICATOR;
+			gpios = <&tlmm 51 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-signal1-blue {
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_INDICATOR;
+			function-enumerator = <1>;
+			gpios = <&tlmm 0 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-signal2-blue {
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_INDICATOR;
+			function-enumerator = <2>;
+			gpios = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-signal3-blue {
+			color = <LED_COLOR_ID_BLUE>;
+			function = LED_FUNCTION_INDICATOR;
+			function-enumerator = <3>;
+			gpios = <&tlmm 20 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-sim-green {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_SIM;
+			gpios = <&tlmm 14 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-sim-red {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_SIM;
+			gpios = <&tlmm 11 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-status-green {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_STATUS;
+			gpios = <&tlmm 16 GPIO_ACTIVE_HIGH>;
+		};
+
+		led-wifi-green {
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_WLAN;
+			gpios = <&tlmm 3 GPIO_ACTIVE_HIGH>;
+		};
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0x0 0x40000000 0x0 0x20000000>;
+	};
+
+	vreg_usb_0p925: regulator-usb-0p925 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_core_usb";
+		regulator-min-microvolt = <925000>;
+		regulator-max-microvolt = <925000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_usb_1p8: regulator-usb-1p8 {
+		compatible = "regulator-fixed";
+		regulator-name = "vdda_1p8_usb";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_usb_3p3: regulator-usb-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "usb_hs_vdda_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vreg_usb_5v_dcdc: regulator-usb-5v-dcdc {
+		compatible = "regulator-fixed";
+		regulator-name = "usb_5v_dcdc";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 12 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&usb_5v_dcdc_pins>;
+		pinctrl-names = "default";
+		regulator-boot-on;
+	};
+
+	vreg_usb_5v_vbus: regulator-usb-5v-vbus {
+		compatible = "regulator-fixed";
+		regulator-name = "usb_5v_vbus";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 4 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		vin-supply = <&vreg_usb_5v_dcdc>;
+		pinctrl-0 = <&usb_5v_vbus_pins>;
+		pinctrl-names = "default";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&blsp1_spi1 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <50000000>;
+
+		partitions {
+			compatible = "qcom,smem-part";
+		};
+	};
+};
+
+&blsp1_uart3 {
+	/* 2-wire UART reserved for the onboard EFR32BG21 BLE SoC (GPIO13 enable left inactive). */
+	pinctrl-0 = <&blsp1_uart3_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&blsp1_uart5 {
+	status = "okay";
+};
+
+&mdio {
+	pinctrl-0 = <&mdio_pins>;
+	pinctrl-names = "default";
+	reset-gpios = <&tlmm 37 GPIO_ACTIVE_LOW>;
+
+	status = "okay";
+
+	ethernet-phy-package@8 {
+		compatible = "qcom,qca8075-package";
+		reg = <8>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		qcom,package-mode = "psgmii";
+
+		ethernet-phy@8 {
+			reg = <8>;
+		};
+
+		ethernet-phy@9 {
+			reg = <9>;
+		};
+	};
+};
+
+&pcie0 {
+	/* Route embedded SDX55 IPA completion MSIs through the SoC GICv2m. */
+	msi-map = <0x0 &v2m0 0x0 0x1000>;
+	pinctrl-0 = <&pcie0_wake_pins>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie0_port0 {
+	reset-gpios = <&tlmm 58 GPIO_ACTIVE_LOW>;
+};
+
+&pcie_qmp0 {
+	status = "okay";
+};
+
+&prng {
+	status = "okay";
+};
+
+&qusb_phy_0 {
+	vdd-supply = <&vreg_usb_0p925>;
+	vdda-phy-dpdm-supply = <&vreg_usb_3p3>;
+	vdda-pll-supply = <&vreg_usb_1p8>;
+
+	status = "okay";
+};
+
+&qusb_phy_1 {
+	vdd-supply = <&vreg_usb_0p925>;
+	vdda-phy-dpdm-supply = <&vreg_usb_3p3>;
+	vdda-pll-supply = <&vreg_usb_1p8>;
+
+	status = "okay";
+};
+
+&ssphy_0 {
+	vdda-phy-supply = <&vreg_usb_0p925>;
+	vdda-pll-supply = <&vreg_usb_1p8>;
+
+	status = "okay";
+};
+
+&ssphy_1 {
+	vdda-phy-supply = <&vreg_usb_0p925>;
+	vdda-pll-supply = <&vreg_usb_1p8>;
+
+	status = "okay";
+};
+
+&tlmm {
+	blsp1_uart3_pins: blsp1-uart3-state {
+		pins = "gpio48", "gpio49";
+		function = "blsp2_uart";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	button_pins: button-state {
+		pins = "gpio15", "gpio34", "gpio60";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-pull-up;
+	};
+
+	led_pins: led-state {
+		pins = "gpio0", "gpio3", "gpio11", "gpio14", "gpio16",
+		       "gpio18", "gpio19", "gpio20", "gpio42", "gpio43",
+		       "gpio51";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	mdio_pins: mdio-state {
+		mdc-pins {
+			pins = "gpio68";
+			function = "mdc";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		mdio-pins {
+			pins = "gpio69";
+			function = "mdio";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
+
+		reset-pins {
+			pins = "gpio37";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	pcie0_wake_pins: pcie0-wake-state {
+		pins = "gpio59";
+		function = "pcie0_wake";
+		drive-strength = <8>;
+		bias-pull-up;
+	};
+
+	rj45-led-enable-hog {
+		gpio-hog;
+		gpios = <17 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "rj45-led-enable";
+	};
+
+	usb_5v_dcdc_pins: usb-5v-dcdc-state {
+		pins = "gpio12";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	usb_5v_vbus_pins: usb-5v-vbus-state {
+		pins = "gpio4";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+};
+
+&usb_0 {
+	dr_mode = "host";
+
+	status = "okay";
+};
+
+&usb_1 {
+	dr_mode = "host";
+
+	status = "okay";
+};
-- 
2.56.1

