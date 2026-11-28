Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902766;
	b=3KxXxSAILmFevCbLFOfLLxswIOfOPoHgvx4fl4Pv1O+uSbo9qxK/M9wJMee2R88dszUJ
	 M/5VvZGzY6GgNSaR3cqhhVWfidzfcxlliang1k+a3NbhA2pr34ssLzDNLR7AiHNn2m7/I
	 mh7wmcyFl+WpwxC+3CiEF1gialTJ7wZaJVYQgkfceN/toiWshEu1xLkL3PlEwO/M3UCRe
	 ahJjjp+zBCbG9s8ajlwF5QnCMLjMsTt1x7sev7m23Wzo2aFiY2FCpl08VkzlemRA3eLmh
	 D9QDwq9Cm+tza1H+XYZbSJso0r3YTAaSUWE9N1OBr/NOQp55BLarVs04E2SlvD60woA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kyCwWprsxqI+kysgs1z44ZjSJioJtFGXHmi1ZagaQeg=;
	b=bt6aoujpheZtWpgtvu6zSPisO/nJH2WTS1BZt2pI0UxITqgU5LX16mFZ+4QmR7lCigm8
	 nevujd4CBTVXXLOAvKpvkqgJXlbPHVCdZA8XZObZTxlOYrIO2IlK+OdupYu+GFF7IiVAd
	 zx9kS1ZCQfRJWma3yyJMi8cCBNVoxnpoZ/l47SIcaeaxUROb+YeEEevFjashvEmwg7biw
	 gjuo+Qwn2vrJm3gTDv2TFvpatoVx5h4NRqaTEjSmLyj4l+au0+yT01sHNMRqWW7i2jBEb
	 L1KlB0PhUxWn12TPDCLK13CfgOr/Bdjoebfc/WilcXU9kNIrJzcnlU6nK3quZkPsdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=IJ99si3n;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9255606A321;
	Sat, 28 Nov 2026 21:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9255606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=IJ99si3n
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 563CDE83940;
	Sat, 28 Nov 2026 22:52:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1795902763;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kyCwWprsxqI+kysgs1z44ZjSJioJtFGXHmi1ZagaQeg=;
	b=IJ99si3nwUP3fmI+hXLaDgDTGdRLTyFlhGkCjb4HIsfDFfNRh8FOhrCHHFuHJeXDTSg5w/
	vSiFALij5q3CQjMQJ9+QPSWpQRa8ufraOhw8mSlauNuJwFGDsUSZpovHf8Mj4vr3TACfSH
	JEqexsGkomBOAIF0qpsSXoWZ1wRU+33+a8zC/K9nlUfSCDX9CaH/JTZ5TYAIAQIKubxxgw
	mupbW9qO4w3R1g9tbBJxUZYZO5qYFvbZCmCRUv2gjUXpTHrEUC08fZyEhsjpzMP2qjg/zh
	lDIu9M54pq54XRXzhb9eCVQDTnFRJYkVP7jOrbV0VIBJsVo0fM5MtqdUf6xnQQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id BYOgHDnL6oDQ; Sat, 28 Nov 2026 22:52:43 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (tmo-125-100.customers.d1-online.com [80.187.125.100])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 28 Nov 2026 22:52:42 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] leds: class: Fix the LED name in the debug message after registering
Date: Sat, 28 Nov 2026 22:52:28 +0100
Message-ID: <20261128215230.66205-2-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128215230.66205-1-github@szelinsky.de>
References: <20261128215230.66205-1-github@szelinsky.de>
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

When a driver passes init_data, led_classdev_register_ext() builds the
LED name in a local buffer and does not set led_cdev->name. Drivers
that use init_data usually leave it unset. The debug message at the
end still prints led_cdev->name, so it says
"Registered led device: (null)".

Print the name of the LED device instead.

Fixes: bb4e9af0348d ("leds: core: Add support for composing LED class device names")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/leds/led-class.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
index 00be3cb96c00..23d692035150 100644
--- a/drivers/leds/led-class.c
+++ b/drivers/leds/led-class.c
@@ -586,7 +586,7 @@ int led_classdev_register_ext(struct device *parent,
 	mutex_unlock(&led_cdev->led_access);
 
 	dev_dbg(parent, "Registered led device: %s\n",
-			led_cdev->name);
+		dev_name(led_cdev->dev));
 
 	return 0;
 }
-- 
2.43.0

