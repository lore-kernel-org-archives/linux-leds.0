Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043176;
	b=A9pC3kue9bXqBO9sCEI7jCkwFY1JBsJhX5n54ppDrWBTYDDmtwiACgY2hLEcD5Hm/3pG
	 hH2/aVHVCDLq/sqSNLeiLe4JjURI1BNfI7dGsi3P30PQ3ZpYCtzxFva6J8k17ptPJsGby
	 pJL/mhPylUCGFZPR3yNqn1PT2v7CTyWjpeDuUxzb1JhMyKnfdvbZMef6V/TOHr3SIyM3W
	 zLW3Ainb7KgUFcI8cUr2WE5GbGiDe0jZCoyPVhXl4CTSUby6fV+6KSKwCAY04mQp6y/iW
	 zXo4lZUuBDt9P53uDQHe9JUqU6RLsqRZ1R3yrd5d3gDBFW8gKHzx9iPrpGUJtOGfRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043176;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dPm0SCIqFNboUbsOL2HpisAyjDbaSudhpqBpvz2pIvo=;
	b=w5W2BrVjThwyP/aeukBCYDO0nFqTBW3Bf8nAtJGqGibsEtSbbx0fPMPyQU4/vSnHsZ2P
	 rRkKr0ZKLkdNWkyXwe1Vluz3eMPUv+lc249tJms8/NAx0PpupuzuCErMeiBIEZGCBQT3m
	 rd0V1rQPZef39SCr17CFs46tuY24AfnU9LFWRfLbmDZ8LnYz+DLqehjvkncazYF7BofC2
	 GO/gLNGv9zaejBjWLhXw/V2aC1JDY8xejZ7arTxelGiBmqiUk2FrMMnX1fPAOc1eaamfp
	 44zfh41Ju3Is/kql60XmAyGePqWbKzOXRXhks5FvhW+Egi/NXCIHEqJOZ3sIVNhiEbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="c/HJts55";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918FB606A31C;
	Mon, 30 Nov 2026 12:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918FB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=c/HJts55
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dP
	m0SCIqFNboUbsOL2HpisAyjDbaSudhpqBpvz2pIvo=; b=c/HJts55ClLTNQ2Ltv
	64vaknLPh/tSOJc00o7zjrmRx1gOhiNEUjsWm1oIEGbkzi4lOhYp8pmOE1DafDef
	DCgHKbIvx2WJktftBQLTqcC0n8hHAtHrFqfybSTHyEs3HRIhSHiB4o9m7juagv5E
	UrbueD05wDvaEySZ59ztTmGG0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXn0qHcQ1r07CvJA--.49811S2;
	Mon, 30 Nov 2026 20:52:24 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: trannamatk@gmail.com
Cc: lee@kernel.org,
	pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] leds: lp5860: select REGMAP_SPI for the SPI interface
Date: Mon, 30 Nov 2026 20:52:21 +0800
Message-ID: <20261130125221.76259-1-hppiscas@163.com>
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
X-CM-TRANSID:PigvCgDXn0qHcQ1r07CvJA--.49811S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw15uFy3Kr1rZF4rXw47Jwb_yoWkuFbE9a
	y8Zr17JF4ku39rAr15ZFs2vr92kws5XFyUJa1qqa4fX347uF1Sqrs09FnYvr1UGa17XFn8
	Wr4SkF18Cr47JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_NVgDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QicZWsNcYjpaQAA3D

leds-lp5860-spi.c initializes an SPI regmap using
devm_regmap_init_spi(), but LEDS_LP5860_SPI does not select
REGMAP_SPI. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_SPI so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/leds/rgb/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/rgb/Kconfig b/drivers/leds/rgb/Kconfig
index 6e9ab5f..5e72efc 100644
--- a/drivers/leds/rgb/Kconfig
+++ b/drivers/leds/rgb/Kconfig
@@ -58,6 +58,7 @@ config LEDS_LP5860_SPI
 	depends on SPI
 	depends on OF
 	select LEDS_LP5860_CORE
+	select REGMAP_SPI
 	help
 	  If you say yes here you get support for the Texas Instruments
 	  LP5860 LED driver for SPI bus connections.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

