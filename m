Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715457;
	b=HTMOffKV7mw16wKnBf2qMwpd5Hr2HnP+fazTgvv4M629uHU2rJq2jTo51HF8ftRECn67
	 WeEDOnX0Tjz83QSrfVSZoTgy64jcabOCI7Qin3kMPJtb2gysEYYQoiEPydfA/bNfDH0dt
	 iWOQ1P8iojA2Db4MGjFaVZdb+VIEqp7H3SnlwspWGR2wZNbIUIBTBVj/wVD56E9RfoRj+
	 bFPeVV95+dmm1eMImluToknHUCZoMU8Wqnrbqllqazr94ibckMrkA5i+gQLNjOknpuMfw
	 4tLKkeX0UDQ5Q1XEgmiS+lVFQXMtblIyTUmVUSrPrvYJh/apZi1HvlWIfv1Hcu+IAnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715457;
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
	bh=1XSRa3MbIn1ffQs/i/RPOUDn1PRub4Gio8ufPIoqqLg=;
	b=Cdx13aA10A8tOArjadEuQVLN43wJRhbM2BETzQZzhNnn5zJ3o43vtM0xc44ZK9qR+ZQX
	 3p1XpqonBvmORT04n0iC7cGrNga83FJ3KZGVaLfR00l0qfdXmawLP8fdqhC537bAyNQ26
	 jCKD7myXbtyM4ZouyIs4PdhSdzw35Gq/ROEVxqnjH+B6xgEaqFaGcOyGjLln1Jv4MGJQp
	 g3qhKXvLSaToQ6fm5aXdWlZICHc225MNAFhNg6xHndqZ0eXVUEUYzhHPs6ADxMSz48GuC
	 ChWUoSqQyBfneESJ/J5VNTv48CEBZzxwsUgnJfs3E8mnUf7m3gOQYyR1J/HKK+LdeXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ZYLlypli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.11.78
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazolkn19012078.outbound.protection.outlook.com [52.103.11.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671F5606A31F;
	Thu, 31 Dec 2026 11:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ZYLlypli
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vi/5psDyzenLEnfPfoeVbuN6W1m0KK/0tKAMsprLSsMD9zM7LgJ0pg+kQsxMpNtDm75sUmOR4Aql8xXcU9VoABExvVt5kogmvKm4e+d1sKuDim+B77ZOqSzDva2IHj/yfuLaSbxaYFZjshRrfDiKIV+5uD9HygZc3d8oPWXhQiD8hxRbFKQPHQYT62UCfA41Y0r9MhSGQohnB1/OlyvO4RJCemWy5mUxS2Jx7njnV/a36vw/c4ZsWZTaJ8oylZiyBpj8BctwNM6SqwwmvwW7MpAgr61SVvP3UGnUotkyfKMRiTQReVUzss2m3M/YrFQ7PSxSZct6LhCcW+2TtbRLzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1XSRa3MbIn1ffQs/i/RPOUDn1PRub4Gio8ufPIoqqLg=;
 b=fVx5gcmGzW4i6Hy3Wn5jOFAdfDlQF7iuJy8xr7nWNn5o1D6kNmmB7t2LNj7HFj43h/l1eeIHjl++nlDQWuEMhsIa65btpGomdQ5BDn5t8fB9bMktKfZ08Ij0OuHLUqakLyXoh6RFNI7KhTgBfW/7IoJa2juUaJZ7PDMdiTmNMEr4Bi1CKxWVotiURdYkGA3zgmoGD+jgFqBMXTeNrShtFVeRtt1vTktuamI857xnDyhnuVS8WOOv17ZQKCgKM8YGjH+pu4mBhcMAM3RVJjBtSahnhUV8RoQZgcOJ4IzHIE/VV9crzKmZ+EE0RJ9YgSkZ6k1plhnZGw6Gi2h5R29jVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1XSRa3MbIn1ffQs/i/RPOUDn1PRub4Gio8ufPIoqqLg=;
 b=ZYLlyplixL3k+n7DiRZvfVXw8v5mVEIE6fPuF8AY+fgbIBLpCcW747WLL8ct577I54c5+lc8jrOpJUnzCyLGG+FCWvrEy7+yju0S7h2wK1QadlG/lMP1zVFOWs83PVy7Rb8EssWV8wc1TkkNitfTwoJvTCezmdelR4lfDIr3grlG5mMs6K3HlCZJ3sOrMWJLpAdihlQV77MEyz66HrT3R9i4SvDZrTmiS0cvUYAQLVV47+nVhQ6VvtGhTwcqtCrgI8wBgukbVnSgjOodSkrh3u4hlhdjSGefDQbBMKw1Aqx1HBaRbaA2B5SNWJXyxC+1pAJqmZo1d/3SMBBVWHjCTg==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by EAYPR22MB996914.namprd22.prod.outlook.com (2603:10b6:303:2d3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:10:55 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:10:54 +0000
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
Subject: [RFC PATCH 2/5] dt-bindings: vendor-prefixes: Add OPPO
Date: Thu, 31 Dec 2026 19:10:08 +0800
Message-ID:
 <BL4PR22MB5958FB843353FE2A233F5AC5B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231111011.564824-3-liaic@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: caff7ab7-5bb0-4492-c7cd-08df672ebc8f
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|260925184616899003|15080799012|25010399006|51005399006|23021999003|261223233016899003|5072599009|8060799015|25031999004|19110799012|24021099003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?ZjBSOoc2V5PRkiZwHx1Cu2dj0pdUuhdvDlHbDvNvl1MyOqa39vdXO4mg5XVl?=
 =?us-ascii?Q?+fXDSllEMEjceE7qw17VOPHpIi+/rlkDrPq65j2WFFOWQnox27YbL6qBB3xz?=
 =?us-ascii?Q?JBgnSuInwrMD3Si6Me9TcnW72wIij+9j2VoCiG9WsEW6fRa1h0g/q3nizjsM?=
 =?us-ascii?Q?nD15GDnd3j5bVcnlCQPtDU7JlXdSjNq2PzDhdWDioh/PzSdMVqzmkXD9VAlY?=
 =?us-ascii?Q?AKUr5gDV1/iKZIxiNbIn27+/8+Nu/XoIgmWi7aXQ/Ijvp/k/HzkkhaVX7JUS?=
 =?us-ascii?Q?zqeJfvoaXMQNbyaceURSJydwS7YXJmTrTdPIGPkUs6ZQJ9u6c+RKRfmPA7Lo?=
 =?us-ascii?Q?CWDoFeR7WeMULza+FCQz99yOTt8ls9wBM4/eSrjdNG+yM+yGtNN18XaHYW6C?=
 =?us-ascii?Q?nBjKvoXFokxv3u2ZcXFIOUI8rL1YygjpyYRlZuXic0GT1b6LNRtux4JbNa79?=
 =?us-ascii?Q?kN6//UC3j9arbwOMxF4YSwZLKtYdkaJMmWlOgR0mFYyVPMZsJ9gw55hcturF?=
 =?us-ascii?Q?MO6ki70vuCnYWD04Ms7yvEdYqP57aTKHJ71xCInOlnTBcUv2c6moPU3vjRmX?=
 =?us-ascii?Q?YYXgdywJKHhD5CyBEjUCj2obCcDNrb23mw4Ds9YAiD3m1Tz3uhvFiw2T4MVF?=
 =?us-ascii?Q?QY3wG1gJI316ZU+cAmzeIE/Dfcl/MlKr6/KPLtZ5rgQ6BVK1Q7j1Jon77EIZ?=
 =?us-ascii?Q?DHYeYx4L3maLUaplDzFNU2GQ2Ca3nfDKRlyndjQawkYA7feTBcScPPumfAYZ?=
 =?us-ascii?Q?1fRBHLuDsVSD2GDuksvHwR56xJgeppbpb/SaGuScMBLLaWqv9ep8lvRYExfr?=
 =?us-ascii?Q?/0B5B+JAsrr/yluHY+9xP3q+W8WVNosU6fU1mw30lELgI3AU3p8FXiteKebU?=
 =?us-ascii?Q?xOoyuoKP3qcCpu9o5XeDACpavYudxWZRF9FVZR5+opHkW+pmBv5zljmEZ9lM?=
 =?us-ascii?Q?xY6549NUGtO9AdWtRsW+6A=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?c6FdPBWxBfvGTgRaJWebqUmm2xo2i6/ivJDZSZq5GZ/eNgv8bgLe8RYBJE6n?=
 =?us-ascii?Q?vdxD/MSSb9PilFNVf3PL4OP7OpCyPHqx+zv5KCPA3e6yaBTN5d5ODI1O3Bj7?=
 =?us-ascii?Q?JHuNcJhkTfHH+izjbdpRjHANa6cLQsIROkcMNlyjDum1x5Cg3kUfv19J6Eg5?=
 =?us-ascii?Q?6QHhtsN3Qm1BMO7MihDO9SRG/iKGM5rRmSksyMp0e0j0EK0+GWVpabwEnLDF?=
 =?us-ascii?Q?iOQISkhFP1c50whnZ9r7i3UvZ89D8h+J9T1eXFXL6vzZ/e+W62O+WT4HD/6F?=
 =?us-ascii?Q?8EZCL87F/cXoFBFUY4JsE5ETGrP9XKh189mBQkGGyFia97V3wwa9M+B+PPyQ?=
 =?us-ascii?Q?7V3+R6i8Iwkwhtj5AEzML8VdWi/VS5sgkskknbdgN35BqP0HlXp0YhFindDU?=
 =?us-ascii?Q?Pll1K4YqYVJ3o+5EETHmKCe01uJ6pbV5mLOh83BR6RvroS4yx+hQFd6hngWL?=
 =?us-ascii?Q?GO0w0Kc79rbsY9Zx5I8l/SwwgMmjCFRrjoR2U0XiCheElQuwJydpD8udqORQ?=
 =?us-ascii?Q?zz6FXg6CvivDI9R0IJ9kftywaGq3h4Wb/MMK8B3wub8zgWnPQWHOgQAcQH+2?=
 =?us-ascii?Q?8kgdO05cc1xcVk4KGIRNX/SlAYXAGproPwRPWMtWIGe3DE8fk37p+A9pImhr?=
 =?us-ascii?Q?ribj04FRCDIlGuvFLyRrDuNhCxgl999TaCY2SM0Tzv0SMva2U75Ujt/tfggY?=
 =?us-ascii?Q?K+J/0GWKydkJC+TeAUbZcpmopznluptjX1INXVVI/05kJPxqFM7/609Q4pit?=
 =?us-ascii?Q?NVLFzUiXd+4s0MVOQhgSPqdsxjDpPsX+TP9h6dDPPfFKFDl2bUFEevH/T4YY?=
 =?us-ascii?Q?INXNLGPUZCJO2UZmALEJv5V1UQFBCFBFF0PUlJrc4wAxcU3FlixtK+DB7gdt?=
 =?us-ascii?Q?P3rbux4AFJwZtYzWaaYuhiLKvcTdDn0xuaGIW7jMbM6cu89s9KR34SG3hhFO?=
 =?us-ascii?Q?wAmYkESEw/032nBfHdxpmlMwYPOBipoJXH//GbC5Ai9MrsgGBm7u6+Uq5X8h?=
 =?us-ascii?Q?SfJNFzY1jf+lMmbn/kCjAFazYMBxxIuDJh25KbEhjY1Ao+XXfyOVcs6XcyYt?=
 =?us-ascii?Q?2Gz5FUa+LnRa2hURpWNnjj5grmKvq5be/MCSUc9e0PTUAPdfRo/vo0C87b/J?=
 =?us-ascii?Q?pyvHEL572PGGIqNW71gg+q6n2OeHu+lIX9iZBMeurWCENmA9APhuawtojeqL?=
 =?us-ascii?Q?wAPdmM25c0YS4yLX3xGn08e/aIbkHiobeGOuUB8f5L87PjY9+wh6Qgd6lrWm?=
 =?us-ascii?Q?+jH645B+l45KYCNtjGliZflBYhGYP+Blp5Hp1rwHYtnnlFFVcf01yYe7Q6RP?=
 =?us-ascii?Q?J/7Vv9CYNL59yMTaSKEa2O9X14whCS83bJJVO3uTxJLdurKOrCb/bcW65GHq?=
 =?us-ascii?Q?IX0JEEVoBAMO9RmOgQg0Fx4pEhwg3UgAw7S4/naarqooBncuyOuTqiWc0/0f?=
 =?us-ascii?Q?lsxN5y8QH2w=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caff7ab7-5bb0-4492-c7cd-08df672ebc8f
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:10:54.8449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR22MB996914

Add the vendor prefix for Guangdong OPPO Mobile Telecommunications
Corp., Ltd., used by the OPPO CKB01 (SoftBank Air Terminal 5) CPE.


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f9..f5486157e 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1283,6 +1283,8 @@ patternProperties:
     description: OpenRISC.io
   "^openwrt,.*":
     description: OpenWrt
+  "^oppo,.*":
+    description: Guangdong OPPO Mobile Telecommunications Corp., Ltd.
   "^option,.*":
     description: Option NV
   "^optologic,.*":
-- 
2.56.1

