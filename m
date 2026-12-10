Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921734;
	b=WTD9N/qPGOqrQrvH/kuKNH7S+uBLcwbRpeTkSM2NmSgxPWgdlURgTflqMHZio1XaT+5r
	 jG3Hqw55dDVN+JI27CfqMVwCL++tCebFMX7YPMCPlxGQNMeotYA5muGxL3s9G0MIF2HBC
	 IpBzhNSOLFsWAElEeQOYBuzMNM/WC8QX/pxB/0KlEDbe/t349LrSfki4/y8goZLFaIzJG
	 CVSmg9pS8+FcA8SAJaRbb8azaiAG4YWCJ0GqOrCvkvjGXSegmTUw2MWhFNlqeTZAz2SOH
	 JTNQ7yXBvfKrdDFDa5pFpjEPUqddqbF4+EnSuecs+v0J2Vx0AAzDiu2EOnYU0U8HiIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921734;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=N559qP37dkUFnWdstvHCWGFew14YZlw4MQeVuQUoFPI=;
	b=VsM42wJpMTTNIgjK5edFWCvWle6cdHBqapRfeFr0hAP7hnGaS5hnz8anSjxE/b1rFj8F
	 kImsMvc7b8muSvM3ptIL46CUnrZ/vtSZ4qyouWBDc6YGsJ5Jb3ilSAMBJ0xVEixUq7cNX
	 vEguIatKUQt+crlSIvGO1fvTEwMQd/Jo9J9BF/wVzczFPX2B6HqacBvxXsn3M3up7dBte
	 CsjCBYP7vBT1wZJkHOApnNerE2A+sMjGz8IWDCFdz0GuyjlR6VxaXpH/yQp13CLXZlOLi
	 jgA2X5OKmGZ6VfL5OvPYYR8TUPFIptdtI9JATbfv/p7lqFljLDMj+xYwHCUcjPhLsUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rddykLGI;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24790606A325;
	Thu, 10 Dec 2026 16:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24790606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=rddykLGI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D0B921A1A1C;
	Thu, 10 Dec 2026 16:55:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9E8DE60861;
	Thu, 10 Dec 2026 16:55:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 720CC11ED1318;
	Thu, 10 Dec 2026 17:55:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921730; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=N559qP37dkUFnWdstvHCWGFew14YZlw4MQeVuQUoFPI=;
	b=rddykLGIkIoKMFbocDXwd3sO9m7Sl16Mt4jlvh+pNGJaA7dci7qOS8LeBGKEmoXvwBWj0R
	D9oiQzuREA26wMYUJvahydXNDyrrEzpFcOzpIqd/zAeWJuot7cZdE4n+RcixQeW6cZGQti
	3xJRlefdQ9yUBDSWyRHRgdlseCiL/B59Bfif9qtaPN5ApPBivjqR7V3YBUlhHjWI9sY/in
	WueCdvIAR+L8LBIY0qQAXtfRDU8LJ0JgSO0j9L0P/mywgZiXGnNBDAnplY0IuTXK8H7+gE
	fVpBXQJywYM7F6VSo5cX14lpjMD05zg9304bFQJ3BZLrVkgbs6GtF4yII3JCeA==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Thu, 10 Dec 2026 17:55:05 +0100
Subject: [PATCH net-next 2/4] leds: trigger: netdev: flush pending sw work
 before calling hw_control_set()
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lan9303-leds-feature-v1-2-9919377d2b93@bootlin.com>
References: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
In-Reply-To: <20261210-lan9303-leds-feature-v1-0-9919377d2b93@bootlin.com>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 Woojung Huh <woojung.huh@microchip.com>, UNGLinuxDriver@microchip.com
Cc: Maxime Chevalier <maxime.chevallier@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Pascal Eberhard <pascal.eberhard@se.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, 
 "Paul Louvel (Schneider Eletric)" <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796921716; l=1146;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=aZ6NDmAS6lWaqXr87aeKJHXHUa7etSL0zkc4HVYuS4Q=;
 b=3gVsKprZQJlINNwLTfa/Z44wuXDnOVdbYafQFOcablOpkEbeSY+0+05eEfhg6H+IRYIzm8+vP
 w4JSbvrr28EA0skr9Yj2f6+JgMXS9Ey2WMTWQHZBQ2PklFGhFny07zd
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

Before an LED was offloaded to hardware, it might have controlled via
software and scheduled a brigthness work.
If a driver use the same bit for enabling hardware offload or gpio for
software control, it might execute just after hw_control_set() has been
called, and erase the setting.

Disable software blink and flush any remaining work before calling
hw_control_set().

Signed-off-by: Paul Louvel (Schneider Electric) <paul.louvel@bootlin.com>
---
 drivers/leds/trigger/ledtrig-netdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/trigger/ledtrig-netdev.c b/drivers/leds/trigger/ledtrig-netdev.c
index 870b374fd9c4..21543303a715 100644
--- a/drivers/leds/trigger/ledtrig-netdev.c
+++ b/drivers/leds/trigger/ledtrig-netdev.c
@@ -88,6 +88,8 @@ static void set_baseline_state(struct led_netdev_data *trigger_data)
 
 	/* Already validated, hw control is possible with the requested mode */
 	if (trigger_data->hw_control) {
+		led_stop_software_blink(led_cdev);
+		flush_work(&led_cdev->set_brightness_work);
 		led_cdev->hw_control_set(led_cdev, trigger_data->mode);
 
 		return;

-- 
2.56.1

