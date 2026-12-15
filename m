Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330633;
	b=CGXzwjbZ8U0ycjmQHDnn/ZKWwat5Wj5AMdpjjEawuEQbUPsKzgoQGZTHkKDePMieeSw5
	 p5Ccepf2rY0YPS2QZsLdAWrxoVjB19nldR/tyeFSojmjvRCudg77NuLC5HQV5vle+NSNr
	 HayYWvx/rzURtQOG+v30PCPNeke8iX6hec/AaM3WrgAvqoU8CMK1tdrgUcEp2Orq2DPqJ
	 1zpMIjSbuOF9CXkzyGtThWepUarSoSszjXf1wimCxkPaXfDSWPb2hMcaahHmDYqrjNjys
	 Qg64afNF6LoDNr1SAcN4Z5lEBl5cnw9J2GZTf+/4vCiCZaHzQhQnsQQc8EGo5HVGoDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Ju9Mi8b8NQ25aV4ojJcwThRKJs0njryBqmYYlMkTU5k=;
	b=4Y9I1pre5g9+kJLxipRMe4+nBcsGzPej5IPMqy8AxQeOuIvMKKBIZZlMvU7H3MiLYZLY
	 1pQ9ICQXQNyVey5NWcCateFheQxnpI7wBG5TOrW3p+YObt8dGcznDccM2StBBEX8Z6A7f
	 5XcaGIGCMjCADGsK/1QTJcrFd2U4wE04YwMd6+rqbAeA+SXbG5u42ExgX4cDn//+fIUfh
	 FN7sdqBqoG5ygn+AgqE2+Nn8qtUvigW5prGb1C5t52/oQ8K+aKS01/7FWGl2TCIhpAXIx
	 6ehhMBOLN+eRRyoo2QSw0+ZXkJMVsvLs52UNvQaDRnWC3vOx8Dfa7tImfj4pWzKzjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PPl5sOaw;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C16A606A326
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 10:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C16A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PPl5sOaw
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso5425155e9.2
        for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 02:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797330631; x=1797935431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ju9Mi8b8NQ25aV4ojJcwThRKJs0njryBqmYYlMkTU5k=;
        b=PPl5sOawzE9o5ZDNlBCDCkJM1ze1TJqThsQQVi3yAFxEIevsFo22MJDBBSHPy26YWF
         Tvf817lgRC5PJNKVoWQeH6jQLlGPdtmfRe3gA0Fgzlg328KaQCCbu697PVnWhoUKRQx7
         5FdM/40ZBKbcIc5e77Q0AIE+iCz8l0bZCZeKEzj8x/S5hmrLSg1ABPM3bQi+I4iuK9zx
         /819ZuRA3t4yBg7sep86VDCRswLFz1kQPsOL0/cPEwwlQUEmHjP9IjYAIPngK5/KH65X
         P2d9HECo4dpgpuN0U/uirPaiS37CqP83cygQIJRe40gE55eU7lX5wsSY5Rv9q2MM8mY9
         aDFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330631; x=1797935431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ju9Mi8b8NQ25aV4ojJcwThRKJs0njryBqmYYlMkTU5k=;
        b=qKUDlCe5S53h/gHePzBRt+3eCYCpYOQJeMFU4gMKt+EiyEStmm5x5bx1gK8E22h08s
         c+wKzTAOXlEjCoVINRjEB1aKHNaLtRYMql/mRYPr00OHXx7JIdWZVEInZSO/Fugjfp7F
         EY0tYD2Q+clyjb1a5Z+VzKFIORitwKP4nZ5f2MYY/rfRa4BmbV3xj5DFCv+fjJhjs9oV
         FAm2yVKXJaaw1l7ZjTQBKFpYp4YnvBq9BKJ+wvYtIguQFymNR7f/Uirop4Y3AASkZmaS
         3IgJEvsUxBFHCovLP7AeW9UGS3IJZ0JHaZAouMQlhULbPIWRGJLn5BDZW7IapTnj1cV+
         Albw==
X-Forwarded-Encrypted: i=1; AL+hErFh/Oi9G8wXqzdb1SntWyyhbTfhIAcmnfu84IhjGgoo77kTrAEfaXxmKsN5iiOvZR/OK2zRgBdWe9Gg@vger.kernel.org
X-Gm-Message-State: APuU4Z965jULBcOprStK4GtKASQkC4k6BP7x7+yZQGJ3dA0tIwAv4Mci
	6vb4nNKRhKnfi6zLerAc9ZFu3VzELL/YRFtufA3801GbQG6z5o+jZqg5y+uHkb7o64A=
X-Gm-Gg: AZFdTZdQcoD/2wF9+n4vgRuGuSeRYfenrN1PZqSdK/hQ+OXCIzy9UFAvf4Mkxu/VqQK
	ZoimOvuNex/nSQEL/7k/84hGzkN7SxnRfZJ58eEwBigTUlW/09ZIsJxZIdTf+cURKuYkHFzeBfO
	1xUoyKrXfe3QDY1G6Vvjxn7TnApgKmUiHogQgl4O/jybY1Zenja8gFq6kbBvG22BGw3cnxnXHMT
	vyquI+5V1tdpRnZ4zVI8SwGXyHGyQXnZtbLJyNtlKgBnt8uar4sb8+tajC3jWWrPw7G7cPB8p/z
	k7FfUEsozKSyFUglCTDfL4M97yp8an7QroSWMOCWa8L+xr4ZMdj5KdyF3hkofBdVCQw0NCoiAHW
	qtEJDrfeVJH332WG8DkdDNprd7JPEzjLMfVRlVrj6brHbljcU6a7CZ9B/AnvrKzWwAwCGOlXSj7
	fUaGby6BDvzij2p2ruumpTCUVn0NWUN3V+5Dj6M2p3ZBVbhLOtE+o/inMYXEEI465OnwMDb+CTP
	RbuKS+N4FIyu4kh6NJjew/UWG8yJgysHoDyCgIzEjEjSGScnezUQgcyfoKPuy9uERKeo22N98lr
	Y3rf0Ci8SlRkG8cVpg==
X-Received: by 2002:a05:600c:3b04:b0:4bd:8a16:c794 with SMTP id 5b1f17b1804b1-4bd8c1cec35mr29145145e9.11.1797330630979;
        Tue, 15 Dec 2026 02:30:30 -0800 (PST)
Received: from localhost ([2a0e:439:a207:0:5b26:2807:a8e6:be80])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm43274745e9.12.2026.12.15.02.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:30:30 -0800 (PST)
From: Francesco Lavra <flavra@baylibre.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Tony Lindgren <tony@atomide.com>,
	Bryan Wu <cooloney@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-leds@vger.kernel.org
Subject: [PATCH v2] leds: lp55xx: Use gpiod_set_value_cansleep() in deinit function
Date: Tue, 15 Dec 2026 11:30:29 +0100
Message-Id: <20261215103029.1884905-1-flavra@baylibre.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1263; i=flavra@baylibre.com; h=from:subject; bh=AqjAmjQXExrcIuuatHVS65awdjoCWOqZXC4Hqm1TzTw=; b=owEB7QES/pANAwAKAe3xO3POlDZfAcsmYgBrIRZLJzBo5QUfkzaFVA5pQ6+QJgJpG5NZV1+0q qhDHjs0YOWJAbMEAAEKAB0WIQSGV4VPlTvcox7DFObt8TtzzpQ2XwUCayEWSwAKCRDt8TtzzpQ2 X61yC/9+X0VUL97T8U4o2Y+I6qn/Km8185jTxwds1S0k8FBdbYA4xH6ZX0auUzXGIBDPYbz42wN gyuJFvTAawEu1QsOfZih5ASR9W8X/z5qqcYJu0xWWN5L6TSq2GGsmxgiKFxyFdBtvhdPsgShhPV 2n73XIL7lIVWNXGGWi5eum90D1jr592hWFo/Uirds8QA5xJoPPxhoMyhQo3oCBmh5C8c9B+8YdF e98yCZ0REwRdApYjnsKXHsaz/zRPRsbbnV29YoVif/amPXp3+eNfxkxUDEDijqDZXfq3cm50LLt cdjVsBG3qSqmiA/Wi+hFI49l7WRUnmM9glbLoUsczrMJE6h+NHiU9shUMVZ2038acw/f3dOJVE8 1CmfoDwyaD0gEplghByLeWV08dy4KvUzZ+yjaFn45uGcenn8CasBvP+lnbhejBp9Py3OE8Ieu22 Jb03+F/FCUmvqORNMX6lpVQpaLaj6nTow9QD6S7G7jhL5Ef4du3SoI4+/fE6G/BVAjOzM=
X-Developer-Key: i=flavra@baylibre.com; a=openpgp; fpr=8657854F953BDCA31EC314E6EDF13B73CE94365F
Content-Transfer-Encoding: 8bit

Commit 7c977019c53e ("leds: lp55xx: Use gpiod_set_value_cansleep()")
changed the lp55xx_init_device() function to avoid WARNs during LP55xx
initialization when the enable pin is connected to a GPIO chip which can
sleep (e.g. a GPIO expander). Likewise, the lp55xx_deinit_device() function
should be changed to avoid a WARN during LP55xx deinitialization.

Fixes: 30dae2f98612 ("leds: lp55xx: handle enable pin in driver")
Signed-off-by: Francesco Lavra <flavra@baylibre.com>
---
Changes from v1 (https://lore.kernel.org/linux-leds/20261210192712.1549149-1-flavra@baylibre.com/T/):
- added Fixes tag (Sashiko)

 drivers/leds/leds-lp55xx-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/leds-lp55xx-common.c b/drivers/leds/leds-lp55xx-common.c
index 8fbd7a846cbf..d8013dc2ebdc 100644
--- a/drivers/leds/leds-lp55xx-common.c
+++ b/drivers/leds/leds-lp55xx-common.c
@@ -987,7 +987,7 @@ static void lp55xx_deinit_device(struct lp55xx_chip *chip)
 	struct lp55xx_platform_data *pdata = chip->pdata;
 
 	if (pdata->enable_gpiod)
-		gpiod_set_value(pdata->enable_gpiod, 0);
+		gpiod_set_value_cansleep(pdata->enable_gpiod, 0);
 }
 
 static int lp55xx_init_device(struct lp55xx_chip *chip)
-- 
2.39.5

