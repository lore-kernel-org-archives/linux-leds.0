Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056665;
	b=pqkGb1Is1luqWs+3oIql/NynjUDtjZv/Q/igiyyHBIVpucrsGhenVJJdOUW4/8HWoOwW
	 HA3rOEEHIcEkluVx7JDUB8W9ZPcKprsYbF1LhXmYCGfIDgNapGWx9swoNxgQDLXMl8Ud/
	 78Bj61WOqQpwggVxdTYBPFT88fYu0O57kMaoFVV5t3T/Pcibvwo3qHFb+20JJUfZY5Y9q
	 GIym4h8EzIrwxz1K8XS2J1Ix9EMLRNyTUzbD1oN+98MPLju+weFE1QjSznClq8uLN0cYv
	 zqfJg4uGlx39oKkcrX+GB/lCjjzMhtCgG66vcaHBrEFvgen48FX0Fcs941IXAmaYD4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056665;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y0gJ4O5DVt40DEn1kQakyTrHmpqGsn0d1hBc4jP6z+Q=;
	b=yXqMOcTM9zkOTplAp+hI5ZTrQM8c+glM/HKNp8J8Fcfb60dseMT8bxiYDO1dNBhobN5A
	 QcoeYEdl/VRCW+AavLj2wKpBbzC2NYUY0Df4jDTkzdU28a3EjNg0GBJFK0R4vcomi6k0w
	 jVb0FpGTw1mZzvnthYtyzAE8XhNDQGxWr8Nc6ekr2dFDA3mxfNFbJRbMDilma95QX7WNZ
	 9qJMrgU7sAArz3ks7qT+pOrkALki6uCpYv7ciz/MFYKO62RccXUg1lKD6wVDeOKTo8iO/
	 dmVC/9yMde90QJ2KODUEohyZMMNlSQukSu4erEx39SYabTfZqk4HGP1Qvlj/khWk3vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dJpcjAlC;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB23F606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 06:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB23F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=dJpcjAlC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797056660;
	bh=Y0gJ4O5DVt40DEn1kQakyTrHmpqGsn0d1hBc4jP6z+Q=;
	h=From:To:Cc:Subject:Date;
	b=dJpcjAlCZdBx9TWPEKM7FrZgnWRhu26ITk+BFlvfGNASNyVTkNCM8Qoylitm7a6KS
	 R4dl1tBpPkOojHoLaEkjt+/56EujZY1gRfHPnyUMAcwg8QApCtzlntg9hY7HOc0xg6
	 d+DbvQIW/2+KCN6F0ieQlhtkUUDG5FreLSmPItQg=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 611B020F; Sat, 12 Dec 2026 14:24:17 +0800
X-QQ-mid: xmsmtpt1797056657todb43iu9
Message-ID: <tencent_D502D8153CDB718C3F6490AD607C3A13A208@qq.com>
X-QQ-XMAILINFO: Me8mHstNM5a8rGSiEPD5PVZB6H29OQSHCMXh9ssws8atSPfCAfiJRAo6/zhwNA
	 ajVV5PnP+XBnSoQOPh/G24EalAghBSoBd9sBpTv+yrm7xzgPca2Fg2VZgpGF/kzeJqvtVDDAnO/l
	 3Q0LEBR+P8FBya66irLz7q9nEZjfMCOaovYjwWvygA+HEVDeb8B5P69bt1+0inCetvzYsXKuIYI0
	 RY1drWlH7esMgibWWCj8Irmtn0rli4n6dGvp1S6heW2eGbM7RpjgtcZvPu68aXDrkn4yt1o7dYWH
	 RVtwGYJG8HtTWv2NRkeE592S2YOlHjvb7eM4P0sJvliJwSaX7KUBVjLkEBxlG3hceDYKbh9+0zJQ
	 uLFihH0JG2ATfRL3pvWTCXzoBFQzPjM8iam279ZteYdIl9D1n7ItA0v98LmM9jTcZ/TGfbJ7Xu8z
	 /fjhyTAsnzkGiiooSIg+IJi/hIdyjLExY4ZDf4sHLAMmLJJ6rXiRnusUlXHW+cQypzP/MrJCgCa7
	 cU0lVs4cNeaJigH4tN9m1REDcD/iGVxOq/jxiAXtOHlMCjvwuo73SqieCkTH/n6o28r7WoZKk6As
	 LkBa7a85sxqTBCB7M1NSf1Q8VZoYz+RFlaSIQPn+0DV0U3sIgyLtNamnkpBSVCKV6aazbI22scZe
	 3ZH7vm8FeOsevyvnxyoTwd8GRG/o4HvVBJ7assB7e30LOUXBG3sQTmZgRjjJbqUGYQ5trdy3YePr
	 KYsrZ68s921MyrkhONUwygOiecPg4t/4o0PkGuXiYPpq3ehhhBJXbMSkKa+eCmLQp8F3CrtN8mti
	 sss9+8/1rPj2bBcnKQwAajwjm0Cbzk3zUjBeP/LfLSOWWRu8UosRU3aeQnKvPkTwsLngnQMUHEVL
	 guYL5xUx3xLINnoiN5xnBpvO+8zAtqZmVg0rOqL9vS0oxJVXARpu1Dw036Wq9yNzppMm6+K6k00u
	 JtDMkrc56OWjOxjEOg98rMzEg3WlABfZY5VC5vWUQCl0YgnSJTJKL8W9u5aC6GlzZ1mw3xpjdd6R
	 dy5/6+lGuM1UufkCtfRCtN3ZHDYAbOG8qggou+vz39tKJ4wRY8qxV1K/dBK5b+N7+PT7zEkYfC4P
	 bwGjTy
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] leds: lm3692x: Fix premature mutex destruction
Date: Sat, 12 Dec 2026 06:23:52 +0000
X-OQ-MSGID: <20261212062406.485549-1-chenglingfei@foxmail.com>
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

lm3692x_remove() destroys led->lock before devres unregisters the LED
class device. To turn off the LED, led_classdev_unregister() sets the
brightness to LED_OFF and flushes the brightness work. The worker calls
lm3692x_brightness_set(), which tries to lock the destroyed mutex. With
CONFIG_DEBUG_MUTEXES enabled, this triggers a warning in __mutex_lock().

Use devm_mutex_init() before registering the LED class device. Since
devres releases resources in reverse order, the mutex remains valid
until unregistration completes.

Fixes: 9699cb6bbef2 ("leds: lm3692x: Introduce LM3692x dual string driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested in QEMU on Linux v7.4-rc6 (292ac9b693fa) with
CONFIG_DEBUG_MUTEXES=y and CONFIG_DEBUG_TEST_DRIVER_REMOVE=y. The test
used a synthetic I2C adapter with an lm36922 client and a software node
for the LED.

In all three runs with the unmodified driver, the following warning
occurred during automatic removal after the first probe, before the
explicit unbind.

DEBUG_LOCKS_WARN_ON(lock->magic != lock)
WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x899/0x1180
RIP: 0010:__mutex_lock+0x8a0/0x1180
Call Trace:
 mutex_lock_nested+0x1f/0x40
 lm3692x_brightness_set+0x33/0x1c0 [leds_lm3692x]
 set_brightness_delayed_set_brightness+0x7c/0x140
 set_brightness_delayed+0x228/0x4c0
 process_one_work+0xbd6/0x1040

With only leds-lm3692x.ko replaced by the patched module, the rerun
completed without this warning. No physical hardware was tested.
A reproducer is available privately on request.

 drivers/leds/leds-lm3692x.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/leds-lm3692x.c b/drivers/leds/leds-lm3692x.c
index 0d730869b95b34d51b80ae4f35b1671dbae440bc..6e652fd0015295d39d7666cf17ebfb19e9fcb517 100644
--- a/drivers/leds/leds-lm3692x.c
+++ b/drivers/leds/leds-lm3692x.c
@@ -470,7 +470,10 @@ static int lm3692x_probe(struct i2c_client *client)
 	if (!led)
 		return -ENOMEM;
 
-	mutex_init(&led->lock);
+	ret = devm_mutex_init(&client->dev, &led->lock);
+	if (ret)
+		return ret;
+
 	led->client = client;
 	led->led_dev.brightness_set_blocking = lm3692x_brightness_set;
 	led->model_id = id->driver_data;
@@ -500,7 +503,6 @@ static void lm3692x_remove(struct i2c_client *client)
 	struct lm3692x_led *led = i2c_get_clientdata(client);
 
 	lm3692x_leds_disable(led);
-	mutex_destroy(&led->lock);
 }
 
 static const struct i2c_device_id lm3692x_id[] = {

