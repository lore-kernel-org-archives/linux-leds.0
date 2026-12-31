Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715440;
	b=MaebU/9UXpMEyRaS/rsZZYvT5aWR0GdHGxgnOsK0EtdOWHkcKwW05AHsuAyGLJyVkbxK
	 QoLyHS2jZpboBekWpz7V6bmi7VTepgK3czzHRlvnyV0vHvWb9ct5PztOHsaE0RT15V9La
	 Sjvq6pf/2Q1tDkXTlGXD6hltLQEnPUXNgPoBfIepFVX6iLUdvk0Aletu4Q7dfJauMtIJe
	 OJrEs1v7wiw/ETfNhnMGsEHft215v4aTn8fFhQDY8saY9xjNM7lGgyhkMP2zxo8syaCBM
	 i7SqsPzagWwm87FH455cL36x3oc8+OmD95c6RMKz+SdDlTmosPr+rycqk/klVyRpfIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715440;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=OqelnWhZUuEK63Iv0/LlIdHiazjRET2HFHP/hhgHswU=;
	b=NNXYN0G+THAMQ7Smd3wa8HHdF9PCD7XmTsy81Gc6CV1Njh7iSWtYduqHPIbPFvatpak8
	 rZSGc1fz+OBzB9P/1Kh49J+B+EdbBPouVzXo+ZGFEENsAVPgGGXtLzKoynHF1MYKaBOT+
	 XU85CV2FZ/ceugRw66wPFtQ/0CjzqIlrHlrT7n3cZP9OqiUFPY9zDdhMTTL0kxLCesGqn
	 z57To66Tq4Ljb5JU7Aqpxg+g+Ji2XeLV4nWwVBEBsxLKDoaC+2HT1NtXSvUt0UZdyXG9P
	 VJ82ZVKaC0dfxfGokxrhdMZmnRFQOtySSdzB57F2GilqMSiCdF9dgLm4e1GpoKcD+JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IlhhjJ6u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.79
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012079.outbound.protection.outlook.com [52.103.11.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2958606A31F;
	Thu, 31 Dec 2026 11:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2958606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=IlhhjJ6u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u0hgaLV6mifzmulqZhBvSyEcvCoMpdhcECzbuHOSU7SzTBe3C8f+Dpd0AYQHAYnB9FPOi9LQaE+sL//35YNeUTRkn5J/Qd8/RJrxn6Z5zmtyfTiFttN6B0ox2w4cwuIqTwluk+2SPFV72UHOP89kCAsSjSzmFfFvvctGdURoRCDxlHf3c+5jTUtg8uIQcbh4Qs2qnpSOw9shE8nfAiaS6HcGlEscNilwsANkYAup0oeq7yNTVQaoCA186Ls5xso0HG1Rk99skpa2htarx1xct+UWuvEeFWoLnuFQMWg6qExD5V4ot7/21ypuWdnVxrkgpVt1WFuYH4q0zxBPDNqWwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OqelnWhZUuEK63Iv0/LlIdHiazjRET2HFHP/hhgHswU=;
 b=p4kGd47GhLDNZxrL8GftdPKh4XlLH9HnK+M17V5MN9mlsefostDvyp84PRH5kSYahKbFml3ulSlZ8GLRGD81sO/xNTtUZEImftDwQW+8u2pS5opfuHtNERNJbpQfS0MtZPZUnLImeCQyG+uQQZQcWooKCELhz6QG3PBWA1l4MEiHF1Ryu4S4MeD8+lIKXlHvwEy4nwwTOhRRCN7oYjt/aflJCxR67reXpHjPc4d7v+fVh1btAhD7BI3JFq0GbVTqroAKKLPXEZyaN0uARgOEVJ8upGAkrMXAQLr2zom4RhtVuvHKY/lP/wA9ekxoHnn+GexRdja0OE9a6UAFVf3/4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OqelnWhZUuEK63Iv0/LlIdHiazjRET2HFHP/hhgHswU=;
 b=IlhhjJ6uqae8FKxiN26FHGvL38N/H5M110EWSIqJMo0W1r6SUzirVZi0iRvUETRPXNBAchLPqnP45fWJQkKgsDcU6CJRh8s0yQa1szGHjeQJ96XM8vaWV4H7bugCc4wMaQLF4F0qTpjQQADPLEcru8gcR6EFi1XlYx+4CowA1eCi2sbNKZRD+CzNgXUGGgbwdyg8bplAuiyOQMuBq0pNKrR4sM8GGuhYRmeBUSqZUB5GhIKMagBxHZeCA9l7cJkK/QiI46AMU3SKP7fFAheiBDdUZvHYz2JUjt9cVQ3pFz11Xj3c/2wAiZ3xJY2H68HorGB/PtrFLRyobutliZNPcQ==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by EAYPR22MB996914.namprd22.prod.outlook.com (2603:10b6:303:2d3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:10:37 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:10:37 +0000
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
Subject: [RFC PATCH 0/5] arm64: dts: qcom: Add OPPO CKB01 (SoftBank Air Terminal 5)
Date: Thu, 31 Dec 2026 19:10:06 +0800
Message-ID:
 <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231111011.564824-1-liaic@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 9315849b-d8af-4029-5e85-08df672eb282
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|24071999003|260925184616899003|15080799012|25010399006|4140399003|39105399006|23021999003|12121999013|20031999006|261223233016899003|5072599009|8060799015|25031999004|19110799012|24021099003|41105399003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?+WTcmUKOYXBUxH2owc7QqaCQy0Yvz07IjhYr8hTgISYJlTNjW8emEIQILKCc?=
 =?us-ascii?Q?NGmPzU+TStEvyfkevE0/PfNYO5e6pHvppnaKQbOrffZHzsiBC4vunKPGqnzw?=
 =?us-ascii?Q?i+FW1mfnGJ4kBRNwSZpseRpxwS8w5t0t58BvQGtT4YJymceNm4LKuzyFQ4uR?=
 =?us-ascii?Q?yC1egm0M56Bsgo330HSM75hfRrPW/ptpZLCKpMzQzGVu7ZgCier5xtbTgEuX?=
 =?us-ascii?Q?6cJe9WY6BsZ3Ey2r6SK9Y9y3ms4m5XglzhH7q6j0VnNoZmettRCczpfKETk4?=
 =?us-ascii?Q?fBGr4LtAESxmIHcjb2+bMWD7H1h50LCIulF8d5ZKDm8wx9moociTBvo9RPrI?=
 =?us-ascii?Q?wuZ/YQcPjRzVUXqUbm3S10bMp7VSaAO35Dskv+bn453+3x0ab++NaWBNQh7R?=
 =?us-ascii?Q?98mV4U7OABymsNEHPaGU6MVm7K31iwBo6XvkOfwqYfq6PopHQo71bn/iBexO?=
 =?us-ascii?Q?dNZu0/qmKOQxEu3T5gG5KFyCzetxoKVOs+0FFzOwOD9+7ANlWn1R0zD9QDiF?=
 =?us-ascii?Q?Jzqcuw3naJdLm3onQ/1070GaIm2NudV0DFj5rI9WzK0gi+o5sTyTvMSyFFzJ?=
 =?us-ascii?Q?goXJMpGo/Ve4pKnQzTzMXs+tA2KPNiHpH2rdYqYgMMf6wTxIQmSGeoJ3zF4E?=
 =?us-ascii?Q?yPum/bH9dOpIZkaL4y4yEJk8/rziy9I/0r+afEnJPj0O3DiYVx2lrrqO5X7h?=
 =?us-ascii?Q?uUKENL6rTzk/29N/GXGFmWYQjrVZeqyr1TArn8hn8ZtfrtvMlWHh25poHdee?=
 =?us-ascii?Q?Rqg33Ib1G95Hu9mW63/4Pb1ZXe6wcHx2bGK4dzzinE01VU7lJT3TQPQFmb3o?=
 =?us-ascii?Q?TZmRGFFOEb7exyHeJTGCkiK3ASc85KqFBaKE1C3iVMDiB4qhscDibWgSx5C3?=
 =?us-ascii?Q?lcAASRO84bZiYBNcdJXrXKsnFQHGMgpmFimWDJNZpjfZ+uRbC9bnI3/GW6J2?=
 =?us-ascii?Q?HoVXe6e6Wtlz3IA6odEDsNjJYnfVxpR7maLBAhsXo19ZCaG6hXT07m+ShyMn?=
 =?us-ascii?Q?BA3yeHCvJTuW5V19JHal7FxoLHy1fmBbYerhtPmHZ0GhE0HYDnPultWo6o6K?=
 =?us-ascii?Q?01GRWD5HHm+b+TrPnyn9GGEHtyHkoyOVEPAIPjz9nm0Hf7fHHQutFG2nRMFk?=
 =?us-ascii?Q?ugjHkVMvhJPA?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?L6ZNDk7k7jbrpFOMM27wvN6pwVFenstZQgFbUvryrSroJZBiBc91JMwefgy1?=
 =?us-ascii?Q?jrua8inuHnYa9BRpSvEbxM2wZRoHglRVjkuKwcbh7sLcdINZphNGRkU651Lc?=
 =?us-ascii?Q?36KYJdEEbuH4hLFvynxtf5av009bSQZV4+IO6WGHFI5d7J58vEtCikplfqyQ?=
 =?us-ascii?Q?8GmYbCCKYDWvr4KVQ0t1WmuOBxHltfe+d9QwadNUnIJDVWphw/L4M0XPJhZc?=
 =?us-ascii?Q?OVSle4jyNEvroDLpMHvGpdwWoFsLqnFWiIRRRjBIZz/GG/dCntW6Hecd1bqc?=
 =?us-ascii?Q?u+FqPAj4rJQ3gt/6nTglsh7Ff1U6KKQkK1N56+7UJouGuaaUcktR4Jo0F6CF?=
 =?us-ascii?Q?NlifPW+ZPKQSexeTqNNncncMVWsW0+aajJirNO/axyeLBgKJDZzZ8jgAqXan?=
 =?us-ascii?Q?+5IFdiC2uAX7ckVHvk6G8HKZp9X/0jrtpIaghMhKkoErWvE+Oa9FAC7XU18W?=
 =?us-ascii?Q?wl3RaneIXSFTV3sVTuqJ4mBnxEvoV0Rqve8mJlgIyZ6khVw4TmvF/gVjOX8e?=
 =?us-ascii?Q?jfBpfC2wT/tP394CQMXRPSg13y+v7S2PW4sVtjnNqfhLYOyV0NQgOsGBe1Br?=
 =?us-ascii?Q?b6wETDEgQIPf4kRBB6CzaJii0aE2v3eGbNib3SyH5Y/5GrfeM7fg+3YFqhnJ?=
 =?us-ascii?Q?4ohAb+rNGHVAMmSQW4Ppc3g7tzEK96CNsGJtpNxa/5Byg4860sky7lAicxnT?=
 =?us-ascii?Q?Og2Bfx7xY7ZkdoT8dR/8S5kx1UoDFBGBloL4R7XyQBXMVf/idze6OFJQsoJv?=
 =?us-ascii?Q?Cdn9bqNCSlUlucI7JYK85xIuCoyn9GhoAJPZlku6PhZPgiq2POYthZlI1cC4?=
 =?us-ascii?Q?1ruamSLQ6TfRLvjTE6XihKCAU7atZNLwS8MXegYmu0IUTICEH7jyhEM+cOSj?=
 =?us-ascii?Q?9akDZXXyeBPBuOBemsx15HT8uyoTxDk5kA0e5Tjkg4ayvSd1g96llXpLRc6b?=
 =?us-ascii?Q?hNV3owEVHNkvxxmXlAugluwTb7gXYtf5ARdrPNRLynX5FeqcM6n+OVJxHlkc?=
 =?us-ascii?Q?5QX4A+1KuekdIW2LJj633SSNFX6BGR/9ltixF8rUrMB1mc+8XJX3F8jV7zf8?=
 =?us-ascii?Q?6cTqWhzirBBlJ7aiZpE+9ogS9Pg8lVKjOHTrOf3An7YFptZ9O9nC9A/8OP/w?=
 =?us-ascii?Q?owhAQ2pu27qsVDUg2ZJPh/eTke7Iinm5BSGPSzROXcZ+O6O0UHdID4tjjZUU?=
 =?us-ascii?Q?tawEANfpien1tGAejU+OzIicGe9NYxAtAj/fz81lVHLm1lqSwcaSM5MRhO1A?=
 =?us-ascii?Q?5ueCYfT0Uu5OmtVSEMOU7ENlYDcA6RUNrMecG4Z+NMIIYDkXL0k/Qk54lpjb?=
 =?us-ascii?Q?1w88kXRhEJIS4qv5LNiXL1SwzJDPK69C0so2T16i9JrMPffBS+M0z7s26x94?=
 =?us-ascii?Q?IKjOLPwTTKEN6KvloFWlycCrh7zGOkjoKpZ7jricgfdXesWXnVIdSzRlSYd1?=
 =?us-ascii?Q?y0Lm3l7mP0Q=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9315849b-d8af-4029-5e85-08df672eb282
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:10:37.3520
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR22MB996914

This RFC series adds devicetree bindings and initial ARM64 board support
for the OPPO CKB01 (marketed as SoftBank Air Terminal 5), a Qualcomm
IPQ8072A-based 5G CPE with 512 MiB RAM, a PMP8074 SPMI PMIC, 4 MiB SPI
NOR (SMEM partitions), two QCA8075 gigabit PHYs, dual USB 3.0
controllers (with series-chained GPIO12 5V DC-DC and GPIO4 VBUS switch
on the rear USB port), 2-wire blsp1_uart3 (GPIO48/49) reserved for the
onboard EFR32BG21 BLE SoC (GPIO13 enable left inactive), eleven
front-panel GPIO LEDs, three GPIO keys, and an embedded Qualcomm SDX55
modem attached to PCIe0.

Summary of patches:
  1. dt-bindings: leds: common: Add LED_FUNCTION_SIM ("sim") for the
     dedicated SIM status LEDs, which are separate from the mobile
     network LED (LED_FUNCTION_MOBILE).
  2. dt-bindings: vendor-prefixes: Register the "oppo" vendor prefix.
  3. dt-bindings: arm: qcom: Document "oppo,ckb01" with "qcom,ipq8074".
  4. arm64: dts: qcom: ipq8074: Label the existing GICv2m frame as v2m0,
     matching ipq5018.dtsi and ipq5332.dtsi.
  5. arm64: dts: qcom: Add ipq8074-oppo-ckb01.dts routing PCIe0 MSIs to
     v2m0 via msi-map without modifying HK01/HK10.

Validation so far:
- `make dt_binding_check` passes with zero warnings for
  `leds/common.yaml`, `vendor-prefixes.yaml`, and `arm/qcom.yaml`.
- `make W=1 CHECK_DTBS=y qcom/ipq8074-oppo-ckb01.dtb` and
  `qcom/ipq8074-hk01.dtb` pass cleanly.
- Downstream OpenWrt 6.18.68 testing on an OPPO CKB01 verified GICv2m
  MSI delivery for the embedded SDX55 (using `msi-parent` in the OpenWrt
  DTS; live `lspci -vvv` confirms MSI `Count=8/32`, `Address=0x0b00a040`,
  `Data=0x01c8` in GICv2m `SPI[448:479]`, with IRQ 19 for root port PME/
  AER and IRQ 61..67 active across `bhi` + 6 MHI event rings), two
  gigabit Ethernet ports behind GPIO37 reset, USB (including live A/B
  hardware verification that rear USB 5V VBUS requires both GPIO12 5V
  DC-DC enable and GPIO4 VBUS switch active in series), LEDs, live
  PMP8074 SPMI PMIC readout (VADC die/XO temperatures, VPH_PWR, and
  s1..s5/l1..l13 regulators), and TLMM pin states (buttons GPIO15/34/60
  active-low with pull-up, 11 LED GPIOs 2 mA output, GPIO37 PHY reset
  pull-up, and GPIO59 `pcie0_wake` idle-high pull-up).
- Why `msi-map` is board-local in `ipq8074-oppo-ckb01.dts` rather than
  in `ipq8074.dtsi`: we do not have HK01/HK10 hardware to validate
  changing their PCIe0 MSI routing away from the internal DWC MSI
  controller, so keeping `msi-map` in the CKB01 DTS avoids risking
  regressions on existing IPQ8074 boards.

Open RFC items before dropping the RFC tag:
- Native upstream kernel boot testing with this DTB and `msi-map`
  (serial console, USB, PCIe enumeration, GICv2m IRQ allocation under
  traffic, and mainline MDIO PHY probe) is still pending.
- USB PHY supplies are currently modeled as fixed always-on/boot-on
  regulators because the vendor FDT omits explicit PHY supplies and the
  exact PCB schematic mapping from PMP8074 rails to USB PHY pins has not
  been traced yet.

AI assistance disclosure:
AI coding assistants (Antigravity / OpenAI Codex) helped port and
schema-align the bindings and DTS from the author's OpenWrt board
definition and ran automated dt-schema checks. The human submitter
reviewed all patches, hardware mappings, and licensing.

Base commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da (qcom/linux.git for-next)

Bai Yunquan (5):
  dt-bindings: leds: common: Add LED_FUNCTION_SIM
  dt-bindings: vendor-prefixes: Add OPPO
  dt-bindings: arm: qcom: Document OPPO CKB01
  arm64: dts: qcom: ipq8074: Label the GICv2m frame
  arm64: dts: qcom: Add OPPO CKB01 board support

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/Makefile                  |   1 +
 arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts    | 378 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/ipq8074.dtsi              |   2 +-
 include/dt-bindings/leds/common.h                  |   1 +
 6 files changed, 384 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/qcom/ipq8074-oppo-ckb01.dts

-- 
2.56.1
