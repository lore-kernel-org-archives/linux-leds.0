Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285535;
	b=za1in0G32H+GvaugJ/w/9IU5y924TQYJZ6ONCtcgpA5u7CB3KznYKJWbymw8PSgD8wzz
	 eOfG22/YQfWIF3bKTVwrAmULRhJ9CzBN1g279gfZzeWWUP9lXdPwervkGWn7BrP+5wN45
	 4iHADrwycqN58UXLsnA5UtdX2ddREbcBpAbZf+BnQkm2lZjpRbK3fgk2fR1dkhG/XoOB6
	 vqhc0duWFltVxi+/Kr+f/GgDHpTB7aiq3A/4Jt6HL9N0eoO7pE/q2Nv9MK2JfMgHgYkcf
	 NrNB7UM7iGMtcVK6IOpLTjD1bydQc6Ugr3NKEpzO72Wpp2hlsHuT8EBhUnFhKZMyCSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=zpI77NHTdeEsXPMq7TDeXSkm2FK5w0IdrCL/9v4h+CM=;
	b=DLi+vnnk/q6fJj0s6jmar23jN+5XpldWRDxedT3IR9+12TAKaunizvrcXXDlz9JCpwx+
	 BUS0Twa9nAFN4iFwc3unLFQGUKVNhjZouxiZNTC5jRuV85S+r5sk/dnsuSByEvQQP90jh
	 eqEEnRrroBRMMju/sXxGc9EamAGMQCvce1fAhrSgXYMB/HAUvgIqZtgo5n3PSdv5UQNXF
	 ThtN79HBriN2mmTj34bjeNuL2HywsbzAGmbWoTuqA0j8Es0/Inj8sf8NpO+ht3ITGI/Jc
	 y8WdIQ9D4ugg9w6BpRp9AKZn4Jy+tXSnt4l39U+ObhML/U7KFtopkU2Xth5G39rccdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=BgAMW3yV;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9CA606A31F;
	Sat, 26 Dec 2026 11:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=BgAMW3yV
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 12151E83940;
	Sat, 26 Dec 2026 12:45:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798285527;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zpI77NHTdeEsXPMq7TDeXSkm2FK5w0IdrCL/9v4h+CM=;
	b=BgAMW3yVi+fk85cfrcZdYmMeKwTsQdnjmIoOosqdZG7P76MlSdIAxMAPY9iOHbHDgBEU0w
	irB3BqwmEDcN9ZbRQzzFmojOAfENEPEUpvHcWSYr1bYvcUUsZv9umGtBx8xB7AUGnQHNz3
	9ChLTSYEQ6vFyuqIWrJnPwA4yjpPmg0peloGMlqQlHdDxLmQYujOOxpEY2hm6TtfjsK3h6
	djizYSn8ABNzqVuzRpVuDMIDEI70LwH/uZOwyH/SZ0yhr4YmYIdOgckCJGVYnHdeJrI4jC
	s/+RoaY5sVzluNF5vcVkZtizTPssNPkzug461JZEthFl5j9JrWN0/N7DEmX7Tw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id wwx-WvmTNzcf; Sat, 26 Dec 2026 12:45:27 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 12:45:26 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] leds: class: Fix the LED name in the debug message after registering
Date: Sat, 26 Dec 2026 12:45:06 +0100
Message-ID: <20261226114508.3971356-2-github@szelinsky.de>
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

When a driver passes init_data, led_classdev_init() builds the LED
name in a local buffer and does not set led_cdev->name. Drivers that
use init_data usually leave it unset. The debug message at the end of
led_classdev_add() still prints led_cdev->name, so it says
"Registered led device: (null)".

Print the name of the LED device instead.

Fixes: bb4e9af0348d ("leds: core: Add support for composing LED class device names")
Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 drivers/leds/led-class.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
index 7577f0b682e3..95b8b97eec68 100644
--- a/drivers/leds/led-class.c
+++ b/drivers/leds/led-class.c
@@ -648,7 +648,8 @@ int led_classdev_add(struct led_classdev *led_cdev, struct led_init_data *init_d
 
 	mutex_unlock(&led_cdev->led_access);
 
-	dev_dbg(led_cdev->dev->parent, "Registered led device: %s\n", led_cdev->name);
+	dev_dbg(led_cdev->dev->parent, "Registered led device: %s\n",
+		dev_name(led_cdev->dev));
 
 	return 0;
 }
-- 
2.43.0

