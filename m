Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428615;
	b=ZPPl2cIFN27cyMLAZrBrUrEEV25YiD8UMRGGVup3wu9bBOyw9q8MOyVcYPLkaNDOwPOb
	 zQB50CQ+jH9ZfCjMTFZvz/9dzm+2IQGwPePg/Fw6mVLV6MbP15HcZpvWjFaIvIxnDp8g/
	 TQiE3cP71U+p/QZ1ym51vBXONTv230jZy8ZWiSbF6P529+bavU5SrL1ZtFGHQSmo3zhxp
	 4oYdaB1q2xwRuUkCASSIlKgzbAqZSUAG/QrVa+ahu1Cmp3K9FYGIC265yK9PRokZrI5Yv
	 29k6tS9WwG+JvdbO2YKHv0Qd/gG4d2pbadh1LXkb4bAQP4Hz8XFbGqsqyrrXHYSXF5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428615;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=anUHLrar3fucyEhJnMR7ubABsXfThJSWv6I8JmAh6M4=;
	b=IgzWfNvKD4TOFOMcQdqleCazuAZBRg8KJ0u5whFpSkJY4lcQSjBtJ5xtgnXjE9lydKha
	 r/HFdCO+eeGCNm2+aDWnpVTBWawIdXO0RJmIAHq1zDIARrrkoTBNYex4pSURI4Zl3vSeT
	 CzmSZ03owCZdWCA32mjskqKA+mneUBqqdqmSbn55SHLK7QWooRgfoKb2+wLJvIz+eeNeg
	 mf0kJrAOI/6RyeXaMPtT5i3GzWV+nKAQ/iIx8SuXnIu0fGNF+Yy3G0J9NBAW7KopeNv6f
	 AoNDBYY1I46IHOJZzKpYG9kCrdUACi3kJLV1gttQGu36mbF955trQTEBHXtPrAtfguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qR5H+kl3;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E418606A31D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 13:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E418606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qR5H+kl3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428612; x=1797687812;
	bh=anUHLrar3fucyEhJnMR7ubABsXfThJSWv6I8JmAh6M4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qR5H+kl3jOKrdeM/dGOQbmhkHS/x6vGzJjZUU9C4qTXOEBoqz2GlE3ed2BVVw2RuJ
	 dMk9Xa/a4mzQE6CQNqG2uAV+M2vQkOl6Wwv2Xg2afGPGQimakGGGnfZ771Xt87LCWM
	 YIfMMYj3oPAXL9Y9eTO5mql9IhO+eG6ptQgUAi/uxjFWOQYHV6piUJHFIZj0HIqU1h
	 KZ0SjybfYIfwDlE2jpf23IT6lZII97i4cC0OMzXRtDCeOB6hDuLNzLmRGZX0MpWXrV
	 8p2O18harZtpE0CFlqx0mI4AktpqA8UsVt19bwU00N0MUPPd+I8EnKDePEImNB0rKQ
	 ToeeCITyn3wMg==
Date: Wed, 16 Dec 2026 13:43:29 +0000
To: Alexander Sverdlin <alexander.sverdlin@siemens.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, "linux-leds@vger.kernel.org" <linux-leds@vger.kernel.org>
Subject: [PATCH] leds: lp8864: release the child device node on every probe path
Message-ID: <ol8tQzWgAoSVv9t-hs2TqwCPIbsGn2EwrNUg5RJzn8HZGgQ1zlvi9rUV-r6_ZM3kvf8ypSE2dfEpHWZ4wRUa23haCLY10cXokCIVgJPy05I=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: bdf7c6b7cbcee6ecb5f2823b9e37310259ae8fb6
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

of_get_next_available_child() returns an owned reference. The LP8864
probe passes the child's firmware node to LED registration but never
releases the reference, including when a later step defers probe.

Use a scoped device node pointer so every exit after the lookup drops
the reference. An x86_64 KUnit reproducer calls lp8864_probe() with an
unregistered vled supplier: the child reference count rises from 3 to
4 before this change and stays at 3 afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: e14d879292b0 ("leds: lp8864: Add support for Texas Instruments LP886=
4, LP8864S, LP8866 LED-backlights")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/leds/leds-lp8864.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/leds-lp8864.c b/drivers/leds/leds-lp8864.c
index db81fe3b19a3bdba1c10bc0817867a58a4e1ee17..cf1957c4c9179c52b3c0e2c301f=
5446905fd4d83 100644
--- a/drivers/leds/leds-lp8864.c
+++ b/drivers/leds/leds-lp8864.c
@@ -7,6 +7,7 @@
  * Based on LP8860 driver by Dan Murphy <dmurphy@ti.com>
  */
=20
+#include <linux/cleanup.h>
 #include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
@@ -210,7 +211,7 @@ static int lp8864_probe(struct i2c_client *client)
 =09int ret;
 =09struct lp8864_led *led;
 =09struct device_node *np =3D dev_of_node(&client->dev);
-=09struct device_node *child_node;
+=09struct device_node *child_node __free(device_node) =3D NULL;
 =09struct led_init_data init_data =3D {};
 =09struct gpio_desc *enable_gpio;
=20

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


