Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285535;
	b=Do8uabiWsEEPoyZVtBVkBKbC2VVa7O01upd/4Fjvo1JwSAqXOtri0X/jYS/N7+LHNYZ4
	 ml3Ob1rOOWa9dS6O6AI3jzwINTUhw2hCPUsxQhU1Q7otlBmDGviYT/XWHh7mE+RgneFZV
	 Nn1pv3LiiWMYRMGA0MfgCWWNtt50eBEqL2jtCg942ScwLchxdxEV35FvKtrJcYJ64X4+x
	 b02dOLg0vwKldJ0Bv5qZSS6IKj0TOj/8ykfpxHVeGXgGEpq4D8ShHEHp8RuQPHDSMvPoz
	 tkLqV5HKZFgy+Set6KniB7UDC2vidGBJ/fy9/hK+GQllaPdgKVt2AuMlMu/K2xnkC1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=3MKRlMeIiI4PyLT8eORkPO8V6nBBFZMj1T7A7HuG7dE=;
	b=0tDfodsu07m4+TRChDO5Eud9R0luh4FyKIqrgwvNn6HrKA4ou07En5Pj0nLVPsxxEKnc
	 h/gmr3GmIxAh7P1HhyNYZb4nSf6eCyYQy329SH6M85VDJbEcMLFDqZVxSPiLxY0//thYO
	 Z9mlI8aLqaEN5UaCiGneehxqkTU+FtqegIjQXXEoMp2DC1U4olgpgDib6W2hp8Anqj8Il
	 R0xEWgL+AOycrMIFRGXR2oBSs+SFOTh+T3C/Z3X+JoLZW0pXhddsfQb6maCu8ANXaxR1b
	 LY656dIO2Kb8Er8K1ktyoxm99+rCTvg9fyzkEXG4kLx/1j5mBjmi/JMBOHLT/s1rbAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=CTTTQYSz;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AF2606A320;
	Sat, 26 Dec 2026 11:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AF2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=CTTTQYSz
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 98384E83A78;
	Sat, 26 Dec 2026 12:45:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798285527;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3MKRlMeIiI4PyLT8eORkPO8V6nBBFZMj1T7A7HuG7dE=;
	b=CTTTQYSzrjVsJkfmR1LqQ1L7+H7f+8GsjiY8wrOifEN9BMdkeZCM0yynG0o86kgeFw4EXy
	5z0HLL2qu5nAGc33vXBfFHqzghRzOR4YHV7cI2KJvqHZ2/GlKusFf8KRKNDmrLbr4f3pOJ
	4Zf297w3zOTQspgX2V0Q8zZXvRBDIA5JHuHWkCPL5+EeRuLygColE27Ter02vHBFO6C0YO
	NXE2NpWLZJgROZ8gXSQ4Um+n+r8uCxrf7u/ksMFdPD26Asnijmv5lDEMy5Y/nvv2S+9Z13
	r5jCriiJeK8UNMHq32ANkLAIGI5yOC3WYvu2muPw6sBw+Cn8GLDsLlBVx44iAw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id Y43g-BqYbqlk; Sat, 26 Dec 2026 12:45:27 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 12:45:27 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] leds: syscon: Remove the probe message
Date: Sat, 26 Dec 2026 12:45:07 +0100
Message-ID: <20261226114508.3971356-3-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226114508.3971356-1-github@szelinsky.de>
References: <20261226114508.3971356-1-github@szelinsky.de>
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

The probe message prints cdev.name. Since the driver registers with
devm_led_classdev_register_ext(), it no longer sets cdev.name, so the
message says "registered LED (null)" for every LED.

The LED core prints a debug message with the LED name for the same
device after it registers the LED. The commit
"leds: class: Fix the LED name in the debug message after registering"
makes it show the right name. Remove the driver message instead of
fixing it. As the core message is a debug message, the boot log no
longer shows a line for each LED.

Fixes: 006631969880 ("leds: syscon: use struct led_init_data when registering")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/leds/leds-syscon.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/leds/leds-syscon.c b/drivers/leds/leds-syscon.c
index 741850f35f19..07b44f9a95ac 100644
--- a/drivers/leds/leds-syscon.c
+++ b/drivers/leds/leds-syscon.c
@@ -115,7 +115,6 @@ static int syscon_led_probe(struct platform_device *pdev)
 		return ret;
 
 	platform_set_drvdata(pdev, sled);
-	dev_info(dev, "registered LED %s\n", sled->cdev.name);
 
 	return 0;
 }
-- 
2.43.0

