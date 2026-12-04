Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350044;
	b=npQX3PKBfnUdJwOSeBrEsiS4IRHt0WmYEQZI9ec+/8W8bNxWCxTpWsSy1VuEWk7fhaqH
	 Vx8+TXXmkkj6u56uWzolAINZ8Y0XEO/P3/W3cpDuEHidgVB71o5EhdoKb8SM3Y0I8jvzl
	 gPb1Gw3z26F6oHY9s4LlzZoZxm2XNdUK8Dzy/93ho2iSSG4h+d0+WvDhme/EffYzlSkR/
	 DfHxzx2saHk7xrnJ1kyffHpNAVoPhxZBrYp/Ny2070+CeLS6HYCSaWA9p8vqOkuAErTla
	 fjoNKB4NT/LWpIxtw6OHgaJn/Zh7gxG1EOSQNB8xB0FlZJxo7hgvsJj96B8lz/23KTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350044;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DpSwwU0Z8jVvL03byMMasdsqYwypSUXvBVEGweQqHNg=;
	b=k992/qyz20911eRgWCMnicd6sP6s7pVNJtTInKM3i/kJ5H1Fh5+gS60gm+bN4o+plMXN
	 7v2a/Wm2lAu93SaapoInAC8NzX9Pw0FJS/ArZ40CpSselv0xUaiFDqGpkh45xavZrgoHZ
	 hvItS3lIoTZaeVupfA78bcEaSQL6+qYU5HZedkpzfpToUAh2pnAFTkBNSogYt/iZx3c/n
	 zJPd5aqPwdt0m8QBAEWIH+k9qXHL5dYsVwX7LhWm6KcNU+sCBun4ZHFsOKmwwYkfGURWi
	 dWg4k6FnDMcohXIHqnqeKACaf4vNoV0MpgrRhWbVvU3garYKyRZ/0GaWabUV6jA8nYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.133
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (unknown [139.219.17.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA231606A32D;
	Fri,  4 Dec 2026 02:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA231606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=WlugdZ2RE7+cRV+dqF+bkU48hmG6lOiRrFc615PV8hCp2j29IxzP+JO9Am2lWNYa4nW5yfpRuPMZAMrkRUuSJDn6PjLN32t2SYHbQHT91ROTNlv75i+HZjuUv2iup3ZQMFNtsYBg2+4VYWJoxbJ8tyUibQVM7UIdtJ7k6IKi16TiZ2jMG4QXRy3aNve4nWldXNNhdkLo3TSbFCRH36py1q//iB7OjKCkWxpiDj1vczcwolRsAsKxG4FDV+cdj/SDraqpHOF1TRjw8WQSAFL6aVMW/tl5b55xnu+GX8Q6hRTA6lZVIySDi4xGVntX8D9Cuv/kTt4Q4OZyNowYsEp+DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DpSwwU0Z8jVvL03byMMasdsqYwypSUXvBVEGweQqHNg=;
 b=X3CV07zJslVPA0fk/Agi/hHiiJvhd9ONPxWRezuggkurEwZWcj9NbWh6QQOB1eIK+TSy+DJabzEdDJM8QBWp3clC22ZYA5k42m2hSUohJaHZcWMMjC19TpBKUXgdLKW81gqjvpLHFEHx/IOZ54YFm86/9xzniUOhXd1CqiHT8pSAqkec6gM23ZuVucJRvpgG8OwBVdUwbpHd5+1Vw04xou68P/Z83Y9JQaDJHWcgLmfAsXvq3wvZScqR1diLc57KpgD78l+mcEYMNCA8VFZ2psYkZjKY7j4F76Bai64rbqA+lNCu4ba127DrXCoqrf0s2IFevQ0lmuJ8omFQW8KeIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0498.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:10::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Fri, 4 Dec
 2026 02:07:10 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0639.017; Fri, 4 Dec 2026 02:07:09 +0000
From: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
Subject: [PATCH 0/2] leds: Add StarFive JHB100 heartbeat LED driver
Date: Fri,  4 Dec 2026 10:07:00 +0800
Message-Id: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJSPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::22) To BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11)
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
X-MS-TrafficTypeDiagnostic: BJSPR01MB0756:EE_|BJSPR01MB0498:EE_
X-MS-Office365-Filtering-Correlation-Id: 024bc64d-86d4-444c-7c20-08df51ab4db2
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|52116014|7416014|366016|23010399003|1800799024|5023799004|6133799003|261009223027099003|18002099003|10067099003|261026121527099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	4kPplV8b3hBenMj2Uq2f20Q6GHY2vTVj4JrRUQta0swbWiFdZ17VGXhZqgvPaIcENK5JBwPaeH8B98KnMNpvvVbh0RMR3QJtn4hhJdDjO7Hv5I6aUSSOpi67Ca8fo4bc4tKrP0qdRhgnCrk1w3ha0v9lKt7/XsOlnJYNYhWXhvvWtyt4wKMKCGxKRDD4gwGff3+/NOvy1uU+SN0nTHPVJE8xZafu9mDpo76tNl81QmqfxXop5vy4UDQ3oVIcinu2uncZRdNh7iI+D2II7SzQMjBDxai9n5lxVovsZS/L3kyCcBNwmmrUCzzp//uK04tW7XFoUR1vv2no6qK5W2n1t3NzteIEbIGKkVRCUov1Kx8iZch5RNijuCVql1+t2Qd5jPjJD2AlpgziVXRZZKJg1WPZ45O7QMYYMFtRajEiVwkXVjIUjDT5xh2dXEqBtUdLtlMg3iW7n3R1tZ/hJf2jUDJpt27l1+GLh6nhTOrNxW/EfnKAkadElCwN3xns682vzgqWd/BTtiTDDoSyuKNPHPgRooX4Ikq3CVHnTGBNZkavvg3OQ/TXcN2Mm/mrGuRr
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(52116014)(7416014)(366016)(23010399003)(1800799024)(5023799004)(6133799003)(261009223027099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NpUmS7RpITkiUY2jSr7y+xmMOCAPYkN3Ux/fwFsvH9XmwBP3hdGbWGO8A2/z?=
 =?us-ascii?Q?4BCIbSMZNsBMN5TTuAXmgu3I9yHcg3JTGTS/HaQEElHEKKLBklLh9z5ih5q5?=
 =?us-ascii?Q?XRdfguv9eaCtW8Irgl3W4Fn4D4kasIqrBSAKhbaJCfoU05fM3SI2xUZK6leC?=
 =?us-ascii?Q?vY+g45AFZmQYq29FUPH+it1xL3ZUUj3mjG8mO/4+C7KvQ43dUFxSbeoXDJhU?=
 =?us-ascii?Q?1+KKLyOQb9lBRag1Rkc0T6S7YnxlyQ9r2YXEd6lml+x9bR1cq17s1QVmldKT?=
 =?us-ascii?Q?GwHAmSFKb3IQAxQv6RWgmIJ+NcBLs/fogpxHYBuQ4KVTVG+bWlu5DHPP6B+1?=
 =?us-ascii?Q?g2PwtgUzL4ET/QS0YRl9B+qgNYY2SDsdzeaho09huNnGpUzvkxQ46l4Rzd79?=
 =?us-ascii?Q?27Ld7kXFkZs3Aa7Ki2K8PgOnm43cminMecJzu6j6VGr0H1l72WN9Dc0tslHQ?=
 =?us-ascii?Q?6kn9nfdGrC17K9nrLh+Uz3sfjU+Zb+rf2Q0Vwb27F5INBpmc+lHah/L9Ma5E?=
 =?us-ascii?Q?jiF4AO+5GmmVe/FiC5Bcj/azCHHglkQgcorcd1+dc83EALy8diai3GFh/f1v?=
 =?us-ascii?Q?QA4rM9piAu0ZV7zJ1FLCBKbAQPio3Z/OybH/bA4wRqfWX05MOAzTY+O0+F9S?=
 =?us-ascii?Q?bsuToctYge5dOfPeqxM6kvNo6UJGzR5BXRFFTU6HMoRQQy1G/57TnbcsQXNE?=
 =?us-ascii?Q?j2TWE/3xJf2pssbgo66ydd8bt1n0gz+HXJZ4QfX8M3ckQZUebWoySFIjfzI0?=
 =?us-ascii?Q?5HUNUkPoilBm7JBY3qbstxkWwrZNTPQAksQ2hilO3ZRvzzT8+/ZYsuVfRW8i?=
 =?us-ascii?Q?VVX2rJlB3tT5HZm86JCsFSDfCPi8PiOSYbSHWdVCRvR0d2Gh8Pyr0BpkgkPv?=
 =?us-ascii?Q?C4HjEYnXHuFufrjI8BCpoNXwtde7InWAL0cd6NmirJ/RNY5C+YtAYUZWlGhw?=
 =?us-ascii?Q?aoY43RN3gA7BiHjYsns7aUQyDca67Q3g1cVQT9d44UC+2ufG+qXs7Za4QxRA?=
 =?us-ascii?Q?x2U8Xrd1bYUNI9wnnm2+qUW4ib76s2IscvMKhCWzGUyhvpnxZ+nboSM/8WkC?=
 =?us-ascii?Q?r8bRiYuObyxdOfsDASqXKYOJCbE+XpgmoacbDhuvwENoGSPaMNCfUS2WExJ2?=
 =?us-ascii?Q?ebWhjFDqYdgaqZBiloTjv+zj/qq+6Yk91HOBVTpEvr5yvhDAV1g7/xc9xb3W?=
 =?us-ascii?Q?zXDaj1x++RSaLCPpMPLRmHa1+6GX+oquCOOsz1NYapZ81EJttACm8hdgVdaW?=
 =?us-ascii?Q?T0aZmHV8R5G6vbO7+vD13xCKDH80wLAb0rWqctd5RvdfP4qXk8+gRAIrM/aB?=
 =?us-ascii?Q?hhFvzqq8StaAPoay7HIJ6ocxiD44ojn2mcemhEey7rvaWJaQE+LOYnNg8OuY?=
 =?us-ascii?Q?OL4Zef0x0NzVQ/It6sJHYEwWdh/4YY/wgbQ8DjJr1r1H7WV/6UfUHHmF+a5k?=
 =?us-ascii?Q?ixkiHrLm4WY5KojA4WfLo0hqfrQi5g6g6YF+aWbjD0rZaKdTyTeY+9hhewCz?=
 =?us-ascii?Q?1A7YfR6qt/kElhiJ7SGm9CXzGP6c1jBiK8ChiUiwMPnr+NW8RWbrXWxTDgzH?=
 =?us-ascii?Q?GQ44KzhuvkAJee7rrCC+hcoGG4Jt2sFL6XXPh5h38R3/PexZJSf0JHzq0B+H?=
 =?us-ascii?Q?CdnJ2+pZJR6F+FrICFYVSoKaUuJylfeKjQn1GYQfOQMlX5+4ExFNF1vj7YbH?=
 =?us-ascii?Q?gMMnx+KS2jjklhoArKwjvPyckKMnuEjASgW3rQhnrSkQDCdaZnxv0wPy4Jjy?=
 =?us-ascii?Q?5pKaSzPJiYnzGEv77ZQYINrVV9NYX2HPyEzoAZMfDGc2/lU+OXa6?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 024bc64d-86d4-444c-7c20-08df51ab4db2
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:07:09.6953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1OPGeJEgDuk1FGq6wTmzaU37bf1lREwdusSoQSwAo8ToMBDQX21hsJIcArRKg+Cqco5BCT06WUIBsk8NLr8Ftd5NLPm/nGcbxckVHEmyMjzg17rG+gWG/3RBnciR2lRb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0498

From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

The StarFive JHB100 SoC has a hardware heartbeat generator that drives a
single LED with a programmable pulse width and period. This series adds
the devicetree binding and the LED class driver for it.

The generator can only blink. Holding the LED permanently on is only
possible by muxing the pin to GPIO, which is outside of this block. The
driver therefore registers an LED with a maximum brightness of 1, where
1 runs the heartbeat with the last applied timing and 0 stops it, and
implements blink_set() with the hardware timing.

The hardware uses the programmed period only while it sees bus activity
from the CPUs, and a second, longer "abnormal" period otherwise. The
driver does not touch the abnormal period.

The JHB100 device tree and the clock/reset provider of this block are
not in mainline yet, so this series has no DTS change. The node will be
added together with the SoC device tree.

The series was tested on the JHB100 EVB1 board on top of mainline, with
the JHB100 device tree and the clock/reset support it needs added
locally, as those are not upstream yet. The timer trigger was exercised
with different delay_on/delay_off values, and the brightness was set to
0 and 1.

An AI coding assistant (Claude) was used to review the driver over
several rounds and to draft parts of the code and the changelogs. I have
reviewed and tested all of it and take responsibility for the result.

Lianfeng Ouyang (2):
  dt-bindings: leds: Add StarFive JHB100 heartbeat LED controller
  leds: Add StarFive JHB100 heartbeat LED driver

 .../bindings/leds/starfive,jhb100-leds.yaml   |  57 ++++
 MAINTAINERS                                   |   6 +
 drivers/leds/Kconfig                          |  12 +
 drivers/leds/Makefile                         |   1 +
 drivers/leds/leds-starfive-jhb100.c           | 286 ++++++++++++++++++
 5 files changed, 362 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/starfive,jhb100-leds.yaml
 create mode 100644 drivers/leds/leds-starfive-jhb100.c

-- 
2.43.0

