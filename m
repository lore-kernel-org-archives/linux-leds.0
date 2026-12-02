Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796218987;
	b=otxY9Mv8MRoi8LfGit07zcpaAVU1c3uZZ753+rmoq/jYoCiXqjboRZ3ag5/nG38MNDCO
	 8D4aY+5iY36s/alb8SFhxkQAx5aa6ltpqa8QT3cXZf7kmKdOTP6m7UmhPCz02ylgXgMy1
	 px66P6Qv4xYwYqQcEWb3fOsODnFqr96Hc2JEFmu8wh9SsEZlg1jvfxXZchmzbhfRpwiei
	 5mtvvSuCm3hTSgC7lIqmE8S/GYjLZhwnIrJ2qCpsyj5pJmpQRp+giiNmkiCol5RW0T6Ad
	 XWTVtB8EvMwafbjeRYWffVfIJ+f7Mdln9jSy55TIYnlkEbnSl9yhVtwgNfjZP2JvYbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218987;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dQlU1vnmHguLDORwVS4oh2eObI/z0QsPw5fZqWzApUU=;
	b=TkrvheF3wlGiFwq4dvsV83evxwPttsT/3PZoW2RMh4w0HWFZdoGU1FSMqEti2Rukx4eH
	 HsvSdrmkWLF/TxwPvDjJy8+XjxMN/2MzyYSRAkLgE9CV/VHqF7jpbFk5zMeSnWEugfhD8
	 2yiij7SCHlVnwf3L4hUeyuCnFnPs2U+nsMOKLH/GAh4KRHtKzgqwmJrQKZCgOEB8Cf1OD
	 puSG4iME272EaCbqY4q4elT8Bv/5HZlzuRt6/agkSqxIvv7efLa911xDhFtvLWVVp4Mos
	 OFwn00oi/I1XMbaJaDH//dAWxfVo4Ep2UXGrPnleJEIk4nUuRt5TBQlIRYDSTVJDx/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=FMFi6h2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.34
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010034.outbound.protection.outlook.com [52.101.69.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359AA606A31A;
	Wed,  2 Dec 2026 13:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 359AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=FMFi6h2A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xOJ120AAEka4Sdc0mAMM7tFUzt8Z6RrtvxIkywUPRgO81fVKZRypiDnrt+TQfFSMJYlSaBetdSgsNo+9FCKbHMiAp3OC9G4smN+sMzG5oyIbT4C+KXgF9HImzsSvxMmHvdfBRaRv7xQL7YsqI+0jkKjJmy2du2x1seEuHFIHu9bgE9e50V6GIjY9iNh6sT+OujnwrcIjbdFvVDcMtUQ4JoQLBYRCjw1oBNAt1A7Lkt9HvxOAZjowN8ndEH23u86/JKusO4Eu99oPesRlPqXDTiK/WdTU/iz/xmpzBfwfcIQ0GibB5qSjM3GDUCceCXHvxw5cZH7XrzWhvcQsjz/HvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dQlU1vnmHguLDORwVS4oh2eObI/z0QsPw5fZqWzApUU=;
 b=IU/W/sP6qyBx8cBsWCfNEcwBZmyrcTwcagdXIjpCMmlPBf0Mt6EIlhaiKs0JX5FIqmKAmtAGOoNbLfG2YNe6nWMHp4RBc3tVfyhiSFV5YNztTV0BZviXGGxyGhYHaYcTGmuOtmCzDydjyVeIt3JOID7uuhBVf+/hzO8rPO6lB9qsXZ9PifMgVVDkKzBe7ml6WM/xrkf4z4Le5nEn3R3sYFD5feiGffAIh28fkC/BJ3ZJrEnK4IT/bv2nMPBe0p6XMqs6/WDG/6yAVz22BZ+fSwsmVPypjs0oou8d9qKrDi1rBUK9BKRcrePeNJ7e2Rxjdt7B27kW51Kdk2ORZig6KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dQlU1vnmHguLDORwVS4oh2eObI/z0QsPw5fZqWzApUU=;
 b=FMFi6h2A8eFSyFBrv/qUY1XRyoAcxH5OGoOFhQc0gmveaoEt6OgQBRFfxJGwFBGV84/5ZZDXtpXMPP0MdYxildDvTTY4nzQxuNYWjLN9Zkz6mRdjIpYbk+slIzaa6rdUD8qe6z3YXbOUIAFA8L1LLxev+wsqFeG4Jkc2TyGBzFA=
Received: from MI9PR02MB105101.eurprd02.prod.outlook.com (2603:10a6:290:c2::7)
 by AS8PR02MB7255.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 2 Dec 2026
 13:43:03 +0000
Received: from MI9PR02MB105101.eurprd02.prod.outlook.com
 ([fe80::f9b9:80ec:3b7b:b78c]) by MI9PR02MB105101.eurprd02.prod.outlook.com
 ([fe80::f9b9:80ec:3b7b:b78c%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:43:03 +0000
From: Tobias Johansson <Tobias.Johansson@axis.com>
To: "lee@kernel.org" <lee@kernel.org>
CC: "pavel@kernel.org" <pavel@kernel.org>, "linux-leds@vger.kernel.org"
	<linux-leds@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Kernel <Kernel@axis.com>
Subject: Re: [PATCH] leds: lp50xx: Read default intensity from devicetree
Thread-Topic: [PATCH] leds: lp50xx: Read default intensity from devicetree
Thread-Index: AQHdcEoVLWveDNBko0+c6hFWkPlQW7c1Nr8AgAZ3FwCADh2HgIAAGimA
Date: Wed, 2 Dec 2026 13:43:03 +0000
Message-ID: <ef814a67479732992e638981913b814b0a349fb7.camel@axis.com>
References:
 <20261109-b4-leds-lp50xx-default-intensity-v1-1-0a04a3533df6@axis.com>
	 <179442102947.44545.9103121805533352120@kernel.org>
	 <4d98d460cc5db453139e6dc2953988ca6282a06f.camel@axis.com>
	 <20261202120925.GA43081@kernel.org>
In-Reply-To: <20261202120925.GA43081@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
x-ms-traffictypediagnostic: MI9PR02MB105101:EE_|AS8PR02MB7255:EE_
x-ms-publictraffictype: Email
client-request-id: 9be80366-74d7-4246-ae39-cd96f8565d17
request-id: 9a295129-5cc2-4eaf-80a3-08df507a305d
x-ms-office365-filtering-correlation-id: 9a295129-5cc2-4eaf-80a3-08df507a305d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info:
 vXFKdIERfhDCvgyfAv9HI4nFx4/29Pthy/MFH7jkBhtVzr4mQVreQhQpEVRsYLY6IsMNlYeYPmEXOgdNiZhsG0BMBZiD0K/Ida47Hd71WgYqf2mneTna2Rp3I5bGS7zrwjKUBw1fuMryPMWpweZNTchErojZef4YAW5KZwk6zpKGWLnODQ2YLplN4G5kEU0yd9IfjDOK6GIz2kBKuIrKAF2ahw5G8bjCbmO/fKxuqPEYEUg3J+NXeayPwqU6Q/oYHL9ThOk+HCVe3ygkGpcIDGqKci34QOcrLtOvo44E9q8hG8rUYcr/npwjNLdz8chqtf09Rm9K8r7Kv2tl2WxPFQZekK0QJj3U47WPBiJVhbGxtJN0zoDobxNJ6K6iyDsN+/6jTQSrn/z54gUJMykCbUGONsYYHjVaLwnCDGsgOrhCiInDjKjFgl498yDlCssvWosERhciINcSqaYqC7PAi7B5bGO8rbFa8CaAOd0AybOntQJ1HTGQlWvFATXpMqk8LlNXHdFLRt4iPtKlZAm7uF/4eKEukwBwCrQwn1UTvDMKJHzsfkt141ZB8B7UdVj8v2Gnep+1n3JXgFnCZe3h+rrsuITupNKcEwBZINIcmdyjvdB8zM7TrDZs6qTP8NsyPMPWrK8azuM5S+nteVddyLsAjhGKGZWD4X9ux9YZxiX/ue8EkP7LaoLzuWm9jrRbHghuXITwV9klvQyay9ZjZCYKbBA+WQFwmmyt7M1DGkc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RFNDRlR6bC85NGpZcnRJeXVHaTgvcERwaEI3TXlXUUpkQ2o2TndES3NPRG5N?=
 =?utf-8?B?aURiNmVxYU1majdTU1krUTd1Q05uaVdHVGg1QzZKTkNzQzNzNXlXWU5vWkJm?=
 =?utf-8?B?bm5pNkd4dzFwTjh4UHNXcTBSaGVyT1JUTkJ5SEJlSDVXTGFod2hEVVpFNWVH?=
 =?utf-8?B?dlI4YU04L3lNdGEzeXJ6VWVpcVYzcDBaVVA3SXp6MjVMRnMvV1BwcHVHNkxQ?=
 =?utf-8?B?SFQrejgzVXk2dWJFT2tJbjBiVWt4QVI2QXJEVVFwdGVJSm1rYzVWUndCKzZS?=
 =?utf-8?B?SEZFL2orYmROZnNtSWdsTlBHSWQ3NmlWOEo3VHVPaTN3K1J6UExSd2JvQUd2?=
 =?utf-8?B?YnZVWC90QnN2Um1iWWdNZW8vaE5FSXlqdHk5UEhSVTZhUXpuR0ZtU21WdGpE?=
 =?utf-8?B?U1B1UlJmQjZOTm1vck9DcUZXeTZxK2c2R1czVEQ3YkxIMWxYcWVMTGlDei8z?=
 =?utf-8?B?VmViVWJsOXliQmNYNUlhOWZQTVo3WXlPVU5JelV5QnNmNDkrMUloQnJOUW5q?=
 =?utf-8?B?b01EeHF0dENRdlMyRFZIcUpwMGNmUkpPLzFQYUU3eGpPWE5IbFYva2t1YjlL?=
 =?utf-8?B?RHU2VEVEblZNbTIzS0RkR3ZkMEpWeFBjdDJMNTQxV1BobG5yT3ZmNnNUcE1n?=
 =?utf-8?B?QklXa3YxT1F1V3RCZWM4ZEpHZ2htbW9VUVIvbklGeEwzQnQyTlc5Q1YwM2Fm?=
 =?utf-8?B?ZC9yM2V2NXNOUlhOUkhGQUtURWh6Tk5jd3gweGJSUWJqMFBDMmFqVzNkTSto?=
 =?utf-8?B?T3FEZys1MmRrN1Y2bWhTL2wyckNMMXdCU3RkMVY2Tnh3Qm5Jd1BadU80eEVB?=
 =?utf-8?B?RG5qY3pWL1FnbHBEeWpoT3lBNTBEdmo3R1ljYmlHKzFHSWNRQnpnY3dVSVpP?=
 =?utf-8?B?THhZc3EwOEVvWjBGQWkxdkpxZmVRYjFOU0lMQWtlRFpjNVE0Q1hvNHIrdDdy?=
 =?utf-8?B?Qkp1aERSU0svWE40NUlDV0F5VUI1NmRCZGVhNHVEYk9GcGNEWmtTMG5VYUFQ?=
 =?utf-8?B?NmFOMExkMXVnNWY0VGhwQ0tnZ1gzRWRYZktDblhVbzlITXNqSCtqbW83NEx0?=
 =?utf-8?B?ckxVSDRtWnlha0ZyYUNIcUkvNkJacXlXbXFSMkVWWXVXcFBQcHF5Qjk4emxj?=
 =?utf-8?B?YWdEa3hKRVZSSThqOTdyYUR6d0Z0SGxxdGRxRWNvd3ppd2NXZE9Tbmd4bjhC?=
 =?utf-8?B?YWo2bkdIVmJ3K2lnN2dsdVdEZERyeGJBcmJKVS9HbEh5K09TMS9lenpyOGhG?=
 =?utf-8?B?Zm5ueHRDMHk1dHluMG8zRmR1TkRSb1hVL0tQSVJGbExJUkgwTCt0MzBDcFh6?=
 =?utf-8?B?UDVSazFYVUlEbVV2ejdMTk9zcFlqNy9tY2E4enJxMVl5V2REeUZtVmpjUjdy?=
 =?utf-8?B?Mm96L29uMjIrY0cxY0JZUFpxcGpQYjdUVTR3ZXF3VjBXZEQ0ay9EK08zQk1S?=
 =?utf-8?B?NWJLVmJKTytNdUw0R2p4UVdoekJ0akNGcGVXMFp1NFhVSjlwOG5HREVRcHNu?=
 =?utf-8?B?RHE1Vkt2ekZpdjhtaEhWMWFRcUJMdGJiNitBWU0xNzNnSGRDRWtQL3N2UmdD?=
 =?utf-8?B?UXBuNy9HK0JlTWxycThGbUdVdnV1K3pVaWw1b0FjajBGZ004Uklobkp3eERr?=
 =?utf-8?B?a1lOd1pqdWFhY1ZtZHhXNmpiTEdOZHp2MSt0ZXliemxsOGhMbUNYUmtSdFBi?=
 =?utf-8?B?QkJaV2VDQ1dWamdCcm0xWE1KOTduQzJsM3dRN01YMHd1Y0FyeXQ1QnY5NkVw?=
 =?utf-8?B?cDJ1RW9ma3hPMG5qLzlCWE5wRVFtTTVIMXJtblNWUm5mZlZYQ2FsZUtrQUNr?=
 =?utf-8?B?c052UG1FRkNxNnk0VTNNc3FUTVcxQ0h4V3NlbHdHRDE0Vk5KRDh6bFd3WFhC?=
 =?utf-8?B?YjNpa3RRa2pFamMrbkxlV2J1U1pwa1VQaVN1VHV2K1B1dFMxYlJkdTBqNmUv?=
 =?utf-8?B?V2ZqZ0tuY0lRVTNHVUxOQnRXejBWd0hkWWNRMlp5dFFpMWJ5UGVZRDVjaFhw?=
 =?utf-8?B?Qm9RWHpFU25Ec0lzdVNFTEpqVWFTbDBLSS9WVkdQMWI1OFQ0RWU5REFGRU8r?=
 =?utf-8?B?SnZPb1ZueU81SnBxcGRQV0ZjaHhURm03RVpCcFZYUlEwbXR6K1MrQWhReFZI?=
 =?utf-8?B?MGVSaWVUN01MSUhZK21pbUVIQ2c3MTdRRk5aVUdaTEtON0tPYUlpUWdJeXRu?=
 =?utf-8?B?cVRmUGE4dG0rRUlUbnJnc0lwdG5oaUlsNUh3VXpHajJMU3ZEK2FZd1JrMlIw?=
 =?utf-8?B?bm9MM2JuanBrQ242YUtUR1YyaHVjeHNxaDIwaDVxb00yZHJLc3RaSlhka25I?=
 =?utf-8?B?dkdvcVlPUVRwUi9oRWpES3p2djVOVUtheGZOVkNnamJ5RzN6WkxHdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <9ACE57C49E2E324988C56D11BBC709A9@eurprd02.prod.outlook.com>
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
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MI9PR02MB105101.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a295129-5cc2-4eaf-80a3-08df507a305d
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 13:43:03.6340
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zlJRE/NGcxi8TjCIC7ZaWFZ0L5ey0jpE5xKmrE+l+t90OafCbX7lRexRqLArGZJPFZbw3CFXpqecb5WiflWT2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB7255

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDEyOjA5ICswMDAwLCBMZWUgSm9uZXMgd3JvdGU6DQo+IE9u
IE1vbiwgMjMgTm92IDIwMjYsIFRvYmlhcyBKb2hhbnNzb24gd3JvdGU6DQo+IA0KPiA+IE9uIFRo
dSwgMjAyNi0xMS0xOSBhdCAwOTo1MiArMDAwMCwgTGVlIEpvbmVzIHdyb3RlOg0KPiA+ID4gT24g
TW9uLCAwOSBOb3YgMjAyNiwgVG9iaWFzIEpvaGFuc3NvbiB3cm90ZToNCj4gPiA+ID4gKwkJCWZ3
bm9kZV9wcm9wZXJ0eV9yZWFkX3UzMihsZWRfbm9kZSwNCj4gPiA+ID4gImRlZmF1bHQtaW50ZW5z
aXR5IiwNCj4gPiA+ID4gKwkJCQkJCQ0KPiA+ID4gPiAmbWNfbGVkX2luZm9bbXVsdGlfaW5kZXhd
LmludGVuc2l0eSk7DQo+ID4gPiANCj4gPiA+IChtdWx0aV9pbmRleCA+PSBMUDUwWFhfTEVEU19Q
RVJfTU9EVUxFKSBvbmx5IHRlc3RzIGZvciB2YWx1ZXMgdG9vDQo+ID4gPiBsYXJnZS4NCj4gPiA+
IA0KPiA+ID4gV2hhdCBoYXBwZW5zIGlmIGBtdWx0aV9pbmRleGAgaXMgPCAwP8KgIE9PQj8NCj4g
PiA+IA0KPiA+IA0KPiA+IFllcywgZ29vZCBjYXRjaC4gbXVsdGlfaW5kZXggaXMgcmVhZCB3aXRo
DQo+ID4gZndub2RlX3Byb3BlcnR5X3JlYWRfdTMyKCkNCj4gPiBpbnRvIGEgc2lnbmVkIGludCwg
c28gdmFsdWVzIHdpdGggdGhlIGhpZ2ggYml0IHNldCBiZWNvbWUgbmVnYXRpdmUNCj4gPiBhbmQN
Cj4gPiBieXBhc3MgdGhlIHVwcGVyLWJvdW5kIGNoZWNrLCBjYXVzaW5nIGFuIE9PQiB3cml0ZS4g
SSBjYW4gY2hhbmdlDQo+ID4gbXVsdGlfaW5kZXggdG8gdTMyIHNvIHRoZSBleGlzdGluZyBjaGVj
ayBjb3ZlcnMgaXQuDQo+ID4gDQo+ID4gU2luY2UgYm90aCBpc3N1ZXMgYXJlIHByZS1leGlzdGlu
ZyBhbmQgY2F1c2VkIGJ5IG1hbGZvcm1lZA0KPiA+IGRldmljZXRyZWVzLA0KPiA+IEkgY2FuIHNl
bmQgdXAgYSBuZXcgcGF0Y2ggc2VyaWVzIHRvIGZpeCB0aGVzZSB0d28gaXNzdWVzIGhvcGVmdWxs
eQ0KPiA+IHNvbWV0aW1lIHRoaXMgd2Vlay4NCj4gDQo+IEl0IHdvdWxkIGJlIGlkZWFsIGlmIHlv
dSBjb3VsZCBpbmNsdWRlIHRoaXMgcGF0Y2ggYXMgcGFydCBvZiB0aGUgc2V0Lg0KDQpGYWlyIGVu
b3VnaCwgSSdsbCBtZXJnZSBhbGwgdGhyZWUgcGF0Y2hlcyBpbnRvIG9uZSBzZXJpZXMuDQoNCg0K
Ly8gVG9iaWFzDQo=
