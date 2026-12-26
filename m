Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285536;
	b=R8LMIotnfxiVdJs67KLrhAcbLo1ODQm7ip2jt1ityDPCpBL1/90vujjW6wXdaqPCYWZy
	 XOL7ugTPJD969ARdkE2kpj8pYNQeDxXvtuhkqRBIzpc6mG7dBZIBjUjdE9EWqgOxn2Odd
	 xyA0mF4LUNkIZmgnMcXgRm7rj5DvV4cEzxyGMM9D5f7k7yR1YkB+V6x+wTwyXtjPQGS1Z
	 Vlgs/v7qzsBAf1CZbHhyQtK2q7o1I10ApDQ1oAo5FK5aCCDpsENrxsUHaP1wmYyT0s7xe
	 KABT1OHb2Ej3I++Gw0fRHE9Ms7SvXimgBof8j227XoCR9TvxbnDEBdZjqZeI+cpJLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=R5rcFhyPKBhTuMr+vRHD5in3d/QQNrVz4aOfwljdZ1g=;
	b=PH1sG5791SF8c+D5Z7T4jkp/Ji6/4YNQATpM3Hewr4oZP+92Kuovy9vj1HZd0RIIq0QG
	 kik+f7RrVULXGn5Srj8rR3qA7BsnKPdk0dYTFS03vd8DFhh3KuKahxdlDWplbDVVHsnG5
	 owtzHzkm3xzsMLXVsWyPWuzmUzy00BAt/c4EDFRSoycQt5yFQiI9qXv993OKnZ1vMU7ZA
	 rlr8awe4jC2mOIg04RFbqvivaWfluw8GN8JH9r02dy+D8TOdSjL7Z0uTah1CaqjOGioIy
	 3vX62+hs5DFlvMdDZ9KkyiyV8LpDdlJ4YgquLINOirmMTS5zh2ZJm2mls59FfPrBcrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SX0ZBK7c;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95142606A329;
	Sat, 26 Dec 2026 11:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95142606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=SX0ZBK7c
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 2EFACE83A7C;
	Sat, 26 Dec 2026 12:45:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798285528;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R5rcFhyPKBhTuMr+vRHD5in3d/QQNrVz4aOfwljdZ1g=;
	b=SX0ZBK7cS8VY/rTsaKYATdrTZ3TrbZyloRT8q36gbFiQZEuiyFP8QDyMMueYwEL5xJ1Der
	jg7w2VLU/RMMIM1nB2AL8np8GLLHYE9zIlkDC4YQJlYTc0YJRvSPmjL7Qst8ENvJb2PmQp
	N2SBJ+7Tts+8e3yvZeJHDl2fDf+9j5/Tu21+NMBj/Avcx3/NoZcVueOmIb7E1g40iZ8pVj
	zqeCkxYLqa7DrAxCrVOjzXA3gC4rFBY5Tdi2AoorhwkE8Sc6qpyHKc6r9pzIWvX3fWidij
	9TZ1XvMbryRpbl63TjP2cjC9QGQjhLqfIzVXFU/VKrBNrhFUyeQpFlbGkxrNPw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id GFuLfZFFXGHG; Sat, 26 Dec 2026 12:45:28 +0100 (CET)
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
Subject: [PATCH v2 3/3] leds: bcm6328, bcm6358: Remove the registration debug message
Date: Sat, 26 Dec 2026 12:45:08 +0100
Message-ID: <20261226114508.3971356-4-github@szelinsky.de>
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

The debug message prints cdev.name. Since the drivers register with
devm_led_classdev_register_ext(), they no longer set cdev.name, so the
message says "registered LED (null)" for every LED.

The LED core prints a similar debug message for the same device after
it registers the LED. The commit
"leds: class: Fix the LED name in the debug message after registering"
makes it show the right name. Remove the message instead of fixing it.

Fixes: e4e912a349b2 ("leds: bcm6328, bcm6358: use struct led_init_data when registering")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/leds/leds-bcm6328.c | 2 --
 drivers/leds/leds-bcm6358.c | 2 --
 2 files changed, 4 deletions(-)

diff --git a/drivers/leds/leds-bcm6328.c b/drivers/leds/leds-bcm6328.c
index 592bbf4b7e35..5d586a7301bd 100644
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
index 51fcff2a64fd..c91b8147284e 100644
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

