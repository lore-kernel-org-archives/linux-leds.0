Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068715;
	b=kUPEB2NTMzXXngf6oeQs5nVJsqELU84CUSdF/EyZrC0Uu06EmT4Ymadr3tndS17GJPma
	 rpfP4BMKJ4kHJNXd5gGteoA3sO0Iwn5o/xytBstFWpOBcaZG1v/rEKgdatVARs2fts1El
	 KUIMGQoYow/G2kSiq5zBT1AHjBuuuq24z6/AlTiIZvqU/Se3UTlZBieDkEd8idFdO5KGy
	 uUnS+KbH6dDuBbcDu/417rCfm7BbhkdnDmpGi5r32Rox6xIb1Q88X4DrHpKct7mrvEnCq
	 pDoEtQkvaNB53g6IiVPFzux9ZDsuFfxjXOEjXptgKHctjD2KOHe7dA1U7y1ye76/njA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068715;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LSRGxvQ7+QP7Mx5t2+jj8Thc3HrFfQglh0zCZn9qcHU=;
	b=jq28Bdbw8j1YhV8v5rPZz9iYwkodLbxGOApQcuRshIPDC2oqLkNULz9WwTVNOFrbDX2V
	 Avd1+f/xYPnnoDOlK9EcTW5z/tspqvwwlZuaI1GnV8WDWch33hSHgqEEQNTi4AH3n2o4y
	 VCtb0QwMnLjSZ2KgU+7LB/0sWGzOXoX0ajtqDQsvZlUA8TWVUsDiVOBE5OS8pdhGmnJZQ
	 KR9MTHCYwZMaLKQOb7Ar1VzBburQEbWlhmblMYO6ont5g0B/+gdsHM3ogeaZNiy6fy3hC
	 xQaaN9t9Ge0tor0s1iTCSgZbmBfXBOnLNSZtRpyxXbhR/xH+/rtMbVfLAzn1WKTSPUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=HA7bBU37;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEF5606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 09:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=HA7bBU37
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797068706;
	bh=LSRGxvQ7+QP7Mx5t2+jj8Thc3HrFfQglh0zCZn9qcHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HA7bBU37M6ltGb4EDI2EJQDtgWdcVehFbMb+Rc9Yk9E0dUD57nhhqiZlGamw+NRoF
	 kA4enl+k7jqt0AZmiD89CdPF7auLpYRi+myz1gFSWzr4Qy1Juy7dNFIWqEU2Q2WIzY
	 6HHuYO0ua8S7FIg0+aLoNn1v/7NVfKanf5GsVUOw=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id B43A145A; Sat, 12 Dec 2026 17:45:03 +0800
X-QQ-mid: xmsmtpt1797068703trhvdqc97
Message-ID: <tencent_EAD1B8919F27480FB0721D58D1156C151E07@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06isBrFR3O0i2EcAPfXj40Y1kEKIgLK/ASZ+4NzN0ZIESK4yx5l9w
	 z7XKvV8Wcy3neryFOcC0cKb0nyQuzM+QlTt7jtDmQ6Ew+/WNMKUr+T1zvfuTbZF8/bRVNZ6XxAxF
	 Wci5ChLH+lnE3PQ/4d5lfb8/sy5r/kAQCcwYz9DP6fKdb5pJDu1TMVe/JsDJqAqyrnlveLQQytSu
	 zyV3kIGoUeez2BRXdDGULvUYnCA1uJbyIjmnJDZFiye0WETKh3ckbQCWrt2dUXt//SaW2QTy1b4M
	 I2t3q/xqTuKC7YmXhG7IpdBvS2vS/h+0kTvhRw8KaSmCG87y5JJ0UA+R4zujv42V7S3Xso5RZWkf
	 exhf+jdHizlWp7zan37jEaLjD5p7cF6qpcoFus52u0Fwue2Y5ugkQh+YtZEzycSTARgZGYd1lIgD
	 2yFclPlC/J69dGbKlY0YF0HbOYx0m0AWU5AbAzrt7/daGILpChF3YKqQw52+rEnIBqeRh494OB1b
	 QchKQZGsufBfUFHK/0MPqK1bMeY2Oi8S6xyHub1ylSzNtstRkAy/MtmlMOuCeQh9kjjIrMJugk98
	 GLp4JgfnZLhzeX1xOMa0vLxi3Dx+5j/KD5eRmKxnVlXyUAt+4pLJ2gd1+kkGbb4QNvuk5VydSz1W
	 f4xUpKJvqTgL8v2sfzbOfC08FdNgj20cIw921W8Us2LUnkc07k6fkrqaLZdS/tbkLUceQNf05bNT
	 Sbm/gmp/lAYLhnqAJoRcEyCDSpt1T4O3OBq3pPmSOC7zsjKArOb6FxiWOVctN6hrJzv7waHmtOYR
	 qZwAyRsAyJSC39k0fZ2q44GtDywjyiRRtr9Z1+6E07IP60TQK3ec4N/NQzeJDalha/WtAjPn3s7s
	 f9CdqWUVlG8fOnNBIi60z0DpKAvW9IStyddRrv1I+6tGhjM8Ka9oSRYKBDR8pwTR4m0jpFlv2ocE
	 t0DBC1jBdlwQVqn0a+AN+ABJGSyltZxv59h9UpnM6goz0nOS9fEcV4z2kwESseRwLEtdmVDPM6Na
	 dows21PiGeb0yJByz5o6NQS2ZEam1BJJlVChosDNPwMoVvMXycs3Btqpe22XtfV8ylumrmtTlN1V
	 gMzQTOUbfpJ/XGf/7jlwFXsEmBIDZI4K5MfoTt
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-leds@vger.kernel.org
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] leds: sc27xx: Use managed mutex initialization
Date: Sat, 12 Dec 2026 09:44:56 +0000
X-OQ-MSGID: <20261212094456.1475728-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-265222@kernel.org>
References: <sashiko-outbox-265222@kernel.org>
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

sc27xx_led_probe() initializes priv->lock with mutex_init(), but
sc27xx_led_remove() destroys it before the managed LED class devices are
unregistered.  LED unregister queues a blocking brightness update and
waits for it, so the worker can lock the destroyed mutex.  The probe error
path destroys the mutex after partial registration with the same ordering
problem.

Use devm_mutex_init() so devres destroys the mutex after the managed LED
registrations have been released, including on partially completed probes.
Remove both manual mutex_destroy() calls and the now-unnecessary remove
callback.  Also remove platform_set_drvdata(), whose only reader was the
deleted callback.  Resources are released in reverse order: LED unregister,
mutex destroy, then private state free.

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: e081c49e30ec ("leds: Add Spreadtrum SC27xx breathing light controller driver")
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Changes in v2:
- Capitalize the subject after the subsystem prefix.
- Drop the unused platform_set_drvdata() call.
- Return sc27xx_led_register() directly from sc27xx_led_probe().

v1: https://lore.kernel.org/r/tencent_335AA233D84A3C3371563F039007608E3A08@qq.com

Tested on Linux 7.4-rc6 with DEBUG_TEST_DRIVER_REMOVE, DEBUG_MUTEXES and
KASAN.  Before the fix, sc27xx_led_set() triggered DEBUG_LOCKS_WARN_ON
during automatic test-remove.  With the fix, both automatic removal and
explicit unbind completed without this warning.  The only code change
since that run was to return sc27xx_led_register() directly.

 drivers/leds/leds-sc27xx-bltc.c | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/drivers/leds/leds-sc27xx-bltc.c b/drivers/leds/leds-sc27xx-bltc.c
index 9a5977b62ca3..0fd4cac012ef 100644
--- a/drivers/leds/leds-sc27xx-bltc.c
+++ b/drivers/leds/leds-sc27xx-bltc.c
@@ -295,7 +295,6 @@ static int sc27xx_led_probe(struct platform_device *pdev)
 	if (!priv)
 		return -ENOMEM;
 
-	platform_set_drvdata(pdev, priv);
 	priv->base = base;
 	priv->regmap = dev_get_regmap(dev->parent, NULL);
 	if (!priv->regmap) {
@@ -316,20 +315,11 @@ static int sc27xx_led_probe(struct platform_device *pdev)
 		priv->leds[reg].active = true;
 	}
 
-	mutex_init(&priv->lock);
-
-	err = sc27xx_led_register(dev, priv);
+	err = devm_mutex_init(dev, &priv->lock);
 	if (err)
-		mutex_destroy(&priv->lock);
+		return err;
 
-	return err;
-}
-
-static void sc27xx_led_remove(struct platform_device *pdev)
-{
-	struct sc27xx_led_priv *priv = platform_get_drvdata(pdev);
-
-	mutex_destroy(&priv->lock);
+	return sc27xx_led_register(dev, priv);
 }
 
 static const struct of_device_id sc27xx_led_of_match[] = {
@@ -344,7 +334,6 @@ static struct platform_driver sc27xx_led_driver = {
 		.of_match_table = sc27xx_led_of_match,
 	},
 	.probe = sc27xx_led_probe,
-	.remove = sc27xx_led_remove,
 };
 
 module_platform_driver(sc27xx_led_driver);

