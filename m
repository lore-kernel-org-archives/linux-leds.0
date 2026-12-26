Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285535;
	b=rkf/OatxAwaEznzvnp86DKrpxU+EHZHahtImeKdFPZY07Ndl3iQrOtMNiZlq4mP2vM+x
	 07YjBAC6yZawUHihFEoVd8MtJCvTla8AOPK2PLW5MyMBluU8iV3s0tADSbaE1nRSYIPnL
	 uNXmMEJFhv24eIdAbA8nmLW20n6OFsO+ySFwa+57cGQq+BHnh31bFHtgKqk5RWpuwiNND
	 KZsbfVB/Pwx3zdBIHszoLfkGJ5hN2T7tGT8XPjsatdTd9mxtCUvYhvG8oBj2SLnkcpuZm
	 Nxdi/Nm+HOgCOOyJd7Rx+lUCnNnvd/qQ2uc4Xa971WJzQIsV3T8xKvtEq5vo7RGzDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7yp6k7rDaslSC8Nc+yMCYugyKMXnSp2luQHoF+poOtM=;
	b=SPfXeosRXzAP/nr2tQdgsyg8xTDduNZcXEcPd3lBljR0k5e9XZ3nWiSjcdFZLnsYO7vW
	 8lEH3y8G3dsGzxHUZDd/QWiQUrbDhKKgOo2uzfHbXZD63OQEmCcjZy5XrgJXR0+lbHuYI
	 5pqLaohtRB01KJc3Ajiw+/rf+YEpqduUF6YXnS3b2nRPH3G2+EnmEYPXzehyY4ZgOlHCV
	 wi2Cie8QN1z9HrSf3RJYFlzjQK3qzpWGzNwWTzc+DFlxt7kEQ6/4Fj5v883YYFpNylB00
	 tTyuYOK8P9dYpWbX/+l58TPXkt3iM8xLzVSBK0DbC3PsevCJ3nwUtNj1iZViv4cHNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=kTsonmVr;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46222606A31A;
	Sat, 26 Dec 2026 11:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46222606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=kTsonmVr
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 20A10E8367D;
	Sat, 26 Dec 2026 12:45:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798285526;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7yp6k7rDaslSC8Nc+yMCYugyKMXnSp2luQHoF+poOtM=;
	b=kTsonmVr8v0EKt2Pl5d6qBqpPpdEgyxtSuv/yNzyuA3gpm18CmXniBJXPWqkZlAQoBhkQV
	M9WQpJR7eRBPNB7iiNDGRrCuOAbrPIyBKmzVXWWOK/LUdWYCivfCFfRutDHXpe72fyeCuf
	zw391WqDb6qj5Cmd8OB6PCWAaCx5DOHJzLWlkvE0TPZKwqxFUv5YKzX8KBl6+oUmSj73v5
	87iadKZ83X4YWUzav4F9Mf98Fe2bGrN27NbM2ONFa2N5uGIVO8sScYM1RxfsmFojFpIJAu
	A6KBeSVUc3O+Jq6sR2CZje6PZDLpF+6tiNHzt3ptojvyvhbt4GnUatMtL+3bWw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 1D4TDaQXhwsM; Sat, 26 Dec 2026 12:45:26 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 12:45:25 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] leds: Fix "(null)" LED names after registering
Date: Sat, 26 Dec 2026 12:45:05 +0100
Message-ID: <20261226114508.3971356-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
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

Drivers that register with init_data usually leave cdev.name unset,
because the LED core builds the name itself. Four places still print
cdev.name after registering, so they say "(null)":

- the debug message in led_classdev_add()
- the probe message in leds-syscon (dev_info, so it is in every boot log)
- the debug messages in leds-bcm6328 and leds-bcm6358

Patch 1 fixes the core message to print the name of the LED device.
Patches 2 and 3 remove the driver messages, as the core message now
covers them. The syscon message was dev_info(), so after patch 2 the
name is only printed when debug messages are on.

I saw it with leds-syscon on an OpenWrt switch (6.18). The series is
build-tested on for-leds-next. Patches 1 and 2 also ran in QEMU (arm64
virt) with three leds-syscon LEDs. The core message now shows
"test:green:0", "test:green:0_1" (after a name clash) and
"green:status". These are the same names as in /sys/class/leds. The
syscon "(null)" lines are gone. bcm6328 and bcm6358 are build-tested
only.

Lee, you asked for a RESEND. Patch 1 had to change for the rebase, and
I also updated the commit messages, so this is v2.

Changes in v2:
- Rebased onto for-leds-next. Patch 1 now fixes the message in
  led_classdev_add(), which was split out of led_classdev_register_ext().
- Patch 2: say that the boot log no longer shows a line for each LED.
- Patches 2 and 3: name patch 1 by its subject.

v1: https://lore.kernel.org/r/20261128215230.66205-1-github@szelinsky.de

Carlo Szelinsky (3):
  leds: class: Fix the LED name in the debug message after registering
  leds: syscon: Remove the probe message
  leds: bcm6328, bcm6358: Remove the registration debug message

 drivers/leds/led-class.c    | 3 ++-
 drivers/leds/leds-bcm6328.c | 2 --
 drivers/leds/leds-bcm6358.c | 2 --
 drivers/leds/leds-syscon.c  | 1 -
 4 files changed, 2 insertions(+), 6 deletions(-)


base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.43.0

