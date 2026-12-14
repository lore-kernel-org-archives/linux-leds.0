Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.127
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797212316;
	b=R7gZQKdO93dLfBWgX4/Rm26OotYGR0c6JcVOYLpYo1eefvXalSEAk0yd2DHXrOPr90Sh
	 +MpxObz5I0oQV9BNS3LINEhQvftwAg3vaPPKCJqvNp0ermpjVcEi8Wqd3xURWkYhpCY4s
	 pI9uIpAyTv5IOcxX3pQ+FbbJyWA3x3lwKiqjsTVgqwOTS6NAYEPaJ/c0uhyY7i9fXLexa
	 Z3+8M06AnJd8vSPwBcv5bCXeJc7yK5zWCFrDqTmiPXR0IxbDFH7dYkRgURkoAZsk67wIO
	 ScrIvjyDXpmYe2v2pbBfyYg2pYZ+grSIIQHhtxGKKM++md9zhZsRiU5GFbh2F6CjJOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212316;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=88qQAP81fPlNy/bHaivqHgteRF3BOsC6KLBrTa4bdAg=;
	b=PDBkFNmVTftUc4/XdpNPQZ77tRoBx0BBGpA51zpxHqdJdOQsWWm5kluccBH+UJqgr53/
	 cfKHs0ijCKydHRHlhGqzgLFdydwGC5KEe9pHw0k2tbMr4Mj0B7YCKtt8JfdVCKE/bP9Az
	 ncxJwMiEZ3I8IHpBZCOeiPtE6f6Ce4PLvz0ebg2C0xmZF5iMEEBmL36nr7005stT7Z5vy
	 7JBXIyshLgXYmGZRMS+4clz5L9v2gWhvrAxgLbw7JBTXz1tm1nJnBVB3tlj6zvA1/wgwj
	 NKMzNdN2kXBNMwa2VE68GGERjz4O/7zOeY9rPv9OfbNwdayVvEpemqldhmpsJw7qRPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.127
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2127.outbound.protection.partner.outlook.cn [139.219.146.127])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88AB606A327;
	Mon, 14 Dec 2026 01:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D88AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=A7ljsnU01Yc+nJTAs5nqj3Iefa2S0R7WfTsgUrRxyGP17xWyYCOZn98jZrCgHIg5zSj9WvEFc3nibyha7BdY1lbc+oKh22+NwzJhSMYP9tXMDL7FOm0MMVyHe+IAA6Bz4PK5Q47uXubz/+N8cEaj1SgvgL0xK62c9J465wHZEnEM6ZyVK5Iy4k52QTp49R1OYMerXHxG/sAZHP37nSMcghcHrhFNOEEvn3SLRnjsCRhwXmY2taGOdGiMn4Yzymzr6goLciG7yANDKvLjg7iQdw3PNIvLrKvnD8C6S6AZcrVPfn9Y5o9dnc+CU0STko3XX4wcxfinrkyF9UO7wt8qZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=88qQAP81fPlNy/bHaivqHgteRF3BOsC6KLBrTa4bdAg=;
 b=aQuj29R/2Z+SqeSmcNzI1oRVPtSX3VkFgUQiW8OXJh6mswXtaahBJGKm7nCNLlDpYs8HkYNO6Zow/2VuhIs92P/cqQwfgycj+gotPYAHqXIlnT4whF09a5EV8yRcaYCuiW3JgnY6I845DGCkS0SrqrOxYvzEoC7mNy9PDtvJSqzm0q5O7FkYSp4JDVWAjDRoLqI3MiSxGbTPw0biEPdnX9j5i+2KT7yUbmhASjrSKheact0jLfAxAYcFrIq7QBwsKFrRqbQcqAiLqaBh1nnZCkB3+U+ysfAyjDtavVU2WQFYgmoRw0HvULl0bZSNl/A3M6eZUFQUnEa4iJ714lY6jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0884.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Mon, 14 Dec
 2026 01:38:21 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0688.013; Mon, 14 Dec 2026 01:38:21 +0000
From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
To: Markus Elfring <Markus.Elfring@web.de>, "linux-leds@vger.kernel.org"
	<linux-leds@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, Conor Dooley <conor+dt@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Philipp Zabel
	<p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjIgMi8yXSBsZWRzOiBBZGQgU3RhckZpdmUgSkhC?=
 =?utf-8?Q?100_heartbeat_LED_driver?=
Thread-Topic: [PATCH v2 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Thread-Index: AQHdiIVbmwSu6IBxz0+l8jMkkUOiuLdWdKuAgAVRHWA=
Date: Mon, 14 Dec 2026 01:38:21 +0000
Message-ID:
 <BJSPR01MB07564CDF3845D1108E3E6F5982502@BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn>
References: <20261210090335.2656-3-lianfeng.ouyang@starfivetech.com>
 <29b38e97-87bb-42f9-963a-eb4c75ff5c0f@web.de>
In-Reply-To: <29b38e97-87bb-42f9-963a-eb4c75ff5c0f@web.de>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0756:EE_|BJSPR01MB0884:EE_
x-ms-office365-filtering-correlation-id: 9600794f-e790-478b-ca9b-08df5982efcb
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|4143699003|261009223027099003|921020|38070700021|18002099003|22082099003|261026121527099003|56012099006|10067099003;
x-microsoft-antispam-message-info:
 ClPwNcEdCLksLatwDWuJBW0gZvl+eAW7Fm1B9FyrAMLjuLdiuGDA4FACIZdB8ldELTW3Q0PC+0qxYITTtO3dFJQN3y0jrO3tr3zbi4eO9aNMpf+KTmYLrfWqAlvqlaig1pHvY0JlDGKLIKCpDKTOO/FFWqar/rdUc/J5+gk4lbwrV1ONaSEzE0M/v2WdzT8S1BsBedexK0NX5yCJQ9EGc1tXz7ZxNN0fWMD03JZH7cxsTge46hB/YgSqc/t/8Q3Kj27XZMCETFYq5iYCtERTYcpQskVPCZVtKj/queB6crxnzuGQ0tzRjk45/k2HVYp6nfF1yKN1Ia2nzIjV8NKyiNdNmf7Pvt7tbtZGmbnWo+x0g/HKzWYMO+ifcJ0pEsBwouLlelnbd7pSo6jMgSrAf5TSPK1eN8wghAqHG3G67K2ByrBK1Oqpw+tJkt7LN3GxHB6cbhCNYKDI5BDB3X8oStA6hoWgpg+IwXH0en0BUYS3N5RFzSo/8n7yYTL5jjj6Ekh3yp5meyKK5wLdxsJpLvNNhx/DHQKNrwv/Wp7eCvGZtRzwgcOUpev+2nwJDDv8H601adDp/teAhsVijZL8eQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(4143699003)(261009223027099003)(921020)(38070700021)(18002099003)(22082099003)(261026121527099003)(56012099006)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UHdCZldUSDJjY3NIQ0RYRkZLUm5XdUY1TDNJcll2d0pXM0drUWVVaVhNakwv?=
 =?utf-8?B?d1ZkVkhqenNaWldCdmkwR0hJZE94eUJTcVJOY0hiajdlZmhXYXJXMEw1aVBh?=
 =?utf-8?B?eVJLWnd1VC9XLzJaYTgyQkVZQzNMR08ralR0ZDhnb2VaQXRxN3RUaThKSjgv?=
 =?utf-8?B?VjNrOXVOYk9SSUZLVW5QQ0dQK1JzbzJrTzVqc0F5RVBVbnFMSlAvT2Y3UzF4?=
 =?utf-8?B?Y1VGY3ZPdDN5SHQya1A1c1dFMTNLQlhoKzZpT1dwNktZREhIV2Y4cHlqRVZB?=
 =?utf-8?B?M0o4STR1MmFpdUxVNHlZdFJQUnhyVFd0RmRPNzdOL2N1eDJsejVpQTczZTJq?=
 =?utf-8?B?cmVsczl6Wm42M1ZaZnJXQUtJaHllSGx4Z0pya1I3OGduRGVDRXYwamlwTWVm?=
 =?utf-8?B?R094L2x0MC8raG5CblBqMnVITlMxbUpUL2IzekwwQytZajBGdlFLeWF2b090?=
 =?utf-8?B?VzNUcjhTWHI5OExhS3hwN0o2RDQ4a3ZGanRTRkIrN3VRTDFraG0ybGE5Rklv?=
 =?utf-8?B?QnRFWE1GTXEwZkt2ait5eXRjNUQ5VmdCdjQ3SUszQTRNUHhBV3ZKY0t4VFk5?=
 =?utf-8?B?Sm1hYlkxazdFcS9lUDJUKzN3WEJMWmJGMStIUnNPd3ZVVDZXeUlITjlXSzEw?=
 =?utf-8?B?SXdvY0JxZjRERUxxeEd0NmJydUZSSk5GVjRQOGVxQkFFbUJySDJXZUJUUk5m?=
 =?utf-8?B?ZEtMdHh4QjVEelFlT0RQeG1hWm9iaGU0NVZBLzF4OXIrdXVvS3VSRXBTYWND?=
 =?utf-8?B?T2R5SXYwWkZGcmh1NG9PVE13NVErSy9YVmRlUTZoNU9wTWdUNFpNY0N1KzV6?=
 =?utf-8?B?VEo0YnR5aXZUWUtsN1I1VGR2QllaZDFVbm5jc1drT3VjTzB1Vys1YVB5RnNh?=
 =?utf-8?B?cWV4UVJXS1VQNGE2SlBVZXRWWEN4eU9iaTdkejZPZm1Dek9vMVJmbFdjbUtz?=
 =?utf-8?B?NWduNTlOeDlUbWdmNXRGV21sa3pCKzl3ZUdZdUpCYkowS2lpY2J4QWtpT1Bu?=
 =?utf-8?B?ZWFMbWUvbXV2TnYrRE9OU2lnei9LeHgvNlFJKzAzMVhQMzFHL0ZVTzBYVm1V?=
 =?utf-8?B?eVV3Z0NWbkxaa09PZUFYcHpxRkpSQXpBYjdic0ZIMGhHN3d5eG5reDQwNnBU?=
 =?utf-8?B?UGNxd2paM05HKzJJMzA2VzlHcGJTY2E1NWxzVWZ5RXIwVkprb1kySUxQV1h6?=
 =?utf-8?B?enhReXVrTEIzR2JIbGg3UXYwODBaNGRFd1Y1ekxFSkFYSjl6Zy9XUjFLK29N?=
 =?utf-8?B?dG12dHR4YUVPcGRhT0tLNXM1amtnZkV2K2x0dGUwa0JDS2lKWThTeGR1TkI2?=
 =?utf-8?B?RFRieitvWmsxNjNyeWhwOVM4RFhLZzlWL1VXcG83NXFId084bzd4MjdBaGxN?=
 =?utf-8?B?dnRUV2p1T1pMTEl6a2EzWWsxNXVjZ2pDczRjTk94RzZaOEQrcWZ4c1pQbjJz?=
 =?utf-8?B?TUxLR3BUQlk5ZGc2VW1iQ3VEWDkwUExDb242OVpkRnVmUHZjbVViZ1pSZlNk?=
 =?utf-8?B?dkhmenJqSUJjUGpSRGlvZllCNU5acm5KQjg0Q3JvcW9weTVPQ2E5VlBwdG9t?=
 =?utf-8?B?ckdnOWRpdldrcmNDVjZFYVlmVk13a3ZKRVR4dkx5RUgyZ1VjYk1YOFQvMGxI?=
 =?utf-8?B?VFRnYm1ja3FBVWdKMVE2Z0VHb083N1RRUWpZdUY1bExSWFNYb1kzZGZ3Q3lG?=
 =?utf-8?B?dWJ2WWlDbmpUWDVWU1dVQ0FLb3FwL0lKdWpjalIxdysvaUZlckQwcU5mTitk?=
 =?utf-8?B?Uy81NHRXTE1ZSW5UYzBITEduRmVwZldwL1RhU3dLWm5kZFliQlVtTkdJZktP?=
 =?utf-8?B?Vm9rR0hyUXdXTk9NNEk3cVk5Tm5GdUYvelVQRkEyekhQYjZoaVRJdUFUTk5N?=
 =?utf-8?B?YkVYVHMyeERMZ2tZN0hVVFkyWXFCU0c5dC9waVVlMHN2TXhUL2dFV2tkMDJa?=
 =?utf-8?B?Wis5dldhcDk3MlQrbkxMS3pHRzlwN2xqRkpGaXZGMG1wKzJQaFJka0g5SjBa?=
 =?utf-8?B?QjBZSUJJcHBwcTF5NEl6aXZGUy95cGljL2lJT1Y5clUwM2RKVGhWVnpKbjJm?=
 =?utf-8?B?a21wN0g4TXF5VXF3YWRycHMxUW11czRuWnVCaGtBcGpXQWZsdlE3amFITUU3?=
 =?utf-8?B?b3lLZTN0M21BbDNQakJCRzR0bG5WLzVaeGYrQ1BlVDZBVG9IQ1Y5U2JocFE2?=
 =?utf-8?B?QWFJa0Vta0hPUEpVTE0zeHNrcFJmYStLcGt0cUtURVBrRmNPYWpvQUE4bGd0?=
 =?utf-8?B?NXlRSmF0dXdnVm1JeFVmUVllTHVKc01MQjZENy9XNlpnRHMvaUp0QkZHTXp4?=
 =?utf-8?B?R0lIczdkaGowUGM3WG5jK084bStKTnIrRVdtajhpT20zYkNOeW84cEFuRnVY?=
 =?utf-8?Q?xzz3634dcwcSpE58=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 9600794f-e790-478b-ca9b-08df5982efcb
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 01:38:21.3002
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tLVFukSM08Kh+QpO8H9zz740DHnfkCVYk8kY6q85CEfHDw1+5TgyUlUqzRxOHfjskW2o5wAViy8qnZtGJhk/rdpqJvXWvwaUdJTTQGfJlwwy+1wIaH2kdInV2Mypk+4R
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0884

DQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bkuro6IE1hcmt1cyBFbGZyaW5n
IDxNYXJrdXMuRWxmcmluZ0B3ZWIuZGU+DQo+IOWPkemAgeaXtumXtDogMjAyNuW5tDEy5pyIMTHm
l6UgMDoyNA0KPiDmlLbku7bkuro6IExpYW5mZW5nIE91eWFuZyA8bGlhbmZlbmcub3V5YW5nQHN0
YXJmaXZldGVjaC5jb20+Ow0KPiBsaW51eC1sZWRzQHZnZXIua2VybmVsLm9yZzsgZGV2aWNldHJl
ZUB2Z2VyLmtlcm5lbC5vcmc7IENvbm9yIERvb2xleQ0KPiA8Y29ub3IrZHRAa2VybmVsLm9yZz47
IEdyaWZmaW4gS3JvYWgtSGFydG1hbiA8Z3JpZmZpbkBrcm9haC5jb20+OyBLcnp5c3p0b2YNCj4g
S296bG93c2tpIDxrcnprK2R0QGtlcm5lbC5vcmc+OyBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3Jn
PjsgUGF2ZWwgTWFjaGVrDQo+IDxwYXZlbEBrZXJuZWwub3JnPjsgUGhpbGlwcCBaYWJlbCA8cC56
YWJlbEBwZW5ndXRyb25peC5kZT47IFJvYiBIZXJyaW5nDQo+IDxyb2JoQGtlcm5lbC5vcmc+DQo+
IOaKhOmAgTogTEtNTCA8bGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZz4NCj4g5Li76aKYOiBS
ZTogW1BBVENIIHYyIDIvMl0gbGVkczogQWRkIFN0YXJGaXZlIEpIQjEwMCBoZWFydGJlYXQgTEVE
IGRyaXZlcg0KPiANCj4g4oCmDQo+ID4gKysrIGIvZHJpdmVycy9sZWRzL2xlZHMtc3RhcmZpdmUt
amhiMTAwLmMNCj4gPiBAQCAtMCwwICsxLDI5NyBAQA0KPiDigKYNCj4gPiArc3RhdGljIHZvaWQg
amhiMTAwX2xlZF9jb250cm9sKHN0cnVjdCBqaGIxMDBfbGVkICpsZWQsDQo+ID4gKwkJCSAgICAg
ICBjb25zdCBzdHJ1Y3QgamhiMTAwX2xlZF9jbnQgKmNudCwgYm9vbCBlbmFibGUpDQo+ID4gK3sN
Cj4g4oCmDQo+ID4gKwlzcGluX2xvY2tfaXJxc2F2ZSgmbGVkLT5sb2NrLCBmbGFncyk7DQo+ID4g
Kw0KPiA+ICsJaWYgKGNudCkNCj4gPiArCQlsZWQtPmNudCA9ICpjbnQ7DQo+IOKApg0KPiA+ICsJ
d3JpdGVsKGN0cmwsIGxlZC0+YmFzZSArIEhFQVJUQkVBVF9TWVNDRkcwKTsNCj4gPiArDQo+ID4g
KwlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZsZWQtPmxvY2ssIGZsYWdzKTsNCj4gPiArfQ0KPiDi
gKYNCj4gDQo+IFVuZGVyIHdoaWNoIGNpcmN1bXN0YW5jZXMgd291bGQgeW91IGJlY29tZSBpbnRl
cmVzdGVkIHRvIGFwcGx5IGEgc3RhdGVtZW50DQo+IGxpa2Ug4oCcZ3VhcmQoc3BpbmxvY2tfaXJx
c2F2ZSkoJmxlZC0+bG9jayk74oCdPw0KPiBodHRwczovL2VsaXhpci5ib290bGluLmNvbS9saW51
eC92Ny40LXJjMi9zb3VyY2UvaW5jbHVkZS9saW51eC9zcGlubG9jay5oI0w2NDItTDYNCj4gNDUN
Cj4gDQo+IFJlZ2FyZHMsDQo+IE1hcmt1cw0KDQpIaSBNYXJrdXMsDQpUaGFua3MgZm9yIHRoZSBy
ZXZpZXcsDQoNCkknbGwgc3dpdGNoIHRvIGd1YXJkIGluIHYzDQoNCkJlc3QgUmVnYXJkcywNCkxp
YW5mZW5nIE91eWFuZw0K
