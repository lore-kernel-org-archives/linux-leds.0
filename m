Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439526;
	b=gj6qj8Wr/Hx01/ObeZLDNg2fF8RqMfEDTN5i2o1VntcwFcChSKV2DtJ7S0IOiSMgiqXM
	 upMGUZpQYkxEEq0e5r23jlsZct80Oq6FOfsp4UPiBBZVchgtusliwWIv1JRc/NqZcg6yl
	 7rWeFsu4nXAU6Wo3mGQngegf7ammh/8cI7ugxib5+ytvo6v63CtpVMPsEBqHDmWCcNtOP
	 a7Mxe/n31AByB5cyLhyHLutAHXc9HgfdNyGH9wzFNISwmRqNlvY1QvYr8i4CaJFXuDbJ+
	 FLAB7rQ1cOhU/kxAa/PG1Cp98vgGLo11yYDY/h5Q/6mBoYwM4eif+uD26ZptO/8q4fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439526;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=DUOzqgHLacrkTNqzcq6OTJac7nso/X/GNLeHuZg3PVI=;
	b=VkEJSeiMbc8XAaTEBKdQux+NLcH5lpjvRvu8VMb7zqjlQcEgPMSZpm8doVhc+9TT2gGU
	 FuUArEvTfnHBTCmbcME2Db/taX1tbBvW1fqXD/bGY5/GwMwtQFZp6rVxA8wouZu3rC9/D
	 safPgkzSu9PMSczzAYCOiRcOGMMagWqbyGOvbBl9Ra7ysUz9l0FrsKOlxQRXF7qF4NECU
	 m4aWqiU9frc1xWsbLmEWxbtPxCyhoOZBsMdPTXM+OfYbNwwB6sXQQy8Mc/TgWS31sXhNp
	 f0KNXN48LYARRO5KAlDJFybS3sCsUTnv54wtbFIDehSxcySWLpVLC4QVgzJeRyZ3cVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ttS+y0Ca;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.67
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012067.outbound.protection.outlook.com [52.101.66.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2F6606A680
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 16:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2F6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ttS+y0Ca
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JADjFBxTIGeTQ/+imBq4cN0HStlpwpdTo1GgnVcv6VZeJaU6ZJbvQo4P6dLTVYs/RRoxNi19cUqy0gveq1S8P31ngFAphSfndWmi7WTOVcVQQiHRQmKh6vLzvIhD39uhPLTOaRVik/I4m3d/j//LiiC5P/ecywW+hIX1NqFonJMMrdzgreBZCW61RakJyP8NLOFZbNYA4pgeok7C2hhYrhqp7wNTzMfX9kR7lnVapMZKfrZ8Dc4ButLXCTpJh0jrI2pn4yTU7fePJocdpHEzzp9LdU0CeysuYDyTzVwejYsq1FkEh3gYjLwAZSjaO1TcbGtyFhdQDp7zTfNVmGczEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DUOzqgHLacrkTNqzcq6OTJac7nso/X/GNLeHuZg3PVI=;
 b=fn04N8dXWngJmyQYf5CRnnI8Q3Hu+jLCrRmHbRIMCFfLB7hvZFvPKS89YUW3Dh8lDTdjFJdJ4E2jmigmWF8qQaS/I2yb50w+uMbbqwN0N2RbSyvH8jDDlbKqqwZPL1ahz9UMECOhF2ruX8kf3lF+9D7UG4BAJ0DSARzU6zbjvHBbHIGoI4s2Bp4m7zbvGkYjmaE8kL+cMhQJVlMUX/2V0+m115WS/T51b/jbHtgr3h4zBP9RmE0D40dxcgH/hfvOkGxKTTyYMdFr3ExA/cyhJ6khQQrkQ5PGusDgZXRk7oqGzCzRVU4d3AIWd3LS4/kMtDiuvqPsQfpXVhrbd+fIvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DUOzqgHLacrkTNqzcq6OTJac7nso/X/GNLeHuZg3PVI=;
 b=ttS+y0CadtH4o8jWacYYD97Ok6+57AT8Ij8qvtIigvSZr29cjUtCwz3XOkSaxShUcngz7N87z03JLoIh6jazar+gtc/30osU1UErL7FdYdbJBuDVS3IqF32HWle2v0r0lOD1RI4g4NJW87btu46p5uJINypA4vZesIunZ6dBU3sr7iRgTky4jmVPKXa9IVN/HSGtnREhCMazH4GF/eqaV7dDF1NxR70UzfqzU8r6Wx1F+j4A6PAN+cjvsr9IsyKpVIEeimv2bTQWwuX/Ycsi1/+Urq1NhXHSH5PkdO1jA5An4nKbcdQOTJ/80p/GuVoiG6chVsSsVh1G1Rf96qWS7A==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by DU4PR10MB8422.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 16 Dec
 2026 16:45:18 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 16:45:18 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "binast.c@proton.me" <binast.c@proton.me>
CC: "pavel@kernel.org" <pavel@kernel.org>, "lee@kernel.org" <lee@kernel.org>,
	"griffin@kroah.com" <griffin@kroah.com>, "linux-leds@vger.kernel.org"
	<linux-leds@vger.kernel.org>
Subject: Re: [PATCH] leds: lp8864: release the child device node on every
 probe path
Thread-Topic: [PATCH] leds: lp8864: release the child device node on every
 probe path
Thread-Index: AQHdjWN3kcIevLFhM0+56pomEIxHsbdf3uGA
Date: Wed, 16 Dec 2026 16:45:18 +0000
Message-ID: <37d80c266b685a35b367713083370e67aafb69aa.camel@siemens.com>
References:
 <ol8tQzWgAoSVv9t-hs2TqwCPIbsGn2EwrNUg5RJzn8HZGgQ1zlvi9rUV-r6_ZM3kvf8ypSE2dfEpHWZ4wRUa23haCLY10cXokCIVgJPy05I=@proton.me>
In-Reply-To:
 <ol8tQzWgAoSVv9t-hs2TqwCPIbsGn2EwrNUg5RJzn8HZGgQ1zlvi9rUV-r6_ZM3kvf8ypSE2dfEpHWZ4wRUa23haCLY10cXokCIVgJPy05I=@proton.me>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|DU4PR10MB8422:EE_
x-ms-publictraffictype: Email
client-request-id: 6b85dc7a-3494-4e04-a130-1aa4003409b3
request-id: 37939ac2-8af3-4163-8c99-08df5b93f7df
x-ms-office365-filtering-correlation-id: 37939ac2-8af3-4163-8c99-08df5b93f7df
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|55112099003|38070700021|10067099003|261026140227099003|261022075727099003|261102123227099003|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261009221727099003|261009223327099003|261009223027099003|261009220027099003|261009221227099003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 n2ydf+tijvCHYazDT1uG/B3+vZ0bJUl3yzlRSWQCIOOhlitKO4D5sIC1qeeuz4FP5STwB74HoW01Hu88AwSco5u0kGGCFW6VrE5Qn5IPuFngPMfTJ5GbPX/pKf54/Ijatc0rJ/Fqy20dFZOrOgrnGB8KGtOJiabkYXQ1tztxWQAeenP4w8CcpE3ZhmwTUPT2Ix9AKMXjJk2HbGnTRRZhXAzQi/9531oFeRWrI8YfN0xm+/fKzWsVj3QO8RufdISoHzD/Ewd4pNfY28u7CHnsjNQFLZbHxE6CfDk4M5svEWW10IsYHQLrEOeqxQj5FHkqok6Snn84wA0EO0B22QuziTLkoo8ZN/1xtS9So7fU7GDqgBnSm3PhhpnytDkDZkjdJjcjilF4UnGT5B12aHL2XN4wk9Z6xFViPGNBscHiThhp+iXoiTwJj2gp51fRAFFLHRnNJbaDrslPmRoPt+2s5q6Y5hapPoVHcj2ODXG8hvwPCD85GQqTpRjT38RJpSxVAaUf7dgKQDL+vPgi2mL9PiOyi9cYHAPEosCixYdwgs/mL/b8GZnFsq4B6qeMmvODdYeZoubN3p/HQ469CInY/3kwn6cEPOAMHZAHQkflF2ih8eKlZl5c/A4bP3vrejXZgoo5q6dtUsQO5vEXaaDPAyRmxCi7FNH6TRpgZQsWCYA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(38070700021)(10067099003)(261026140227099003)(261022075727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009220027099003)(261009221227099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?djA1RkR4UUEzRlIzWmw3YzF4RC85S1RuOFEvc2E2aEJpNWVnamY2SE04VXZT?=
 =?utf-8?B?VUx2cERNNFVSVlJwM0xPNDJDK0h3WGk2Mm5jM3B1cXVId1VKRUxaOGtGSFhN?=
 =?utf-8?B?V3VSSXYrR2oxTTZOODN6cElqL2xJZFJ2WDJEQjcxQ2duTWNCSjd0OEk4N2Vj?=
 =?utf-8?B?MDRTdFgxQnFJenFrVm05Ui9ZSnZCQktLVmxycHVRYTFkaVllc2xBOVJWTkRJ?=
 =?utf-8?B?NmQyRmlHM0VFTWplaWVyRHZTOGxxTGNXVGRNc0hoZHYzMW1aUnVadU1LTXpt?=
 =?utf-8?B?UWV5UlI0dzBZbkRXOVJOekJhbVI5VkRNMk4yam9lMExqaHg0M1phSklDT3dI?=
 =?utf-8?B?VUpzK215cSsxSXZNYUo1d2ZLb0ZpdDJ3amFPalVoS3c2akx1NGx2UHUwSlNX?=
 =?utf-8?B?SmRUSDFMYUtSdkcwWlAvYkt2VjhodWJod01MaVhBT29tSFFxNFUzZ24rZCt5?=
 =?utf-8?B?YlNPaGJQWUk0U1NQb3kwa09LRGZCSlhaYXZ0YVlnYVRqeTZMcnNMU2lSV0Fs?=
 =?utf-8?B?NnFVYWlucFUrSEpFdVUxeE5KK0ZWMkhuWFROSDE5ZWtMcnVhOGs1ZWcrdTV1?=
 =?utf-8?B?ZnZ1TlBiMW9JblIzbXVvdjhoUWVqSUxyTm1qQUNwVlZoWnYwNkRwQkNHaWNk?=
 =?utf-8?B?cW8wNUw3U2dQa0s3Kzh6a2R5OWZhSGw0dDRmZXRFWHQ2Tys3QTdWNGs5dTg1?=
 =?utf-8?B?THpYc0t0UDNZMGpkT2xCb293cnNmNHVXdmZCWWJZeHM4NGdZckFLQ2JONENR?=
 =?utf-8?B?UFI5anlkVS9XRjg0UW9FWXBuNW1INkgxQnV0ZVBxMkhndG00Y21MR3hHOG4y?=
 =?utf-8?B?WUhKU3A5SERUNXBZNzFjWUQ5V25VMWZIR1FYcXFhUy9idjlZb2RYVUNPdEZE?=
 =?utf-8?B?dGhxeTQ5aEh2L25UYVVXd0FXaEUveWRnUlFQNEVxWGZuUGhqSjYwYW1CckJ2?=
 =?utf-8?B?Mm5NYjcvZStWa1k0ZmVUVG1LUHNOOFdpMXUvSW9KMzNPMkRKa1dhMFZaRWdI?=
 =?utf-8?B?UjFGK1NLdTZoUGxIUHcrK0FVS09PSUR3MFF1amtZSG9MaUFyand1T3NCNGhY?=
 =?utf-8?B?dTJ5K3duSmY5QVlHanErSzFZR1l0N2VOazIxOFFwOVdrOE9HTXJpZmZTendn?=
 =?utf-8?B?Q2xQVUM3SzY3WVhON1pwVi8wMXFwNGtBTXE0VXBFVTQxY1BJUmJUL1NURnNH?=
 =?utf-8?B?aXpoSm15WWJVYkNZakNtbUhuZUp5dnRuM1dSMG0yamIrVWozazJSRStNblVQ?=
 =?utf-8?B?c2VkeVhWdmwwd0kxVk5PbHhzbHJJK2w1WTQrY3hMWkJrempORUtTNzd6dmg4?=
 =?utf-8?B?cDdzTXFJeDlBakp6OGFXZms3OStzSXNvQlVNV0R3RHVsRitpa3FScm50Um1p?=
 =?utf-8?B?NmRKbmZUbGh1NVBRWXBoR3lMUmQ4SUtJY0Y1Sk5pMEF2NzltdGI2QjdVckxU?=
 =?utf-8?B?WXA0NDZQU3pmVUFUb3dyZlB0dUE4RU5hd011NWp6NEZ5ckErbDdFK2tUbGRW?=
 =?utf-8?B?L2FwRWg2Mit5MEVCN0U5OHhtOU9KWmwwNS93ZGIvMW81SUdtMEtmNk95YlFU?=
 =?utf-8?B?OFhQcFlOMUlFSUxGTXRuUE82a2hOaWxDRklxK1BJUElsdE56VDV1SEtiMzBO?=
 =?utf-8?B?UitUYVR3N3dTTlJHTmhJMVExVHluOTBpOW9ocDgvMVNCRTc0dmh3cHB3eURn?=
 =?utf-8?B?NkZlL0tvakMvWnpvcmQ5WmE5cWwzaEVEcW5McjF3bFFNQUpoUG8xcU5HZ2Ja?=
 =?utf-8?B?LzlXM3drMEdPdnErQWV0SEJhWWthaUNkV1YvTG1UMExOR0ppSUwwcW5ERU9K?=
 =?utf-8?B?UVZ0bkQzMkJLTElYOEs3bngwM2hncDY5VGtydUhiRDR6cTRobERxRUo0Mlc2?=
 =?utf-8?B?N1FZMitLVTBVczlvd01ZY0VpV2RHTndFZ1d2dzNTR2VNNkExbzVCdHp3Z1ZC?=
 =?utf-8?B?bmFnTDNNNlRrakNWanl3OStCemwrcjlPS3lCTHVwTFZqMEFWQklTSy9McUls?=
 =?utf-8?B?SWZvUVRHU1JWMGc2OHNrSUlJeXQ3UTBYNC9nbFA0ZWNremwyWXVTSUxaK3F1?=
 =?utf-8?B?eU9MckJWblVMTDIzNmR4bW5xU1JndkFuT1RvL1hkN0ZDdjd2SXpKSzEvZmEr?=
 =?utf-8?B?Q0V6d3FTaWpweE4rWnkvWU9hMzJKcVVmUGZUMEd0L2ZDT0tYNkpoT2lGY29Q?=
 =?utf-8?B?OFNhcXBlaHE1OFVXbytCdWZ6VFJPKzM4VTFOL0lkaFd0czBDM3JqZ1p3S29t?=
 =?utf-8?B?dSt3ZkF4Vlo3K1pzaE9yQnoyd1VrWWFOTVViRUtCcERGYWYyeTNTbTRubzNQ?=
 =?utf-8?B?M0dzYjh2ZzRWa1prc2N0VjU4WUM5WUV1QllXYzRveStRMU1VQXE5Rk5aemRC?=
 =?utf-8?Q?Q9VmFWT1ESVLHaj4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F5D64ECA6B17F841B453B281B0305A2F@EURPRD10.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 37939ac2-8af3-4163-8c99-08df5b93f7df
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 16:45:18.6722
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QG++V/GhN4+jKa6mYYFBc9nyuf4a51MdJEgODLKAe719fE3uFE9YWTMtVqhoP1taNb4Rx2FlmcEoe6WNILglKa6YUQbae3spkr14sbU8TrE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB8422

SGkgTWlud29vLCBMZWUsDQoNCk9uIFdlZCwgMjAyNi0xMi0xNiBhdCAxMzo0MyArMDAwMCwgTWlu
d29vIENob2kgd3JvdGU6DQo+IG9mX2dldF9uZXh0X2F2YWlsYWJsZV9jaGlsZCgpIHJldHVybnMg
YW4gb3duZWQgcmVmZXJlbmNlLiBUaGUgTFA4ODY0DQo+IHByb2JlIHBhc3NlcyB0aGUgY2hpbGQn
cyBmaXJtd2FyZSBub2RlIHRvIExFRCByZWdpc3RyYXRpb24gYnV0IG5ldmVyDQo+IHJlbGVhc2Vz
IHRoZSByZWZlcmVuY2UsIGluY2x1ZGluZyB3aGVuIGEgbGF0ZXIgc3RlcCBkZWZlcnMgcHJvYmUu
DQo+IA0KPiBVc2UgYSBzY29wZWQgZGV2aWNlIG5vZGUgcG9pbnRlciBzbyBldmVyeSBleGl0IGFm
dGVyIHRoZSBsb29rdXAgZHJvcHMNCj4gdGhlIHJlZmVyZW5jZS4gQW4geDg2XzY0IEtVbml0IHJl
cHJvZHVjZXIgY2FsbHMgbHA4ODY0X3Byb2JlKCkgd2l0aCBhbg0KPiB1bnJlZ2lzdGVyZWQgdmxl
ZCBzdXBwbGllcjogdGhlIGNoaWxkIHJlZmVyZW5jZSBjb3VudCByaXNlcyBmcm9tIDMgdG8NCj4g
NCBiZWZvcmUgdGhpcyBjaGFuZ2UgYW5kIHN0YXlzIGF0IDMgYWZ0ZXJ3YXJkLg0KPiANCj4gT3Bl
bkFJIENvZGV4IGFzc2lzdGVkIHdpdGggc291cmNlIGFuYWx5c2lzLCBjb2RlIGFuZCBjb21taXQt
bWVzc2FnZQ0KPiBkcmFmdGluZywgYW5kIEtVbml0IHRlc3QgcHJlcGFyYXRpb24uIEtVbml0IHdh
cyBydW4gaW4gUUVNVS4NCj4gDQo+IEZpeGVzOiBlMTRkODc5MjkyYjAgKCJsZWRzOiBscDg4NjQ6
IEFkZCBzdXBwb3J0IGZvciBUZXhhcyBJbnN0cnVtZW50cyBMUDg4NjQsIExQODg2NFMsIExQODg2
NiBMRUQtYmFja2xpZ2h0cyIpDQoNCltibGFuayBsaW5lIGhhcyB0byBiZSByZW1vdmVkIGluIHYy
XQ0KDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBNaW53b28gQ2hvaSA8YmluYXN0LmNAcHJvdG9uLm1l
Pg0KDQp5ZXMsIHRoZXJlIGFyZSB0d28gcmVmY250IGxlYWsgc2NlbmFyaW9zIHdpdGggdGhpcyBk
cml2ZXI6DQotIGluIGVycm9yIGNhc2VzLCBpbmNsdWRpbmcgLUVQUk9CRURFRkVSDQotIGRyaXZl
ciByZW1vdmFsDQoNCkhvd2V2ZXIsIGFwcGx5aW5nIHRoZSBwYXRjaCB3b3VsZCByZXN1bHQgaW4g
bGVkX2NkZXYtPmRldi0+b2Zfbm9kZQ0KcG9pbnRpbmcgdG8gdGhlIG5vZGUgd2l0aG91dCBob2xk
aW5nIGEgcmVmZXJlbmNlLg0KDQpBbmQgY29tbWl0IGY5ODc5MDg2YzRlYjQNCigibGVkczogbHA4
ODYwOiBGaXggZGV2aWNlX25vZGUgbGVhayBpbiBscDg4NjBfcHJvYmUoKSIpIHJlc3VsdGVkIGlu
DQp0aGUgc2FtZSBzaXR1YXRpb24uDQoNClllcywgY3VycmVudGx5IDMxIExFRCBkcml2ZXJzIGRy
b3AgdGhlIGNoaWxkIHJlZmVyZW5jZSByaWdodCBhZnRlcg0KZGV2bV9sZWRfY2xhc3NkZXZfcmVn
aXN0ZXJfZXh0KCksIGJ1dCB0aGlzIG1ha2VzIG1lIHRoaW5rIHRoYXQgd2UNCm1pZ2h0IGhhdmUg
c29tZSBwb3RlbnRpYWwgZm9yIGltcHJvdmVtZW50IGluIHRoZSBMRUQgc3Vic3lzdGVtLg0KDQpB
cyBpdCBzdGFuZHMgdG9kYXksIGl0J3Mgbm90IG9idmlvdXMgdG8gbWUgdGhhdCBwb3RlbnRpYWxs
eSBsZWFraW5nDQpyZWZjbnQgaXMgd29yc2UgdGhhbiBoYXZpbmcgYSBjb3B5IG9mIHJlZmNvdW50
ZWQgcG9pbnRlciB3aXRob3V0DQphY3R1YWxseSBob2xkaW5nIGFueSByZWZlcmVuY2UgdG8gaXQu
DQoNCk5vdyB3aXRob3V0IENPTkZJR19PRl9EWU5BTUlDIG9mX25vZGVfcHV0KCkgaXMgTk9QLCBz
byB0aGUgbGVhayBpdHNlbGYNCmlzIGhhcm1sZXNzLiBXaXRoIHRoZSBvcHRpb24gZW5hYmxlZCwg
bm90IGhvbGRpbmcgdGhlIHJlZmVyZW5jZSBtYXR0ZXJzDQptb3JlIHRvIG1lLg0KDQpBIGRldm0g
YWN0aW9uIHJlZ2lzdGVyZWQgcmlnaHQgYWZ0ZXIgdGhlIGxvb2t1cCB3b3VsZCBmaXggdGhpcyBk
cml2ZXINCnByb3Blcmx5IGJ5IG1ha2luZyBzdXJlIHRoZSByZWZjbnQgaXMgaGVsZCBmb3IgdGhl
IHdob2xlIGxpZmV0aW1lDQpvZiB0aGUgTEVEIGNsYXNzIGRldmljZSAoYW5kIGlzIG5vdCBsZWFr
ZWQgb24gZXJyb3IpLg0KDQpUaGUgYmV0dGVyIGxvbmctdGVybSBmaXggd291bGQgYmUgaW4gdGhl
IExFRCBjb3JlOg0KbGVkX2NsYXNzZGV2X3JlZ2lzdGVyX2V4dCgpIHRha2VzIGZ3bm9kZV9oYW5k
bGVfZ2V0KGluaXRfZGF0YS0+Zndub2RlKQ0KYW5kIGxlZF9jbGFzc2Rldl91bnJlZ2lzdGVyKCkg
cmVsZWFzZXMgaXQuIFRoYXQgZml4ZXMgYWxsIDMxDQpkcml2ZXJzIGF0IG9uY2UsIGFuZCB0aGVu
IHRoZSBfX2ZyZWUoKSBwYXR0ZXJuIGJlY29tZXMgY29ycmVjdCBhcyB3ZWxsLg0KDQo+IC0tLQ0K
PiAgZHJpdmVycy9sZWRzL2xlZHMtbHA4ODY0LmMgfCAzICsrLQ0KPiAgMSBmaWxlIGNoYW5nZWQs
IDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbGVkcy9sZWRzLWxwODg2NC5jIGIvZHJpdmVycy9sZWRzL2xlZHMtbHA4ODY0LmMNCj4gaW5k
ZXggZGI4MWZlM2IxOWEzYmRiYTFjMTBiYzA4MTc4NjdhNThhNGUxZWUxNy4uY2YxOTU3YzRjOTE3
OWM1MmIzYzBlMmMzMDFmNTQ0NjkwNWZkNGQ4MyAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9sZWRz
L2xlZHMtbHA4ODY0LmMNCj4gKysrIGIvZHJpdmVycy9sZWRzL2xlZHMtbHA4ODY0LmMNCj4gQEAg
LTcsNiArNyw3IEBADQo+ICAgKiBCYXNlZCBvbiBMUDg4NjAgZHJpdmVyIGJ5IERhbiBNdXJwaHkg
PGRtdXJwaHlAdGkuY29tPg0KPiAgICovDQo+ICANCj4gKyNpbmNsdWRlIDxsaW51eC9jbGVhbnVw
Lmg+DQo+ICAjaW5jbHVkZSA8bGludXgvZ3Bpby9jb25zdW1lci5oPg0KPiAgI2luY2x1ZGUgPGxp
bnV4L2kyYy5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L2luaXQuaD4NCj4gQEAgLTIxMCw3ICsyMTEs
NyBAQCBzdGF0aWMgaW50IGxwODg2NF9wcm9iZShzdHJ1Y3QgaTJjX2NsaWVudCAqY2xpZW50KQ0K
PiAgCWludCByZXQ7DQo+ICAJc3RydWN0IGxwODg2NF9sZWQgKmxlZDsNCj4gIAlzdHJ1Y3QgZGV2
aWNlX25vZGUgKm5wID0gZGV2X29mX25vZGUoJmNsaWVudC0+ZGV2KTsNCj4gLQlzdHJ1Y3QgZGV2
aWNlX25vZGUgKmNoaWxkX25vZGU7DQo+ICsJc3RydWN0IGRldmljZV9ub2RlICpjaGlsZF9ub2Rl
IF9fZnJlZShkZXZpY2Vfbm9kZSkgPSBOVUxMOw0KPiAgCXN0cnVjdCBsZWRfaW5pdF9kYXRhIGlu
aXRfZGF0YSA9IHt9Ow0KPiAgCXN0cnVjdCBncGlvX2Rlc2MgKmVuYWJsZV9ncGlvOw0KPiAgDQo+
IA0KPiBiYXNlLWNvbW1pdDogYjZhOWZhMzRjZTQxODdjYjY5ZDNjNTg4YTRiYmZmYzMxY2U1ZGI4
Zg0KDQotLSANCkFsZXhhbmRlciBTdmVyZGxpbg0KU2llbWVucyBBRw0Kd3d3LnNpZW1lbnMuY29t
DQo=
