Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902766;
	b=24lCNwB+twOgKfP8i/PnoCsN0nv+4nZxqhYErNcnk7oP29skdOuEEN0MbScsSukBRnKZ
	 bvim/usPgQ8b2cZvddxknlZ/iGe5JLrQQcj/MaqKc9qym2S0PvlfCGIgY22L16zcFEuqR
	 AWjjknityAN0uImU0tfYbcZ4lLQ0eVkIBstdRjKXVIi3+JkvKa5ROtBfh8QX+3MduuXYg
	 zZsdeJCl8hyqhvPqcZxz0d41u334ibHdFjEO4HUFIf+V5FH+rtCUw2C9nqq9aqVjSU0FV
	 oBBB7FGNS1OPMQ1CK/v3vRUiHL0foKDwUJQgDNQNzYqjbOi95vEo8Dx4n1kvxKdFTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=LgYMofpoZW/Aaa/U5jxjHMnPoY0vv3K0GbZJVNBq0aA=;
	b=Hhm74xbZNOeA9NyGNHKAvVqG15jY5ZRS1oxaXuLFOU1xToJZ7RW1bs9vMnethTuI5HpS
	 yViZ62i7NgRHWaZJVmupeGUeWsN89XoOo/e62cGt5MCDtfPfV+4rjvhmepIYlcHHmR586
	 Wyaso4Gb2JH0LgZOZjOAXtb/OLr/ew4bt2WemfZkAnl7I6TT8WbywMizjQPNf9nR6gNKd
	 60yAO6BkOHz5x+h4jzZQVGdS7NF4pgodL11rZIsJNl2kMhJ26gdjYob15i4l9zDuSnDLx
	 DZBYYzKZUhXYxwgHFiIzLwUMcIJ/sIJxc7p8FQ0AbDzxckNCbGQ486v2FNs/Ow8PdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=UN+ydIc3;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6485606A324;
	Sat, 28 Nov 2026 21:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6485606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=UN+ydIc3
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 54B36E83946;
	Sat, 28 Nov 2026 22:52:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1795902764;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LgYMofpoZW/Aaa/U5jxjHMnPoY0vv3K0GbZJVNBq0aA=;
	b=UN+ydIc3A01mGmoura4izTZkKrsxcI9Ps0DKXmHHt0pD0VYQbM+YlwamKpgYYU8bG9E3WN
	f+GYScvLGMtVa+b+8ht+CMsoPjy3jP4MfWAVUCjSNF93PrnVjF1yyNMnBs53pRjBSL4aOG
	b4pKiWut1BxlNFPSlGKrkLHSbOOd3Jqh1yq5SMyQJBgNFvOeHabjo+gNQI3S1JMOKFtm41
	LmHDGNCjO197//TaGnFTt21cAwVu0/U6ND6Yyee7fao9LiMA3gLzlbTOnA5jvZhRaeG/zR
	k4RmPPc1HkSGPyIhkvNFRL3m7FIFh+n1Lr/qWr97zPx9dNrne0zlsoYYr40pmg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 91fBdYsBLnku; Sat, 28 Nov 2026 22:52:44 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (tmo-125-100.customers.d1-online.com [80.187.125.100])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 28 Nov 2026 22:52:43 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] leds: bcm6328, bcm6358: Remove the registration debug message
Date: Sat, 28 Nov 2026 22:52:30 +0100
Message-ID: <20261128215230.66205-4-github@szelinsky.de>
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

The debug message prints cdev.name. Since the drivers register with
devm_led_classdev_register_ext(), they no longer set cdev.name, so the
message says "registered LED (null)" for every LED.

The LED core prints a similar debug message for the same device after
it registers the LED, and with the first patch of this series it shows
the right name. Remove the message instead of fixing it.

Fixes: e4e912a349b2 ("leds: bcm6328, bcm6358: use struct led_init_data when registering")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/leds/leds-bcm6328.c | 2 --
 drivers/leds/leds-bcm6358.c | 2 --
 2 files changed, 4 deletions(-)

diff --git a/drivers/leds/leds-bcm6328.c b/drivers/leds/leds-bcm6328.c
index 667ff31eb8fa..2d03715d3fb5 100644
--- a/drivers/leds/leds-bcm6328.c
+++ b/drivers/leds/leds-bcm6328.c
@@ -383,8 +383,6 @@ static int bcm6328_led(struct device *dev, struct device_node *nc, u32 reg,
 	if (rc < 0)
 		return rc;
 
-	dev_dbg(dev, "registered LED %s\n", led->cdev.name);
-
 	return 0;
 }
 
diff --git a/drivers/leds/leds-bcm6358.c b/drivers/leds/leds-bcm6358.c
index ab15c591386c..7876423b0d0f 100644
--- a/drivers/leds/leds-bcm6358.c
+++ b/drivers/leds/leds-bcm6358.c
@@ -138,8 +138,6 @@ static int bcm6358_led(struct device *dev, struct device_node *nc, u32 reg,
 	if (rc < 0)
 		return rc;
 
-	dev_dbg(dev, "registered LED %s\n", led->cdev.name);
-
 	return 0;
 }
 
-- 
2.43.0

