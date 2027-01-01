Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790398;
	b=QXe7sdTLdQanFMgVQpJsh+NzYlQlRca1d4yI5GF252z4d94y9qNtADhQfBXQRSKDn+5p
	 RwgtT7hI3ANi+tBGJKCZdSf0neNonWd1txmdnzOT8iI0SyCNsE7bQwMaC2qfjVvXy8ALJ
	 PQraDtUXheD6P8yPaBY5hY0dwXsh4iXl0IL4Z8f7wBqhvBmpsAAPXbsXH6Kt+SI9OR0eL
	 MqzoMrfvWPj/Mh3G8x8UyGwE/MNMCJHsvNT4ho12H7NvB6Y/UpGOIAgKwJ+/KnzHMqHZl
	 DT0u0DLF6Eh4xZAOMJqa9Kr2ez628rroLIfT4H1aK7tYechZCcU4P93hCYKKCvlEj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lvo9bpWQqwAUnU2UMBuizdtMzPGL72yKfZK1X8OMpGc=;
	b=dUWlFuAcPmm0RgRNRy3ysazIR38W7wk4TymHBmN8uVAu9wG7s/SweGFojUmUYf1aW/xL
	 fRuKPEow4sV1anHEQjVQasQoyS20/fQXXW172EuMiowdPVGWbRWuh+JvwNXzm7a6tBQXB
	 CCT5RlsHB9+1aMTJmaL1oGx8LNO+k0ySnDf/REFQrHxqepIJZG6Xpko1HeMJ9S4IaPjIO
	 6sxlc8dyCTuiNSx8qwFAxoHxtsKzODzxEpflPJZrdspmYiRsP9WqKQGsSrgGoNeMwnZXf
	 OBFyPoExt2t0Su1FydbHhmhBr78KozN3ZzREZQc2SR13XsyYjhrvULoBUucJlUuxekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gk1YgI/d";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127E2606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 07:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gk1YgI/d
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5c708750fso5447930e87.1
        for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 23:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790396; x=1799395196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvo9bpWQqwAUnU2UMBuizdtMzPGL72yKfZK1X8OMpGc=;
        b=gk1YgI/dgwlD9YeXFfSjKBmpQJeJ112Et+7iuCTHs9SPu4mB0O8EC64Xv+h0wa6FSN
         OJs+O8qa6DHcIE1FmZOKt8m1VIdUomPykViQaMuqjwhA28evnFDGEC8Owao8e3Puz09u
         1qffoTd5eLq966yG1vw5aaMgzog3sQoDutXkPeQkLXLHgR+utEcpYws6JbpWEkSKiqgi
         z0CRa7wqlceEMqEqsqro4T8fqyd49uP36XM3NYaXO9FUgq9a249mAtseB6VD0jZJR+w/
         zXaTCj2hBa9UuVWiLDPOiIDl5jLzP/VMasGO8hXU9mp4LgAWT+9cZ1voH3FlaOzl2V2R
         8fYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790396; x=1799395196;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvo9bpWQqwAUnU2UMBuizdtMzPGL72yKfZK1X8OMpGc=;
        b=bfyplNctkTS8WkOZjHW3KpRMT2FoIfSNk1yHx7vtuYx1RPjLAEg65JVxFflAmb/fHp
         6nCl1dvnQng8JyzXq9/bFHKWSSIay9ovJVLisOwzVHUle9j2dLlMBKie2Qnaaml2hyH8
         SAF8mtjtLGTqpPUyjlFj4ZA7wLfSaNoFpfphWF2CS/ecCmKVubnPIyX4nkhsgJIqWdgk
         CNORWnNgzE9QPbs00NxGfKhL+i9tAOCcKyoWKvfeBqjccc8ocwHo0i7dV22URaimbNhT
         v8iLEqpeIJ1CIMAe2mFcga9UqaShEcXw3J9nPtkrH0+e/Ix0UKqpNPjZT73SDCmX8vtO
         07RA==
X-Forwarded-Encrypted: i=1; AL+hErG9FQfFob6Xx/9LIvOl2E9M18OUk0ZWPL1/jdP0ZHzIiLYMarS2DLolFKLCJQSfXpzJq/YzO5XVfblx@vger.kernel.org
X-Gm-Message-State: AB4q+uHtTSWMchFs95HXOYvJ9QiRVPsyJx4IbvSL7lp+R4i8TnJm/7vi
	o3PKIDzvOE8VqGNNtN32QiXTuWcuOno2PaNLCPEt+bkJdMQ9oey1nBuK
X-Gm-Gg: AZFdTZduUcOkgZhi+B1NiW7DmQXwsrrAfBVC1DLDv8wSV7g1ItDSrWYcnDk1oHuweI3
	sqn7/oUmB5N1O6rXwuTTcO19PIcqujCQc6rfF4DfNvoVxzoqJ8NOxE1uz09yItuOZ6Z64HhYtN+
	MqaOJNLykz+6eFPXZoJjliHjZ4Stv018W989v2AigDGnzuAIckFYnhNe0pDnX6Npb5MchEbyLaQ
	hrNVAzuZdosc1C3fwj6WlQSPjZCDomIn0h0oZqikCcpaWaTKns/fP2FIIF3xyw5QOsoSznNnpHQ
	mofoQjbAY2QpGTDIp/kTbDbfMKpF1r0ETCaotzKH40ZKgcACAT55JV9TXLOXCrpmzF4aRPDX2Cx
	5mahG3CnIysaW0ybeq2KmOXsAM+2LNDiQjosN/mIbjxAV60Iq6x9CO/+ut4CVASlwPpZQjejzjo
	2RfdFIlvFu0QPhmDP+ZAwb7Qm/606zF4uTEGLf5JKicCoD8dSfodMEh7t05ZHrcNTa7Kr6ALd2Q
	kpYLXUSfOhTc+cjyIKxDjGn0JMp06XSVrBf9DkKKvbHDQ16JS3Y8D/8X1YCuPcZAjhN70lA0Qro
	gTUsAOxUGvYani5IdOaCCXNs282iS3qTCwJbGXkIlxCr4OG/4zM=
X-Received: by 2002:a05:6512:3056:b0:5c5:80b8:cf24 with SMTP id 2adb3069b0e04-5c5a3d2f9cdmr6220824e87.44.1798790396015;
        Thu, 31 Dec 2026 23:59:56 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:59:55 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org
Subject: [PATCH] leds: rgb: leds-qcom-lpg: fail probe on subtype read error
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.338-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LPG channel subtype selects its register layout and PWM resolution.
A failed SPMI read currently leaves a zero subtype, so probe can use
the wrong layout or resolution.

Return an error if any channel subtype cannot be read, before channels
are registered.

AI helped review and draft the changes. QEMU/KUnit injected a regmap
read error, without physical SPMI.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and QRB5165 RB5 DTB; QEMU/KUnit synthetic
regmap failure before channel parse. No physical SPMI test.

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 98e39e03b9a1..e3aae8b63289 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1476,7 +1476,7 @@ static int lpg_init_channels(struct lpg *lpg)
 {
 	const struct lpg_data *data = lpg->data;
 	struct lpg_channel *chan;
-	int i;
+	int i, ret;
 
 	for (i = 0; i < data->num_channels; i++) {
 		chan = &lpg->channels[i];
@@ -1487,7 +1487,11 @@ static int lpg_init_channels(struct lpg *lpg)
 		chan->lut_mask = BIT(i);
 		chan->sdam_offset = data->channels[i].sdam_offset;
 
-		regmap_read(lpg->map, chan->base + LPG_SUBTYPE_REG, &chan->subtype);
+		ret = regmap_read(lpg->map, chan->base + LPG_SUBTYPE_REG,
+				  &chan->subtype);
+		if (ret)
+			return dev_err_probe(lpg->dev, ret,
+					     "failed to read channel %d subtype\n", i);
 	}
 
 	return 0;

