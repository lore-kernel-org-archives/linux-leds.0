Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043040;
	b=l/bduBplaefdAruuEz5fbUnQS7g20uHlM5BXwRo3z/6opQ/wHkOJBO+1nLtJclBJGXOK
	 9vV3vyTjDTo75ZP0lzGJblDLnAv/xg68d2/s1MfeE6RLTXyjAd8Bm3noxsp3DfiFG91Qo
	 tFsWraqV8EOBweDJkiwxaJ33fMcIMibmF5B5xc8k3tMqY6/tKbqb2xTqQKVJuD9cMkfPy
	 QU3IrSYCNwQYuoVGh2gL35MNYcfYqtRrtLyD39DWbwz6xUrIwvsXVNmtUBVLz/jiHmWfH
	 bjPoToeplOkm/k7x4VfzbfDhFmIsi6dg58e/9l2cThAHNwM6aEjR7FpWOfhNRf+1Q/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043040;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FbiGwo8LGQik+mbRNRHXBQvAbJ9/8EyH3KH5xq8nPYg=;
	b=axnc4H7V8sO6TditLw0320nNFoflkCHtm18BJS5NGOnWVxgg36mF2MPQXchGoRGa2PT9
	 Un2l02vYudZ16CZDTsejARErojSyZgqQvgEZOMtd5CgxpMTeg3Qn00S1eJdWuezIzZGLl
	 8xlPv20cmXerHUnFV02HWmw1Jc0cCxMIBMjC9n88/ce8TgJUKOV8ndCn68MBzclDF8vxn
	 LbELEScLXhCVcHixSFFC6twQ/hte0yrNtkhoxI1hQYl8iiVslQlmhg1qp/bjyC71Pmh5e
	 nK5fIS6FiBNrQ9WAdztNPr8trMBf7L3Su6tOlGJo4PbLj8yZB77kTatPM42V7DhmYog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tw0kF0Th;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF4A606A31C;
	Mon, 30 Nov 2026 12:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF4A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tw0kF0Th
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fb
	iGwo8LGQik+mbRNRHXBQvAbJ9/8EyH3KH5xq8nPYg=; b=Tw0kF0ThufPicd22Ll
	KBQXEOcEUvNSyC6T2Y0g9GKW0ZSbRcI4LI3ZvcPto3S1y2xyK7iBkkw9JelbSN/j
	zc3WXHkdRqakVBeWDdops7aAWuozLoyMCNvDcbdtoFvkMwgWhSN2qKBxdjA3Gbf9
	1VGJl0oPnWfwtYLE8lrsoEsLs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNhIFcQ1rujBmLQ--.53771S2;
	Mon, 30 Nov 2026 20:50:14 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lee@kernel.org
Cc: pavel@kernel.org,
	griffin@kroah.com,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] leds: aw200xx: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:50:11 +0800
Message-ID: <20261130125011.75788-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wBXNhIFcQ1rujBmLQ--.53771S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW7uw1DKrWDXw1DZFb_yoW8Jr1xpF
	s2ga4jkw1fK3yUta1UtFy8CFy5Gan2qryjkFn2k3s09r9xCFy3u340vanaqa4DArs3Jr1j
	q34qgF1DJa1DCr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsiSPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QZ7RGsNcQbTJwAA3x

leds-aw200xx.c initializes an I2C regmap using
devm_regmap_init_i2c(), but LEDS_AW200XX does not select REGMAP_I2C.
The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 36a87f371b7a ("leds: Add AW20xx driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/leds/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d..f97b5d9 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -124,6 +124,7 @@ config LEDS_AW200XX
 	tristate "LED support for Awinic AW20036/AW20054/AW20072/AW20108"
 	depends on LEDS_CLASS
 	depends on I2C
+	select REGMAP_I2C
 	help
 	  This option enables support for the Awinic AW200XX LED controllers.
 	  It is a matrix LED driver programmed via an I2C interface. Devices have

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

