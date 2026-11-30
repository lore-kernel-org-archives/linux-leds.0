Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042991;
	b=ptuiFTiJ5GkN1sJYtF/pIo4i2pGIgabQSoLAJXlUZNkd3DRZ52oUL+DCxwqUREeuDSwS
	 V3LUhhJVtZZ5hI7IOciaYhubUrHmMi/Yw/ofBf+2GkjzoYzS6X2DDgkvf4DXHLxSQb4eY
	 urCrAy8VBv7tx8RKPsOjb0zowzAIBdoNAclfge5rmAstOnpCWUSeYN4OkjZlDOtgCtaTG
	 z1GAjyJ40bCx0Lp3k3D/hb21Mk8esvrG/R0gaSFWigFD2MhXgWbxp/TYEN7G1uNMgNyjF
	 ok4DLdEXPOfnBgWUKlA0SPmeMYA/fjFPFlCl27/EEj+3SRfgetLmlzM43dI51W1F9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042991;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UMoN6Z4tnihB/RTcKA5EM+zfq0Jio+9PQuODJ0Zx+i0=;
	b=S8dT53H5bLclGH8E8JRs+kja3vs3mL3zlwj1z0/W4ABSLTc4w2iiE/MoilrOzoZI+nwo
	 SPlwoPZAtQXunIcF66YFoYgf0bBh0xxLE9hGA5QiDzxHNxsVB5ReFgnI+FmKYRlroucYo
	 OnehHuT3PxmvZlYr1OEKCr41pbBzyXrBrqX0Qd4/DuXL5DydBkGqVmdBnzZvP2RDIaNR7
	 4TDM4GaGN9xb4KsZilfbhhodHGc7qGYSjMh4/EVlL6c/AKjJkNYO274gq9Mi6mfs26Nws
	 uRkds3L+JbJQY44Om15otGejT6Zgmra8VtTlsN9szEV2zW5UUesWxhmKAGgiSZcxlpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fDF12KEq;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6FD606A335;
	Mon, 30 Nov 2026 12:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fDF12KEq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=UM
	oN6Z4tnihB/RTcKA5EM+zfq0Jio+9PQuODJ0Zx+i0=; b=fDF12KEqh8e2EORxhA
	+CAbBwivwjCrUHL1aYQI+QJQP3e4ygsHBDsTuR4GGQPAGkIE4G9HepmB15zSTN9r
	o9WJE8CfwKmWFoc9BclY334jUygpmVRT4/2YEGpgRJ+6PoDT0W5+kvm5TqLg/DG+
	o08/auwH0FPruuGWUGF1GZCgg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXn0XVcA1rsL0gLg--.21997S2;
	Mon, 30 Nov 2026 20:49:26 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lee@kernel.org
Cc: pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] leds: an30259a: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:49:23 +0800
Message-ID: <20261130124923.75621-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDXn0XVcA1rsL0gLg--.21997S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZF1UGr13Gw4xWr15CrWDXFb_yoWkCFb_Ca
	18Xr17tayv9ryjkFsrZr4fZr10kan5Wr17Jayvq3s3X34fZFWSgr4qkas0v347Gay7GFn0
	9r18Aayj9r17GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRETKZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RZvOGsNcNbLPQAA3a

leds-an30259a.c initializes an I2C regmap using
devm_regmap_init_i2c(), but LEDS_AN30259A does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 2d00f35c55e7 ("leds: add Panasonic AN30259A support")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/leds/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d..3ae1e9f 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -75,6 +75,7 @@ config LEDS_88PM860X
 config LEDS_AN30259A
 	tristate "LED support for Panasonic AN30259A"
 	depends on LEDS_CLASS && I2C && OF
+	select REGMAP_I2C
 	help
 	  This option enables support for the AN30259A 3-channel
 	  LED driver.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

