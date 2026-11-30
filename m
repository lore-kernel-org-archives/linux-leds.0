Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043246;
	b=tddK7EbyAM/sakmY4pVhTLfNz7d+pmgmyjxDCtd8vBMBavQSEyTMrwDZBzz0plN83qq/
	 m2xyShFY6i7lp41SSuu3dNCPbZ5cN4b/Hb3eFlQEHcf8QGMRdgdZW9C0Jzu90oTR6rhQ6
	 fPTfNu1Sedv4BVo4EDjysfGF/r5oI2uJbcReLB1J1D0zl3bQxYLn1jEj/sKbHZZGSX4lb
	 Kw1RnW40kodOZmLaDGoJGMNesOSotzxKsjYUjvNp1lEywrwv46VS6KqXSczKRaQgOLMp0
	 rLz98ScnAI4nZDWuxNXoDM7eDJjA8Wp+xKRqHakzhSdc+W+fxvVSI7v1xSQeu1C7f6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043246;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3EgjcHg8y1ODTKEKvnDJWEUPv2zGbYdB7aZuh+9vuvI=;
	b=IMXnsQ5qWRFLJYql/LEZ26NUCfl+B6nHDU1JOgUmrtre6cVhb+8JuCkmKqglEKljWaEI
	 3FEENs13d5k/oF9TTYgytpAVkSWdir0Fer1Rtg5P/nu4hQw4xsYX1eqZ6ec9JUq7TfYTc
	 DlLNN7+57Q+Ufuyz4OLtGI7J278RuNKx3epEZqylTTGSZSiu0hRoISUGAazvLZT7xskcW
	 6Xs5MRxmKY+T1Ni7H109lZH4eM585Va5EX2/QgZweKiB2OwX5tK8qQ9aSMbTqGufpEljb
	 BRoHmJpAdSutAcWYsV2eUD6LFbEn/v47y68ANVgnNPzSx2vbf/PL+tks0Aqpc1qaFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rp3wwZ9b;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E768D606A31C;
	Mon, 30 Nov 2026 12:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E768D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rp3wwZ9b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3E
	gjcHg8y1ODTKEKvnDJWEUPv2zGbYdB7aZuh+9vuvI=; b=Rp3wwZ9bNfSTHOHYkN
	fsNMOef+Y+x+Un/xyJIkr7eQfkPGIw73z/ZqIhuS1xexdr+GLl9EwBcCvJvfqvKR
	d1VtgjrqVW4aY5vWr6MSDEcgcV4SP9zw8A+JK48w7VAkMl84hEkujL3o0xBSJg8d
	0IXpt6KiI9GKvpj2aLriXqTsY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wBnL8_PcQ1ryS5kLA--.55863S2;
	Mon, 30 Nov 2026 20:53:36 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lee@kernel.org
Cc: pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] leds: pca995x: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:53:33 +0800
Message-ID: <20261130125333.76493-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wBnL8_PcQ1ryS5kLA--.55863S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruFyxWFW7uw1DKrWDXw1DZFb_yoWkuFXE9a
	y8Cr17tayvgrW8KrnFvF4fZry0yan5Wr1UJrsYq3s3Zw1fZFsagrZ09as0vry7GayxJF90
	gw18A3Wjkr17GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRETKZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hCud2sNcdDC-QAA3f

leds-pca995x.c initializes an I2C regmap using
devm_regmap_init_i2c(), but LEDS_PCA995X does not select REGMAP_I2C.
The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ee4e80b2962e ("leds: pca995x: Add support for PCA995X chips")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/leds/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d..f60a26e 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -606,6 +606,7 @@ config LEDS_PCA995X
 	tristate "LED Support for PCA995x I2C chips"
 	depends on LEDS_CLASS
 	depends on I2C
+	select REGMAP_I2C
 	help
 	  This option enables support for LEDs connected to PCA995x
 	  LED driver chips accessed via the I2C bus. Supported

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

