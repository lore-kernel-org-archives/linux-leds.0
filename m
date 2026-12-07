Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608097;
	b=EVVYFwP3DFYdGe+inUlbqjCCxvhrcwUnoQyZCyvUJBR8xkFCt9pnu6Sm00l6YTXHHnLV
	 Nx/SCMBqamvAXI5JNnru6uerFU9v+l+X8LAeGJr69FU1IkU0J8XcL6Bm20z8dBPwBCRGa
	 EHFUjEcetMJq/1SER3YBVMAsKOZjwyf1F4uOh4/dlKTVwK3QVGqYnCa10H0El8fM7mfWb
	 XUA8zMibn3vwrHMn3vi0MgpJNgUZTmRAV5aX778NhuzlRIltEBMDZ1cnhHsjki9hZ9k8i
	 2AFmi7UszSJNzdI+M0tuEWhWfLVlxnRIAbciU9tnB17pA05tE5PQmgXwKd9+Q8gR6aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608097;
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
	bh=wGMWLW3Ppp8QHB/IVqIBP6lSPKRyISyVnYcW3qel0vo=;
	b=maDH+GYkM11TJmFRVCQ6NpbRjtbXY7JTrwRxFi33Hk94WnoxvmRD/Bl5W1Ko8WmgtpiM
	 2vHk7qF8VHpR7NCuA51sa0eTkU3U8RJRWGTZXTdOmX6+jR5Y/4EiFssmc6zjkUo7wiRTr
	 RYb8x26FdiRRmIk91kxYSWFpfnHJRv1imR1I1qihV3COTL9EPTgN9O7r8POOowPaPqTCQ
	 vVQ+kA7Z6zOh1C4qIvGJAzMZDRGXhzikLPejdv7zhJYQuKueBN+NUot8NTFhsV+NGBs5m
	 OypEpfBekJfRNU1Wr24DVgkzKpdfYT0O6mEw24ooFbE1nXC6pNit3J0fUvRGPjdtZFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.136
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2136.outbound.protection.partner.outlook.cn [139.219.17.136])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2358606A31F;
	Mon,  7 Dec 2026 01:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2358606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=I0aX3EhjeL/Ewjhjl9hjf1Rj27kS0YdMDdL24DNvgChHwqc9Z+T3et4Yon+ad974DM6tLwAC+D/Vx3a9WtWX/hq+P7xhqSiVPfvo5jhA9SxWrn0Fz0lIlBtEm80UDFVsIU7VOMM5X7NbhRYLg/WNKAiVUk+3ch/ZZfucRH3wOGdFE9sPj1rB+w/fMNNsGyU/W4nuAkk1iVKkUAhDRVkVSHGQsLkLfClHChznwLV6yzNr5neLatIDvxKc3doNtJghWjKJw1VOKMyKqJIrvYRek319c7VqSd6Baw/MJynabyQEFxK9bojpB0fcrSB2ZmGzVcrdN6Zjgg3N/6WvXh6P0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wGMWLW3Ppp8QHB/IVqIBP6lSPKRyISyVnYcW3qel0vo=;
 b=luwHVXAY/iJDGltM26ASBU41MN1c6lpYUCn3wJ29eLPpaE8+m8ojyYhF0KYikqHKcePLcZP/ZOiitzQweKbvnZ5AKfBkSBEsykpqieNDF4wjiFuXZ6/WwkIyk95bMlcDviJqqalDKItycB6HYXCCoZrmPf9MTpAbIjtq27rfa2UlGLBzvsLuVAQaAtNy2ujwPiykM0ODob9CrJs5IpeKlBmF0LtHs/Z1BCtTw33XS/2njpjlUHViYEkrAkTJ9Fx5PEoI5udlBaz+N4sMJUxO7kx1ka62bY510dd2pI68YQQThTeydECEV+hSLJJ98kJIcXQ9Nkb6Qvj2W51TOXdzrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJXPR01MB0757.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::20) by BJXPR01MB0567.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Mon, 7 Dec
 2026 01:48:04 +0000
Received: from BJXPR01MB0757.CHNPR01.prod.partner.outlook.cn
 ([fe80::d9c5:bb8c:ac1:e19d]) by BJXPR01MB0757.CHNPR01.prod.partner.outlook.cn
 ([fe80::d9c5:bb8c:ac1:e19d%5]) with mapi id 15.21.0639.018; Mon, 7 Dec 2026
 01:48:04 +0000
From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
To: =?utf-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
CC: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Philipp
 Zabel <p.zabel@pengutronix.de>, "linux-leds@vger.kernel.org"
	<linux-leds@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggMi8yXSBsZWRzOiBBZGQgU3RhckZpdmUgSkhCMTAw?=
 =?utf-8?Q?_heartbeat_LED_driver?=
Thread-Topic: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Thread-Index: AQHdg5Qs4CmshWlCqkS3w3UTtjhvN7dMi8oAgARGknA=
Date: Mon, 7 Dec 2026 01:48:04 +0000
Message-ID:
 <BJXPR01MB0757A351F8F4F92DD593854E82572@BJXPR01MB0757.CHNPR01.prod.partner.outlook.cn>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
 <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>
 <axJ5gq7-PglzWdlc@monoceros>
In-Reply-To: <axJ5gq7-PglzWdlc@monoceros>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0757:EE_|BJXPR01MB0567:EE_
x-ms-office365-filtering-correlation-id: 69267cb1-088b-4966-4b8a-08df5404228e
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261021123027099003|261026121527099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 up44c2V/q2KdLJjey+k6C5TX3oaowroxQy44x4oi1j3z0vJ2B9X+scWKw7SHvJh7U7jIncANHQ9eb8u5WsRBdRmOhMLpMBKihXXni3dLcE180a2OPhObuDVrrnnyXwDwUt9LBeWwv/qycvS6Kb7lJy6gwh82rnY1rPvQe+rz9il66+s2zftQ3hTK+kyT58E7nR+Y/L2UPW/iBgRDcP3A8lomD1r64pioTa8dHQypMW1kYF7RXyZITufIrHpRjokCUoRcMYjELQndQGQXM6Ijodf2/nWZ0wNiOoI+3nkhi0zLyziVzFeMDWLQTneWNMgTECMA/fCuJ2PfXdFfVhRiLpCjy4iYkxyv5TGuJrGw2NI89st5+AJhMeJ0hBnx0FlFbIKa71OsNXjeulUOODKzXp5Fr+U5AcDETO8hmmzEXLI/swWJcG7cb6Zy1P/I6a1doHgX4XxFDPb778YV5f8p8lalwJnpXDFV6QKpey2HJlha4Cjg7hpRH3Wgc3dotbOBUcriCi7GiqwJKvePwvgxL7asU8ZrH7SxGUIekGBop7t7Iu292rMri503TWd0PtDo
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0757.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cUtCKzJScjRESkIzem40SEVacFpheHBCQWtLMHdCTzRnQTZCd3JhUmpuMEkr?=
 =?utf-8?B?L1NLekZ0VXRBZzFiZFdML0xLeFNrYkxkTXIwZUJnc1VlY3RCUkxUMzh4bmIy?=
 =?utf-8?B?azM0NC9tWjF1Z2FIaHJWNmV5bnIzbTljVGNlN1N6Z1EyNWgveFFYOVE0M0dF?=
 =?utf-8?B?bHVnZmhiSVRRQ1NVY3RCMENYM1VRNlpoUUlHc2NpVGFmNmdVdG9aWGFtQTlU?=
 =?utf-8?B?bjBtZkNhOEN4WXdCSTJWSHYzTXZuRmN4bmtWZkxPVVl1bmFiMkd4eWQ3TS82?=
 =?utf-8?B?M25NcG1WWEd2Zk5KeW9ubVZWazhHWlEyOGNLZmg3MHNGSmVPZHIwZDBVK1Bv?=
 =?utf-8?B?RjZOVDFuQ1REdEk1aXh3SG80VGVDbHJNUjVPUGN6OVcrYkFmRDU2WjRIS0Y5?=
 =?utf-8?B?UWF3ZVVtcjdEd0ZsL01kSmV6UTdQYWFaRzVTMVFRdTlHNEx0cmpwQUxKcDdv?=
 =?utf-8?B?Mjh5SUZHREpCaW5IWlM1S1BDeUhIM2RIWi9YN2NYS0tFck9kOWJRWFUxK3hH?=
 =?utf-8?B?Tm9vYWFtb2Y5UlRybFVHQk5NVk5JOVhTNjIwOUVLY28rZkJRZis1bURlUVpj?=
 =?utf-8?B?SHQ1NGRxaFhYRGNQcVRwUjZ1ayt6Um92VXI2T3dQZjgzZTZ3dXE0Q1RSZE1Z?=
 =?utf-8?B?SGRObE5DYlp3cHlKcERuUDVJRW9jRlhWQWZWZXpiOUFXRWN1clFua0dGaFF6?=
 =?utf-8?B?RzQvT0pCVTBkMmZCWEI3ZFI5NzJaY1ZVVmlnT0RUOEFGMWhQalJLSGFOQ1lp?=
 =?utf-8?B?WTFneVl3dFVFTllpWXpSRUZFNXM5UDFla0Q2MjdxWEcyN0ZTMG5jZExsNUtP?=
 =?utf-8?B?U1ZhQlc3cU1uMDh0RVBuaGxDU3o3YWh4QzJZTDI2ME94SDU3ejVCSEkvL0N2?=
 =?utf-8?B?RnVmNDI0d2NqWFVxV2lycHhUbDkxb2syU2N6RmVrK2hGTjFKOHlLWXc3Rk0w?=
 =?utf-8?B?VHVHUFR1Tk9WVUs1UXVzdGh6UXlyU0lBVmNpQVpTWkxibStyZ0JlTXNRT2Z2?=
 =?utf-8?B?c1E5WUdqcE1NQmpjcXZkRnd2VnNWcFlyK3Zvdm5jU2N4RHdUcHFiQnpOS0My?=
 =?utf-8?B?MHZWejRtYTVFTnpGdEZBOSt2WnZvYUFZTk9BSkcvMk1GbGRmWllqZ0U0Y051?=
 =?utf-8?B?Z2pjb1N1aTVNZENrN1RhcFNQR0RoNndaRDIxeE1wdENpMmJsVUVjcHRkaThq?=
 =?utf-8?B?RTh6RVZPZXNuMFl5b3V6dFJpZmZOLzJSZTNtZUpwU3djT0VCZUdzV3hOYWNx?=
 =?utf-8?B?cGt6U3dlelJWRHJjamkvYWNvYW1tVmNvY0JlZWx0aUt3TCtYVTRPZkdxV2Fp?=
 =?utf-8?B?bGNaVzBXbXJIOER0SWtEdVNaT0lRUTVLRzh5M2Z4SDU3dVlSd29IdFk5ZTBI?=
 =?utf-8?B?TjRKd0NZRnk0KzRXcTZPcFBOMUFmSUpMRzEvTi9QZnZ6SXZpNHY0VklRQm05?=
 =?utf-8?B?ZWxzTzk2ZXVnaUxHTVdFclFhVnhKd3oxUWlaNDlOVWJodGdPd1FpeHFtN0Iv?=
 =?utf-8?B?WmlSVGk0V3BFaC9NSWV4eDh3R1VnRWF3YUI5OFJzUWlTc2VjcGV3L2RhcnU4?=
 =?utf-8?B?ekQyNHVxQlNnNnF0UVVleDVwUmZsZ2cyTzljQ0k4d3lWQzFqOTFkd1A5T2d3?=
 =?utf-8?B?bjdqWlhnSGtaMU1UR2hUMTZrdENXYXg2elNLNnQ5OVdXMGxZay9qL3BIMGVy?=
 =?utf-8?B?UVVvNTFuOXdJaVlKdjVob1JiaFdNRmtJd3BrdExNQ2QwR3ZqR2VOTHdYNHNm?=
 =?utf-8?B?RE9JcXpwYzdXT201MGl0TFVmSmlSdzNGcVlmcTBMbGdrSlZ3YnE3NVEzcmFz?=
 =?utf-8?B?ZVpRSUtYdjAvd1dsbzAxL3Q1enhPMERyd0YwNk9vSzNmNU54cGxDK3ZIaWlM?=
 =?utf-8?B?L1hvNk5sclVMOWgrWk5kcDhJbGt0cVdQazk1OWJNa3VMREZJdGcyMC9TdnRx?=
 =?utf-8?B?aTR3R2VxaDI2OGU5K1MzMkJqWlI0bG5Uc2JkREh1Q1R4ZmRlV25zazcwSHZi?=
 =?utf-8?B?ajJoVzlOZmhtai8zd0hpeGlQK2ZBdXNMMGQ1NGg4TUloN2ZOVzY0MVVTS0xy?=
 =?utf-8?B?YllOWC9wOUgzVjVyZkVQYzRFWHd6S2pURkt3OG16MkVXVm0rWWNlakFJL0Jw?=
 =?utf-8?B?NEpTREx5TEplV0h0MUo1eFdNTmx3NjFTK3ozWlFFdmp3SXNXcUFSR1FFbkNK?=
 =?utf-8?B?dVVqZDJpUzVKV1poeWhma0JTakpNVzJFZHA0MlJHd2ZyY1pRMnBSejZKdUMz?=
 =?utf-8?B?OUo1RDVJMEYrZHpOY2FQdjFMWlF3SkVNS1dyRnR4Vlh1Z0NYV2N1TklnZm5u?=
 =?utf-8?B?RXJFWDBVamJLS1IyUEVuRGRmaU9pZ3ZYZmhpWG8rN3BZZkJQUkNQUEpDY25C?=
 =?utf-8?Q?AYtLUNKQpDaLzZNU=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0757.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 69267cb1-088b-4966-4b8a-08df5404228e
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 01:48:04.5771
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HjGagRjp2ekH8gX94iOoBBii2lvXCu0rKKN0hUSm/xV/JL+Xbij7Hj77tQDLhcbwCfWhA1ezaOCW9kwphpEMrRDuGBMLCUqbDiPWoi70+nXAOTRoir87dH4T1VlIhhXf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0567

DQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bkuro6IFV3ZSBLbGVpbmUtS8O2
bmlnIDx1LmtsZWluZS1rb2VuaWdAYmF5bGlicmUuY29tPg0KPiDlj5HpgIHml7bpl7Q6IDIwMjbl
ubQxMuaciDTml6UgMTY6MjkNCj4g5pS25Lu25Lq6OiBMaWFuZmVuZyBPdXlhbmcgPGxpYW5mZW5n
Lm91eWFuZ0BzdGFyZml2ZXRlY2guY29tPg0KPiDmioTpgIE6IExlZSBKb25lcyA8bGVlQGtlcm5l
bC5vcmc+OyBQYXZlbCBNYWNoZWsgPHBhdmVsQGtlcm5lbC5vcmc+OyBHcmlmZmluDQo+IEtyb2Fo
LUhhcnRtYW4gPGdyaWZmaW5Aa3JvYWguY29tPjsgS3J6eXN6dG9mIEtvemxvd3NraQ0KPiA8a3J6
aytkdEBrZXJuZWwub3JnPjsgUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz47IENvbm9yIERv
b2xleQ0KPiA8Y29ub3IrZHRAa2VybmVsLm9yZz47IFBoaWxpcHAgWmFiZWwgPHAuemFiZWxAcGVu
Z3V0cm9uaXguZGU+Ow0KPiBsaW51eC1sZWRzQHZnZXIua2VybmVsLm9yZzsgZGV2aWNldHJlZUB2
Z2VyLmtlcm5lbC5vcmc7DQo+IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmcNCj4g5Li76aKY
OiBSZTogW1BBVENIIDIvMl0gbGVkczogQWRkIFN0YXJGaXZlIEpIQjEwMCBoZWFydGJlYXQgTEVE
IGRyaXZlcg0KPiANCj4gT24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTA6MDc6MDJBTSArMDgwMCwg
bGlhbmZlbmcub3V5YW5nIHdyb3RlOg0KPiA+ICsjaW5jbHVkZSA8bGludXgvbW9kX2RldmljZXRh
YmxlLmg+DQo+ID4gKyNpbmNsdWRlIDxsaW51eC9tb2R1bGUuaD4NCj4gPiArI2luY2x1ZGUgPGxp
bnV4L3BsYXRmb3JtX2RldmljZS5oPg0KPiANCj4gUGxlYXNlIGRvbid0IGluY2x1ZGUgPGxpbnV4
L21vZF9kZXZpY2V0YWJsZS5oPiB0aGF0IEkgd29yayBvbiB0byBkZWxldGUuDQo+IDxsaW51eC9w
bGF0Zm9ybV9kZXZpY2UuaD4gYWxyZWFkeSBnaXZlcyB5b3Ugb2ZfZGV2aWNlX2lkLCBzbyB5b3Ug
c2hvdWxkDQo+IGJlIGFibGUgdG8ganVzdCBkcm9wIHRoZSBmb3JtZXIuDQo+IA0KPiBCZXN0IHJl
Z2FyZHMNCj4gVXdlDQoNClRoYW5rcyBmb3IgdGhlIHJldmlldy4gSSdsbCBkcm9wIDxsaW51eC9t
b2RfZGV2aWNldGFibGUuaD4gYW5kIHNlbmQgdjINCg0KQmVzdCBSZWdhcmRzLA0KTGlhbmZlbmcg
T3V5YW5nDQoNCg==
