Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043107;
	b=Q9khvfytAa5GhWUyHyiY77nq9Qz2PPFm+sw9Ab61oGB18f7bB9WFfiT768GNrglLlnRH
	 VnW8ir14GQ/0oFXGx2m0pYSLl3P+X6BbuRUIK92Rejb6BeFyT7e+nwxB8r0J7Xosad1Dc
	 YJgGO1FxoDTPaNUAQcYc3GP0w4y/lQMvk9Yi7yvyetsPiSYl8qu3VPN39u4NXUHK+Jx1Z
	 ziwJIhCbwDu3p1cRzAqbo5ElLuvt7tw3AkKCqa8tKwILLCGgCKcz/6cc5/9x0aQnc3s65
	 t7fJEGPxHuBGSiapAff7OII5xvpdXOzE5elrgAk3a8Rt9zXzzWx5rf3hPJsBOb5YaPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043107;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Tz8EmYMb2opXLWN/UNo6eMERcCgoPbSj9688SHHAceQ=;
	b=daa8V6rQWSpRxg1ULcibVWmi94jzHEYnEY8m9PacSir4+56UIKfj56gijJ6G+jCpHfJ4
	 rTuX+TfQVslGy4oGng6lUAvbjqXmHu0iuhTMxrsOYG9DdkxrHfWZmrh1UOo8Q7R/Af9LJ
	 sx19czJ3qojPQrnwwmvaePX3JNAPfvmZjiLOVoyebJ7kCgRjTkowXBuyMbs+rEr+a/H5r
	 oG5KxWd53vkDzr/WZEWk8rVJSW8G9nNDKVMVA0n7RB44HjPhWGECSa+HfF2GWWABKtb1q
	 nV7PKc2v7bjtpOiJmsFaDhmZeqqiyTj/QZzp6Mqnt5hPV1riEYG7czYl8ciilLB2Bfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UQmde1Tz;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED55606A320;
	Mon, 30 Nov 2026 12:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED55606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UQmde1Tz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Tz
	8EmYMb2opXLWN/UNo6eMERcCgoPbSj9688SHHAceQ=; b=UQmde1TzGWkPOVzBCP
	3bNi+GV93Q2zHilU1lxQjYxdugtr0yVJ/u70d6fe2vDu7n6OVodWtXQlHcY5LzBB
	lA0jS1LBz+YmuPlRdQY8Fv1YWf6Iu98Qsy01tygp0W0GxFa9dfA1XR0Il/zMqffh
	X2PpaoezRIBhlCbB7x2X+1xkk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDnr4ZKcQ1rok54IA--.56739S2;
	Mon, 30 Nov 2026 20:51:22 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lee@kernel.org
Cc: pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] leds: lm3697: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:51:20 +0800
Message-ID: <20261130125120.76022-1-hppiscas@163.com>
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
X-CM-TRANSID:PCgvCgDnr4ZKcQ1rok54IA--.56739S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtr47ZryUZF47uF18ZF17trb_yoWkZFX_WF
	4Fvr17ta1vgrW7GrnruF4xZry0ka98WryUAw4kt3s3X3y3ZF1Sq398Kas0v347Ga1xJF15
	uF48Ar4jkw17GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRETKZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QqMVWsNcUrfEQAA3t

leds-lm3697.c initializes an I2C regmap using
devm_regmap_init_i2c(), but LEDS_LM3697 does not select REGMAP_I2C.
The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 5c1d824cda9f ("leds: lm3697: Introduce the lm3697 driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/leds/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d..488d941 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -978,6 +978,7 @@ config LEDS_LM3697
 	tristate "LED driver for LM3697"
 	depends on LEDS_CLASS && I2C && OF
 	select LEDS_TI_LMU_COMMON
+	select REGMAP_I2C
 	help
 	  Say Y to enable the LM3697 LED driver for TI LMU devices.
 	  This supports the LED device LM3697.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

