Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798715465;
	b=Mxb3eavhD7O2LbkH5YItSw9KrBQHHDkMQyVTGYf50N0qf3rILFm30EzuXnYVb5S/+AIa
	 W/e274QVb083vcKjiU9+hTfuH1t+ODNcsAkTGxEKPUozkjaYH8ZfAc8FVhZk3YiZcX/G5
	 AqNC37IFKdt/l6bG0L64z0+sUVmGtkicMIsJNGtUHV0WpVi/ETs1eKtG12TIami687PIJ
	 /BxUXKJTrcamoIkpVeDOJkrryoIH6z/Lw7IJDi9zLVEr16RRn+1y8onDUmYdPKF46pukG
	 UWDcL3he75/q7cluaO95xI6Mgx3erIDqKKir5mHllGnMwG1k6dDKbvLSib7R5BVOS/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715465;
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
	bh=HA9jGTELkWBhZOVguQyYPKyiTWXQc51E2h/lr/G2gJw=;
	b=rGmGGcHLw0t/BS+Z1S2xoNKG15UQ30Uc4qT7gTiOUSCMGtZGHKq4Qk2tRlfyBSnFzlKb
	 Ff1Bjf19/4A8n5sBBcfBm+CQgKtiXtLc4LdDo/Qs0xt/0T6FCNSf9NYL5Os5B8SVuyckg
	 1x1bhJBM/OJy0woV5CKtGIxgrBC9wZTM1MYJTSF1qUFiKJOhERmMfvwFHfYAC+pzBikdM
	 FhU/4WVc/IumM6Tsf9Jpwts6Ynf2zG/dWd/rVrZWPx3uUGDuppI8FoylGuNewrzQdyi+S
	 PDc29XApH+86hAK43YyMJOKLM9horFtx/Jn1EH+tQhvEq4bU+2iBFwP9IpoKOyFkxow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aKFR1TIF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.2.62
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazolkn19012062.outbound.protection.outlook.com [52.103.2.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B53606A6A4;
	Thu, 31 Dec 2026 11:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B53606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=aKFR1TIF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hkvIN2rzytxBvDRYohcKo9L2lSCGqLpAdxvdmj4DrHA3M06RbDf0wJ2QWZJoQ0mY1W2EH4/ROjaHWzsaUce1Zavdob6Cy43sUy+xUcEDt54BHqTf7TWQTenMFqbcso1MdHrSxktSm+z8Surh4UY8lvmb8uFm7BSV8E7okLJr+9xfbF5fS6u5tszC4bXPjH9JJCtWjHqG9Pp9wJ69JvOrIxaCaZv4aCQFVkH7/SCs8ovdXhmgvQ0kuaaKfqtt/S6UEc6rioZAmG3qfJz/YbrIjGA39h9KVf/jsimFa3sMTOaLkEtg19k9tVky5qdnkNck3KDx5CypXxm8YJHU3B1jHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HA9jGTELkWBhZOVguQyYPKyiTWXQc51E2h/lr/G2gJw=;
 b=qXZPw7Opy7rg5hAuzPEjSqPtXqJhxlIqwwJxwYhAeXwRpubnOu4aXFWMvHzzwTLjOUWEgBpJPSrzD3BBn0tpfXz7XM+xb4x3UyELE5Qs6R1ltUHxJ7XvEPyViTzOVNITBAubWRZ9tteEn58Ay802LZ+JPvw+iujYEJ5SmhFgPjOie+eYLzowJRPUDrrgaNhDa8StzzzbRLCvUCeqT4u5NjvotyJueb9otD0UYI5pMy4NTk2ReqcpzHTL27Wq9p1ePmk1a/t3xcOWdXyn34rjZ5PxcXkg0ukIy91Nkcj52RRkYzlhbqX4iLnTI5iAE0O8bPn6NJmPopQCkrLF1j3+Xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HA9jGTELkWBhZOVguQyYPKyiTWXQc51E2h/lr/G2gJw=;
 b=aKFR1TIFbng7ChDTB8cTKNb8y6bVliMhwvaLy1ET19u/wjdggKf4RrunHRGHv3lnfvqVcKbDaKClaavXKmfaL9Rp0xuQZ3gnttkapzfM7wtLMfyf2HopiaxTZokTktMkiHBSeGWSG7nI4dd0DdsTKfN8Sj5nMjTKje89erJN/fCikphOn8nfGqYzy+y8EHA1oFeo17TvvWzvt4i/i6c3zD7P+ytItetsQZbjyz2aqoD4d1DKP31S1nwUYNIztCso34FV4HN9Uky9ILd1Vt7HSTAT26/3nStxn85mfRZfCq6IMvBM8eWYRHFbUcLT0J+mPkGG+Y/6crz1mTcE4ZGCTw==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by EAYPR22MB996914.namprd22.prod.outlook.com (2603:10b6:303:2d3::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:11:02 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:11:02 +0000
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
Subject: [RFC PATCH 3/5] dt-bindings: arm: qcom: Document OPPO CKB01
Date: Thu, 31 Dec 2026 19:10:09 +0800
Message-ID:
 <BL4PR22MB595837ED66183DEF4D360CEAB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0210.apcprd04.prod.outlook.com
 (2603:1096:4:187::7) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231111011.564824-4-liaic@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 28669279-a699-42e3-f8bc-08df672ec185
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|260925184616899003|15080799012|25010399006|51005399006|23021999003|261223233016899003|5072599009|8060799015|25031999004|19110799012|24021099003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?JZ6LVgI13t3IKi+X5xq9JeKIOATlrb5Y3/P4fMXnQZYJd5WS2RPmfnU8NBgG?=
 =?us-ascii?Q?0ouyQxSAvk68k9aoz8VGCc/wBaxNXidfSGwc84gQ0Mg1mXx5zPV/x48eIPm0?=
 =?us-ascii?Q?tM1lcrhFzyDCET9YGAeLg+XvK17VxOPDhnCYF04fmohSPRj5uewzAqLJJQxd?=
 =?us-ascii?Q?COHdnhpchDntQm11nOIOhSWPTRZwL1lK5TeJZmzE/22o9b8IhAOfZhaY1k/Z?=
 =?us-ascii?Q?jkFaqN5amwTzS8Lq16Qc/vHxM4P5gP3pOTEHXv9eCp0bu9rqFq7DbO6wMe5U?=
 =?us-ascii?Q?keAmq7bceyskEZ/itRwlWdBJQoKRArVEpeO3pPcQT/J8hCoaFqk5dGRsj9La?=
 =?us-ascii?Q?QYmzZFIlDR/z3mmbkuZxQp6yOjl9Tma/HGmHPGXHQ8Hg4pTehVMM/41+moV1?=
 =?us-ascii?Q?FSX5qNKLitlqAaKqQ4ecCrlg+MWNhhQ6SefdF5L5pre+bTGuruJW4pDhswAx?=
 =?us-ascii?Q?MQBpeDKcoaElFQbPdbWT8EWAwGdroCNDE56sCyZZI9hv3t/2KeBt9SC+CGtp?=
 =?us-ascii?Q?C4StMwqpjXwfVE88qJLIVjMpezUPj8soAXqwM5A9Vuy4jbDcZBefe8n8yp0u?=
 =?us-ascii?Q?bbsViKqcHNRXeeumNEvE+s78B5OVyom/bdk+67kvF3rWamTJ2h2wwrAYv9zf?=
 =?us-ascii?Q?ccz4gDiMag1l3Bsnn7h7EdHQe5Ip0PwFU2q00SVwcQteFU53Wlr/iqfItEfh?=
 =?us-ascii?Q?MN55/gbNlAaC62WkG5muk1P+QNLUmPNtI+DU3vmx9Lllglp16QeQ6enmNifZ?=
 =?us-ascii?Q?Jfrq/fpq/gM0CtLnkjPvkBoL3By77D3lMzC28V1K5qPrTJXzce0K0TWWC1Hz?=
 =?us-ascii?Q?yaqosmLvrsG5+7ioMk/e3fcHr1i+QYRACWqc5b/6sfXj1Y8zM61ONlyBRIMA?=
 =?us-ascii?Q?oWAVwAPYz/bzldIrdN52T9TzoMk0hnXhCRhVwlTkqVJEPA6rpNXX/34v2bx6?=
 =?us-ascii?Q?Tf0VrcaFRwoVFnP8SuvS0g=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wmd3mmJ4De/Ch8SoZxSFSiv+HHXrug1x7CfvbjeRC0D6IpmDnJqO9Zge0Bjp?=
 =?us-ascii?Q?L/dARn5AexAZfkrolZAA2D67CLDUasbabpyzhqkJLD2c5Cs7J6ybQgeEpNWH?=
 =?us-ascii?Q?qXHjynvyhLk/hY945zEftn2Eq/hRXXkPOwMqpGiRggcYvCWdJchvVwVEdnM6?=
 =?us-ascii?Q?PQKjGqpsOxScxTJKM/MLZvOlHf7eBwxYH2aYtMnj2l6uHJTo5hndNYeVlBPB?=
 =?us-ascii?Q?f7rLGfxFE117PqO6Fd5zqQU04gkkdyWH3gcfINx0IZP2OG8koQQQ8yoedfUz?=
 =?us-ascii?Q?4GYvMgE9xKVYuMBLxT88NQ8z2VjxqbOBA3eJ3Yn3QzcOjvpSQxZI5jczhSur?=
 =?us-ascii?Q?ae1Jg3dlFpClYYoKNQYLbYwfEQHcgmwNDN8QACTNrqWMWyPK+3/rss1D3SyB?=
 =?us-ascii?Q?55k4qde5emNglhVe6+kRo/QnwAemINwgaDIOvKbVf8OjLVJS5oq2pm06mF3D?=
 =?us-ascii?Q?74YEg/YRp+TVNP/odD25w+JL0nYd58hl4lCG5i50h4hH6LbUsDT10el/TWLs?=
 =?us-ascii?Q?LuCEv3y+6utj5sTGU8I8WaK8y79IGb9hbpkEpigRAb8zR06+mcerf2n6V1o1?=
 =?us-ascii?Q?sEVhmkzCHzZQeZNQnXpTmJQ6EhzmtU7kAtriJDMArnvUyxJ5+2AxAHt4h63L?=
 =?us-ascii?Q?Qd6We1z+MnqnH2urcMYpS6dF2tUUqNWF7VZ+OXdc+6ACg/qWjjm7mH0KE4ta?=
 =?us-ascii?Q?BISKUu6GAzld4TkDdtySz3yuEwFj1v+zyQoC3ffUNi5jaR33FEBS9yrdtAe7?=
 =?us-ascii?Q?WLqa80EXLIANoXcvt9cFxyexRZ6rrvQyDrFOvzY04CgIOTbcHrkOsPCc1Upo?=
 =?us-ascii?Q?zos6X0F5VMmlNRKJixAB+0keOud5anscyRJguuMmUZPsePvh5KNuQL48v66d?=
 =?us-ascii?Q?OotQCsUCDvrpa1J8l4JYJgucOT+65lTTWV7yq8X2p0C2HyHbB5gkYKS8xrhO?=
 =?us-ascii?Q?xz/payZGTwMfbQpcn+0L552o2eyd30oQ3dURR3nmAGLmGVcD8wlVgTscwaPQ?=
 =?us-ascii?Q?EKpRmDWFBUSSYzNZbVSyySH4VPz/gyx0M9LamPOIC4rRlQDjEDsdfsw/58m9?=
 =?us-ascii?Q?ZGtFhKsqNiCS6EeHpZDPACOYqWSiEfydh2ooU7LYFUPOnB2sdb+XUTqMj4p6?=
 =?us-ascii?Q?482W+rSc8hlfs23aj3tPX6NzFOvFjxZ7Gv3+PONnm6EVd6LBrO+Z1kddS1yO?=
 =?us-ascii?Q?PO/ITeCbF+XaACKSMLtonECxeSylSR7r0rYuAKu2k2Hsc3aKaSXd6dizehCc?=
 =?us-ascii?Q?DQ8HWp9zZghFCWHXbpI+pIoAOHSxN3IeOWInL01beGQD2fOmb0ZGe2xvDjrg?=
 =?us-ascii?Q?lw7KwFq+X0Yuj3LrWJVGc5gynVPzzkiC0R/ZtbXaV77Cs5RQ+94a0n3NE2Xg?=
 =?us-ascii?Q?8skepWr6ZTTNDFUb2DdKP7XG8st6bOnFtOzhETlxXO2W4k1BLoywTk7GmAAq?=
 =?us-ascii?Q?Ky5T3uTHO+I=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28669279-a699-42e3-f8bc-08df672ec185
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:11:02.6435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR22MB996914

Document the compatible string for the OPPO CKB01 (SoftBank Air
Terminal 5), a Qualcomm IPQ8072A-based 5G CPE using the qcom,ipq8074
SoC compatible.


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..43391cba4 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -161,6 +161,7 @@ properties:
 
       - items:
           - enum:
+              - oppo,ckb01
               - qcom,ipq8074-hk01
               - qcom,ipq8074-hk10-c1
               - qcom,ipq8074-hk10-c2
-- 
2.56.1

