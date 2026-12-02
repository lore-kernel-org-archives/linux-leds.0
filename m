Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235017;
	b=0v1tMxaNOM4hki+vVQlGtgBxvZhEc8IdWCErVmtVj6iMtv9NKasGeR1mFTr0Px9E6cW/
	 8yNyX8gTda2rL0B/vu4G+MfHJRMnytZQZbkRdS8KncNBqZyfIXs7GuHxyMty61dU0a/vM
	 /Oemg99+GHx0EGzWP0z5Dx4ZA+C84lFdi+r+8ZcahakbMf0J5ko4pzcYz7ry282zlAqlZ
	 lhUpaDac9jvWIIAu34oIoB47zTSWlF1Kl9p19MnYknNwLg1d8EBvSAo5JuZFVf0+KBBjI
	 6Nr992frFGze+DK9sogKF/h8wcSNlCYEHJY80BDpaNJwDLwt4nMNR711OMIluoy8+KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tginui6AeMXEOV66s0J9zGn6fxUqyEyPWVDJ5feKzzY=;
	b=qcBRhWpdl53sTxyz61/BXEO45dYkvTOdg1oLQ0E/A8eWm+gZF5nIy0IXUbnHpzz0j35i
	 gP2Zu86vBfbdNz+PP3QTcHEjAVbwoPMpZ21wbuJDBCZ2Mc7omm6NDPIbp6Is8MteR61s7
	 qItGN6vboe3POu0u9aR8GuH18FWsEE+YQsDy+EzYoNRedqNmQ0bJ9jpAHe0yI7tBiIA85
	 f42w1jcUWhmJRgJWoaDpj6I63II8/LOChCm2g3ulNt0o+0oWAw/R/WuRyeRji5jKIsVsI
	 TUPD8ZrqgrwrGWt0at+oWSRu/yRTEVftaVU1NcaI20bwPDLJHRmivso8JoJOMEkFT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLzaQ9gb;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566C6606A680
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 18:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566C6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLzaQ9gb
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso3582893c88.0
        for <linux-leds@vger.kernel.org>; Wed, 02 Dec 2026 10:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235016; x=1796839816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tginui6AeMXEOV66s0J9zGn6fxUqyEyPWVDJ5feKzzY=;
        b=bLzaQ9gbxS0qz785D7PMs6s+N8lzxmBqTexmlgaJQDHNhXCubj8s/nnWmHYAyYdemC
         +KE789DaHELg+IH4KnTilwVFLZjfKcxoqh5eHKjeSBg8og2yaOsz3pj2EWDa252af57J
         8nu8jJkn1LWy/UOCxCKq4xWQDSYkChF80i7FI9ONa8uCUVEhBQeqaZO9vxOeYayaoPgB
         HAtuJHmVnbYncY5Z30kksMBzew7sNLrKMTVsl0R8vnt1yGDAJOZxe3R12flSV1ufWd8u
         nJWTdDbAJCOhg1O52YlSiHfNC3FFRdrfAWKBvPPA/C6nfuuebl+Zwi9jRaUcdlp4z8d6
         lIjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235016; x=1796839816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tginui6AeMXEOV66s0J9zGn6fxUqyEyPWVDJ5feKzzY=;
        b=TL8gl3nazDZ6TMJuPkLmw3TC1ByAqgaEoaV+67cy6N7y+n372wuDQYQ9rjY/Fm1eLv
         qW8gUujsntFAQZUc2rxcU1x5AlNW8uMpR8gQS/ZF5CZhgiXGwFpmkJUbSlxQwPYINveD
         zqW6xhNzw1vzr1BVl5yk8se0PqHZBvlwA1BB4yed+IjNRBgOLu+mEaNI7MWdzShSaW9R
         ihetvAt6PPXuvA36QxYVetgi/pbkbWDP1SMZMWXsgWLAYq75DkuzREBCBHWQA2Sj+z7f
         7AkFuTaVJehNwXcCp3Hqp7oKz3jNYIrEPdVgaZ2mYSPS+DpaYB5p59xjZiCPbA7j2QXU
         Fq+w==
X-Forwarded-Encrypted: i=1; AL+hErEftsUg9v8yqWyYsU2V/bg6l9qxS66acxdycDmo3KUY0FJ7gxfDc2BS1htEz9MaY+Kb9jV4KuLtT0ia@vger.kernel.org
X-Gm-Message-State: APuU4Z8NAchiBbvhG62KaerLqLEfh0r9Z4xWLkZY29v45SXl+r8HWQuc
	+gDintWYt/t82Ittw23R2epwRWeF3ZV+p/gmUxlrkM45qGE+No5D9LXIPdqBzQ==
X-Gm-Gg: AZFdTZe2M859xhts0ZBIDOMrttxHpuXFZssYE/f4uk1WRPY3qcLSgfD2rBSAZfHIif8
	TosuIpxOyuV8e8CQQRpXtS5zcTcl0/lk1q0jtE4y//x7doBSfUru/m0XLAJVB7Jb7fAxf+2CvrU
	G//2bv+Ed52vmQ9J0EgsP6lRLU1IzUe3Zckm+LnhNyougTWoKADPFA1cy9Nk45rH2eoIy87ZPyn
	1oFjssn5WrsZVuvb7jyNIQ9u0S6dJFfWSWfn5SV2PNSoROpFrbZoQd0z6zm7JEWubWxv1L5iwup
	EkjJv/s/mSLzGjLWUzurnmNOxRDtTci3BStX4YrXpnY6QlShPeaVw+o0ZOctfgmDmpuTQf4zE5+
	3b7sxhKt8C5EVOS6jka63SDtAN/rZi4dGciTSUc1imPht8D+vZ2EyNHHyxXnsNU3T/bLFqtlV0C
	A9qPmVbrVK9lws7k9a3KD78fbWSouX6SF13iuTtxk8dSXNdQSi9h0NGLQfau57A6b5IkPaNyOPc
	Xf1fA+MG2HKtEnnIam1mHto5hMsW4ng3fjXm5umzCPMlrML+yHfy1sckKcWPNmz4nvGShgvXI1h
	RhaW1klv59uHEMcZGqQQdSji4tFfObMm1ma31qQ9G6eMqMM=
X-Received: by 2002:a05:7022:3f01:b0:160:90a3:ca8c with SMTP id a92af1059eb24-1b55689f73amr46593357c88.7.1796235016169;
        Wed, 02 Dec 2026 10:10:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm91695179c88.4.2026.12.02.10.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:10:15 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] leds: rt4505: Put the child node reference
Date: Thu,  3 Dec 2026 01:10:10 +0700
Message-Id: <20261202181010.3742460-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rt4505_probe() gets the LED child node with device_get_next_child_node(),
which returns it with its reference count raised. The driver never calls
fwnode_handle_put() on it, so the reference is leaked on every probe
return after that point, on success as well as on error.

The v4l2 flash sub-device takes its own reference on the node, so probe
only needs its reference until it returns. Declare the node with
__free(fwnode_handle) to drop it then.

Fixes: d9dfac5419d0 ("leds: rt4505: Add support for Richtek RT4505 flash LED controller")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Use __free(fwnode_handle) on the child node instead of a devm action (Lee Jones).

v1: https://lore.kernel.org/r/20261125130318.2590336-1-congnt264@gmail.com
---
 drivers/leds/flash/leds-rt4505.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/flash/leds-rt4505.c b/drivers/leds/flash/leds-rt4505.c
index 6a47760645f1..111cf80cc937 100644
--- a/drivers/leds/flash/leds-rt4505.c
+++ b/drivers/leds/flash/leds-rt4505.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
 #include <linux/led-class-flash.h>
@@ -341,7 +342,7 @@ static void rt4505_init_flash_properties(struct rt4505_priv *priv,
 static int rt4505_probe(struct i2c_client *client)
 {
 	struct rt4505_priv *priv;
-	struct fwnode_handle *child;
+	struct fwnode_handle *child __free(fwnode_handle) = NULL;
 	struct led_init_data init_data = {};
 	struct v4l2_flash_config v4l2_config = {};
 	int ret;
-- 
2.25.1

