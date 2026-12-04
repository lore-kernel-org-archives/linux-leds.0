Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391525;
	b=RlIwoYlxmBt6h6vhr7Ne4AWa1ngB/AMKlinSxnml9Yi7day7VwyktH85dhXZqBcffQHg
	 zN+0bgNb8mek4lrYTO+PIerP5W8RQqn4fgkvHrZsAkcE/MQK2L4Js4QQGqyJFxPG8+OXp
	 YpjR+cPBhf9WKcL1OJQiak/n966LgziNvz5XZW9LJOP3HEBA+mL1195RJNbnT5mqhrpKq
	 JWZL7FlFcrmwmI0MTZQLEs2EHPNuy6AAW1A9HawMznuBxhVkjt345Rn+QPsDNALJxa9Ue
	 6xzIj64uOtfyRrsg6jo4qZAoUaPmz0SMsh4yGInZBD704Of93cv0MohQggGS+TUcHeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=IXs449Xi8sqnkaBm/mfZ5hxuv5ZlVy0NgvKN6GSEcRs=;
	b=Ojl4i/5UHgINEYdzalkpm4kWzuciOkWINIrKwoEyGT78eVQ3pUsZwId6wG212dja5f2a
	 m+kciTnXrmBEO0WoQ+YLX2WmIvURqbV5WVk4TT1GfA/0He5Vq1fXVZOvf/6ncsezT3cFF
	 Fi6+HlfrCekjP6KMlMFT51ryG1FC7e9lJknyaOuTG8gptHJU7EZF0qUK7kOZNer62OStj
	 r4Hn9jdlpKhGRG6XYiWxxc5n1rEUKDvgS3mt5/mRwjD1Y394jUPbkr8pvZwsUnjZ7A1QU
	 iYIyECK7RbkCGXjLE1UOc6Wp9Msu6W515rH3MRhX/dmuUEu/+bhEZSJIgDrJqY5+8fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=oEp5wdt3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.195.90
Received: from CWXP265CU008.outbound.protection.outlook.com (mail-ukwestazon11020090.outbound.protection.outlook.com [52.101.195.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED64606A32C;
	Fri,  4 Dec 2026 13:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED64606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=oEp5wdt3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LX0zUXXVNYpLVVN0gpb4GsCIqaNKWemtEgBso2q6QjU5tFDf+v4REcP9eEWj72fOFOGwercUbsHc2jUa54d80E5/7WmXfiO40TiyX9VVrOBuNF2ieoeBd8iwYJJxS0A+0+T/GCiqk+6KfsMfoGXJDIbbTlU9p+7xt9U93pXekkj+VyaA7nzL+PP1igJ7Sl5Q3bcQ0OoSKDBSi4RxfOdPiQFZaWTp8hU9wUI7FP+FuM2kuDGzu0pY6QrOMP1STZ21k97PLCcF4M9E3lJNt/90HyeTYcH3XMetZNxfMUvseiLipD9SLcrOntA0rJ1xNoakPNw91zuYKhJ5mfb4yDEY/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IXs449Xi8sqnkaBm/mfZ5hxuv5ZlVy0NgvKN6GSEcRs=;
 b=LdORwNTYlc4dk3AAI9eVJqGBwOr19WcQePPQH97vlprAmfrf3CxRPtAJJSc87i/hPF8ws4fAV5mhke5eyxDqTGpDyjElSFgzqmTzWCZLYTB9BOQ3jWvYpm7PwF9SMTjDUGZciCkyga1Q39p2mexP6N23YgtTtPd0XZ5mPLpJU03kxCHH9wqdXkTU0LEWYX4ArvT3HdWE5PLDG/fRA7G9tyggaQwW9YJfmitP+4K7rsQKQg+PMfvLGAhVN2et8eNH9I2I5YaPfYwRhAUnBBCvQq8T/V+RUDlbTM3Ytvf9/PBaUCasSmfkFZTVaccKfGwzlwK7sF+oqT1P7cSzD2g/OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IXs449Xi8sqnkaBm/mfZ5hxuv5ZlVy0NgvKN6GSEcRs=;
 b=oEp5wdt3BDii6eyPTVC6HhHPa+JOO3M5RIi9j04Jxd8upxQD4E/Jw+upnaocHmcKNNX2kkNf338vxcRLnakZl0tIYNbvJ6c3OK+gRf9PAffFK/NmPH12bfXR4vlwsKp2v8RHq28IACFlJEUj313r2J9oNb53z9fYJol9SWHJSik=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CWLP265MB6135.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:38:38 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:38:38 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:38:37 +0000
Message-Id: <DNBZNA8SMG01.238PO153HCTZ6@garyguo.net>
Subject: Re: [PATCH v2 3/4] rust: io: Implement Copy for RegisterArrayLoc
From: "Gary Guo" <gary@garyguo.net>
To: "Markus Probst" <markus.probst@posteo.de>, "Lee Jones" <lee@kernel.org>,
 "Pavel Machek" <pavel@kernel.org>, "Griffin Kroah-Hartman"
 <griffin@kroah.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>,
 "Trevor Gross" <tmgross@umich.edu>, "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: <linux-leds@vger.kernel.org>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <driver-core@lists.linux.dev>
X-Mailer: aerc 0.22.0
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
 <20261204-synology_disk_leds-v2-3-12815785ff8b@posteo.de>
In-Reply-To: <20261204-synology_disk_leds-v2-3-12815785ff8b@posteo.de>
X-ClientProxiedBy: LO4P123CA0059.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:153::10) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CWLP265MB6135:EE_
X-MS-Office365-Filtering-Correlation-Id: f944d22b-441f-471e-3439-08df520be6b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|18002099003|22082099003|921020|10067099003|56012099006|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	nV/BoeuioQ4xly7m24eOhmytamBwPDkagFUYTIGo+UFsM9LodUmcQw6fMYKxcaQqcYwOooEXA9Wl7dlKpLG5lanVKnHbb0kmzNZZ2uB39rhO4korJOLJwqFly6oNGWeC+TWVOGGMaFZVVQCd5XCVa9P2fnHWm3UA/CHyltmWw8gxpAonrlRZuIgqSE7S+YTIeoprMp18qHqVBDZd1UDZv7u2KUJak6pQERud3Qv/LY632xEcCwUEOYHc+Bu8mizjhEkNVFItMwz/AS6UgZypfRwifcixZh3fF0CdOrmWgNZFuQRBfWx30Bv3wnzm52opvyFs4Y/RXdAscaCDsdny7ox13YvM1gUBJ4DgWMliEz6I4KiaJrc+65fJN7tZnq+glNu8G0XwJZUDTCFFZ6aMCA7YPtpbkdYLRFPYZvAygncu5zZOw3a70A50izNeAn5hph8iKFUc/qVfq0OIsr3okIywhPxpFCi1JzCcmhvWBxhfc7y/o0IVjF3rs+/+gJwvbJFNGU6AnqG8vuL1RAl6mqtmSSqJiAWRzeOHS6g9BGdn8G5fJBxXZb6zbIl1VdBxLtsYQEJcm26Cx3/AYosGSbMCgAHkYxCvtttDhGDQ/cc07bxZylMEZxgSx142jn3D+375jeRzX+9ULYL9gIDMq25GX4azSTUEd0WcpXcsq3MZYv74FNQGx/mMKFvQ7r4aEmJF+HFO6JypsyMAsW5k6w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(18002099003)(22082099003)(921020)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SlY0bVBGZFdURFlYZ21RNElWbTFsalJpa0s1ZE1kMi94aGlreXNxSFJZMVNS?=
 =?utf-8?B?RDJZUHd5WTFPSC9SVm82L0liaDBvcEU4S2hIV1RSaTRKMFNBMHRUaEN5K1Zw?=
 =?utf-8?B?UWw5STR0bVM2UTBMajhVY3ExN21meHEzelY3Yk1Cb1BBQUhSUDM0VTFEeEpi?=
 =?utf-8?B?TGdSN29Ka0ZzZjRSSU90a002cENleXNQWnp6SGhPaW1YTXF5UWxHbVJCK1BB?=
 =?utf-8?B?UzhqK1FjOUl5RHpiSDBURlh0R3U0bVZYalYvSGhUOFRmL3prQXE4UU95b2p4?=
 =?utf-8?B?ODZtcVZSL1Bsa2ltaXlWbHN1a1RmajRoNkNydlM4QmNLMVFhTm5lVUNrSThW?=
 =?utf-8?B?bzIwNG9zSmJRa0R4NUVTdjZBVGRlUFF3SmdsNkd2NW9BYzkzcmx1bDhtY0VP?=
 =?utf-8?B?YTk0MTAyUmlHcm1CZFNIVE5jWEN2UDY4QnJTaGE3VTZROEEvV2Z1NXFRa3FS?=
 =?utf-8?B?VUxtbWxCTktoV0haN29YYSszRS9KYVlZRVQzaXRrYnB0bnB2czI0TitkVFh4?=
 =?utf-8?B?Z0FwUlgxYTZIdXVpM0tCWHVaR3BjcVk0MUt0bm0yYUhhZ0ZrUnNjVXgrOVJT?=
 =?utf-8?B?cklnK1ZKSityQTdxWUkxRkJybGdoMEZtOXJXU1MvcFhkQmFMcDVBREE1QldU?=
 =?utf-8?B?emY0Ym5STGtHRENGWjRYZDlRWFVDNm9QNjlIWTQyODRBNVNxb204MWFyQ1Ja?=
 =?utf-8?B?MVZRNHZLMTUwUUdsb0NacTFHaUFqUTJSVzNFdFdFbnBvS1IzYkYxaEpPMmU0?=
 =?utf-8?B?czYwakhBeU1lSE9STXYrYXJEVWEvcmg3MUtCNURlV3FTK1ZUK05HS2FFR2Fo?=
 =?utf-8?B?dkEwbUNERjFSSmF0WjNqdkNBSUQ4c2I1Q3drU3NZTElwWXdWcGRGUmdaWUhZ?=
 =?utf-8?B?UkRjcnYrWnIzVmxkZnAzc09EWEFSaXdSTldNR0pCMGl2UWo2ZUJXT3BXL3h1?=
 =?utf-8?B?T2VWbnNUMHdPdWlCTTFaWHhlVDJCVDN5aldLek1DWmV6d0lqS0hDWWZHQVNy?=
 =?utf-8?B?QWRXYzgvS0daeUdRdW1ZTnJpaURSVjRjVHJITjNMU0NNd1NMNjZMWG9kV3k4?=
 =?utf-8?B?YWNNODVaREdLVUVQbk1haXpNK3dERWpVK2xlWHZDcDVLbUVkUHplT3IrbjBD?=
 =?utf-8?B?M3F5dmlpcFhrZ0kvMEd2WjZSb0l3by9MaDdweExDMVY2NDQ3bnloeWVlZERO?=
 =?utf-8?B?OGdXM3VKbnhPVmtqNHlFSXRia0ovbXE4K0crNUZ6ZGNCMzlQYVorUHU1SUdw?=
 =?utf-8?B?b3ZELzhvckdpcWsxRHdBTkpHZ1dDZklzckRneUt3UkFnK29lS1RoUEdVY3I4?=
 =?utf-8?B?YWc4Y2VqcEd2KzBGWEdVeXBxMWZocDBUZXlWNTljVngxM1FDckFRYjhiODh2?=
 =?utf-8?B?MzN4N2JFbUlmQTl4Nm0xcENxMjIwV2NGdmxKblhBcmx3MFBMSGlQVjhKT2Uz?=
 =?utf-8?B?eXFHSGdWUUVaOUN0YzIzZGtVSlNVTUtnN0ZmOVVmZ0w2M0xhcHNxS1k0bWt1?=
 =?utf-8?B?Z3c5Q2lNTXFuSGpkYzM3eUJiZ05WeGVFbzJHWU4rbjlkWllRL3k0Rk92V2Nh?=
 =?utf-8?B?c3JOb2NjK1REM3FDdHdYWXJoeGJCTnZ1TXIvbXU4WVJaVVcwdC9hQ1RjMXFB?=
 =?utf-8?B?eXFCaTJFSHhPQXhJMTdIWlN3djBQdm1RcWN1Z0RwVjJBRDJKdzk3bnJOa3A1?=
 =?utf-8?B?bm5tYU9VaFcxcXpCYTdEd3A5eHdOK0l0MlF6djhNNHVsKzJzTXFFN09QcXZR?=
 =?utf-8?B?K1ljK200SUVRV1JOOVlQS3JpUTN0Tjh6S3djcWdyRWhnU3BvdVpISkRpenhX?=
 =?utf-8?B?M2NJTVlIcVhPUzd5WDJFc2h5bVErNXp4VXF6N3BOaG56ZWZrdzhSMW1KUWxS?=
 =?utf-8?B?Sm0wU3JIVXdUMEQ2eUJieDJGb2cwZEd3d2pxT0dDeXZrNFE3M2hRMVVaZHVi?=
 =?utf-8?B?bWY2RmlsejFqVFdieHlvU3MrRGFzWmd3TUVWVmtWY3NabFVQdmFTZWlXR1dR?=
 =?utf-8?B?QjFlQU8yV2ttN1BDSjRqMjdRWGtuVUdVUDd2Y3phdDRQay9lTzhaUUlRSStr?=
 =?utf-8?B?M1J0d3JCdXpMSGl2Tm1qMU81dVFMdi9CUFN1QXJZUkRFVDlwMXRDTDQyZHhN?=
 =?utf-8?B?N0pYNXpvbEttb1VQT2pSNlFDeVFSLyt3MFYzQVJ5VmlTU1Q2MFk5TUJBc2ta?=
 =?utf-8?B?LzFtMEhWWDZySmNIN0tiU2M5N1Yzamk1K1hyWWlZOGowemVQNE5XY0xSZmJi?=
 =?utf-8?B?djJBOElvOWs0MVRyV0JxenZnbEl3cFRYRVNVcXZSUWQ3VkVjZmh6Ylpad0dE?=
 =?utf-8?B?aXBIY3FJN0p3Y0c2RU9vMGttTG9TRFFtbWxNYW1xcmxlS0RXQnRWdz09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: f944d22b-441f-471e-3439-08df520be6b6
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:38:37.9967
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zeQvC1t94ym1S6I89c9TSpDXQkZ8zQjH48E4O06lIKZ6YXkt1KSlCyyojzLmM1tiUxNgeBLaVxOuE37sZ/O5/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB6135

On Fri Dec 4, 2026 at 12:21 PM GMT, Markus Probst wrote:
> This allows storing `RegisterArrayLoc` and using it multiple times.
>
> Derive is not possible, as it would introduce the unnecessary `T: Copy`
> bound.
>
> Signed-off-by: Markus Probst <markus.probst@posteo.de>

It's already in linux-next but I think it's via drm-rust-next tree.

Best,
Gary

> ---
>  rust/kernel/io/register.rs | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
> index c4f7be770dcb..6381c52bd397 100644
> --- a/rust/kernel/io/register.rs
> +++ b/rust/kernel/io/register.rs
> @@ -209,6 +209,14 @@ fn offset(self) -> usize {
>      }
>  }
> =20
> +impl<T: RegisterArray> Copy for RegisterArrayLoc<T> {}
> +
> +impl<T: RegisterArray> Clone for RegisterArrayLoc<T> {
> +    fn clone(&self) -> Self {
> +        *self
> +    }
> +}
> +
>  /// Trait providing location builders for [`RegisterArray`]s.
>  pub trait Array {
>      /// Returns the location of the register at position `idx`, with bui=
ld-time validation.


