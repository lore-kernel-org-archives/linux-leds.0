Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052604;
	b=RkdsKGq6J1Xx/gQRPzCIMG7C0Z+oP0lt3X85uxEgpP6GQuiJpb+UjAN4LtW9gujNonCk
	 t2QCOCU9Y8UWNymQUcgmyQxEPN4R/9lnbFKZbRoKQkUlTiyAT8uBbKmYgauYsDouOK1En
	 CN6F0W96UAKlRjyLq7fiDMI4Gfwvxx7LhgThuixJ4VzAMDilyjRruNdIo3rqPatrpM6//
	 sUv+27vAqv+kA1x0loHLHfWUIADlkGKFfO+Vq27bBRf+YEblm/VBIvHTyID6W/hhMGajw
	 dSCTFh14fufd8Tr5t9iptO08qpYi63MN4+SzkcKYmIvOZiYTW+sKW7aZ+P5RZTFZHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052604;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bg4qy9+C5cJ4t88iQjsFWRkW0g5fO324FWNTB62peec=;
	b=ouaJZOjSEAxAPVcnz2s0+oPGgxvxIRStvKZ7ZG3YV8KphTC/kMxOTRFKaaEb4s3JWkhr
	 78/Ya22zboBkyARnRpgXIHFnISikrm3Hh1RgV1AxY9Ppy1ImVX6/ZmjBFlRI3kAbLi1Ui
	 cJrT/sBG64KgdSSt3XdDmWZMbCPle2fq9UTzWy3DVIvVQ+edUrNK4+DLxYU4fBDBOPOI3
	 UcuJbkFVDPAdRwGkV/Wfyk2iEl3JGvK8EU9h7iBk/YUsyJOCEZRtZHr7Obe3pl16RLgoR
	 rxvtprD+02xn8INVfhlY0OfWf62ntFH0VYvfOH5nVv3do4akWHmNIbrbw8vMPrWabfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=khfg6vMz;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D3E606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 05:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D3E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=khfg6vMz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797052598;
	bh=Bg4qy9+C5cJ4t88iQjsFWRkW0g5fO324FWNTB62peec=;
	h=From:To:Cc:Subject:Date;
	b=khfg6vMzR5jcWo46AQWqIG7uN4RDh50iJwHBDtmqxaQI1fGiCs1amNA9xC9m11OMp
	 Kqpu6wwsL7SL3We9pyB8gXRylmox4PCM20ZtmiCEl8XjC9r62/zitP1XAkSoh+hczb
	 biisegmjzAecNqCpO82PEh+YRDwqjkxh/yceoIf0=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 423B5839; Sat, 12 Dec 2026 13:16:35 +0800
X-QQ-mid: xmsmtpt1797052595t8x7zgvfj
Message-ID: <tencent_5C7EF620F9C1A874D444B3B04B7932E30409@qq.com>
X-QQ-XMAILINFO: M1JY6XCfJolW1FisOJ2VW+M1fkOwY2sgBi5QZB28mddJXWP8XiNbbBvHQLNFXo
	 xphCUKhNM0j4qmlTL11eWbwCVZIyjZnw7RxHrSuSYuq1GnW69pPN1Hfroxb1r9ogQSze2yB9u8B6
	 YDVYFE7qSoa3Re0qy6Bx5gTaBqIunJgaYf5wb0FcToOek9oHzRy4ShOFkrJKnH/QzEM3VJFZgnB8
	 yINgEjEIX8+CIQ6nBXZxXT7VG5Btru/w2PaHgEmtso2WeUmMnxfp44xOe/X6fz/nA76lNXAVN8+w
	 fiFvJY+pL6K1uOnxwpoDqlWVo0YA0pXZwmxBgBdtrmVKyrHfkmPaSL4a2ZvdtOCxRRWpDyEzD+8e
	 hXYMveoO55DetJsxf4aX+iEdJB/e4C6e04bzid/rPNSxK/FoEmQCw5LaXi1QTDJnFgZNYRNkOYXR
	 0xF0FbFoYKjitlga+4cjy5+mO3cd+1cpSDsvyEdbpHEMT/FzjHx5hUfYvHkP4o+XOl+FBWT34EuC
	 tA05LW7B0Ie79KhopFkbtetkBGGGy2ZhLWOh8hxi2lVKa7bMCzuIwfH1ECQ7DtcF2pNH8JTPShsZ
	 cmcuuLrBRoV85OWrGHSb2SiHBAggm5qiVTvboDgFHV5cr/R07a7SxuK1IVgL5/qvZ3DWf2SLgC38
	 MUyZVVSYiFd3vAst/KHAgd1d0xUl8GU0UQXAusB9DxcnaupMbA1MzyFh5Bmn8OuyENOyQq4d4TKd
	 j+FIEUGM8p52PXHXA4COU0fKroP32QhCAde0fzbW7sm3OuzN1yqz3/fAMqd9bABb/tgmodL2kj+5
	 3B24GW/Xqqf9Ajnha/kzPhXH+ZObt5nxz1uiabGxVf/aRHmqPQWQjyYgkFmXtzld9RN9zhFopp5y
	 oj57h9PT8yj9OJ/ONQxYtsREX6Qr2zKJuM/3ciXk9l8UsY+BkerBo0TGuZFK9mqUtxiq6BJWqt9F
	 3WZ3AA2NWBb83fPeQXOx2moykUBo+rsHMQZy5EDA4b/uMFGzA9Rcw9DTRvG7Rbdvlarcn+joQeUO
	 NjgD2iRSfgDhDTffR4oWHdCVGfKn1/3ph5s2cWTlfVHPKlfr4MfddnitIJB/TzynjIvQ1Uzw36HX
	 0HrhwNMSm47KQrmf0ssbLYF+35iA==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Lingfei Cheng <chenglingfei@foxmail.com>,
	linux-leds@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Dan Murphy <dmurphy@ti.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] leds: lm3697: Use devm_mutex_init() to avoid premature mutex destruction
Date: Sat, 12 Dec 2026 05:16:33 +0000
X-OQ-MSGID: <20261212051633.318278-1-chenglingfei@foxmail.com>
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

lm3697_remove() destroys led->lock before devres unregisters the
LED class devices. During unregistration, led_classdev_unregister()
sets the brightness to LED_OFF and flushes the pending brightness
work. This can cause lm3697_brightness_set() to acquire an already
destroyed mutex, triggering a warning with CONFIG_DEBUG_MUTEXES
enabled.

Use devm_mutex_init() so that the mutex is destroyed after the LED
class devices have been unregistered.

Fixes: 5c1d824cda9f ("leds: lm3697: Introduce the lm3697 driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) in QEMU with a synthetic
I2C device, CONFIG_DEBUG_MUTEXES and CONFIG_DEBUG_TEST_DRIVER_REMOVE
enabled.

The following warning occurred in all three runs before the fix
and was absent in all three runs after the fix:

DEBUG_LOCKS_WARN_ON(lock->magic != lock)
WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x899/0x1180
RIP: 0010:__mutex_lock+0x8a0/0x1180
Call Trace:
 mutex_lock_nested+0x1f/0x40
 lm3697_brightness_set+0x94/0x280 [leds_lm3697]
 set_brightness_delayed_set_brightness+0x7c/0x140
 set_brightness_delayed+0x228/0x4c0
 process_one_work+0xbd6/0x1040

A reproducer is available privately on request.

 drivers/leds/leds-lm3697.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/leds-lm3697.c b/drivers/leds/leds-lm3697.c
index 53410d638681..1e9a24fdf4be 100644
--- a/drivers/leds/leds-lm3697.c
+++ b/drivers/leds/leds-lm3697.c
@@ -309,7 +309,10 @@ static int lm3697_probe(struct i2c_client *client)
 	if (!led)
 		return -ENOMEM;
 
-	mutex_init(&led->lock);
+	ret = devm_mutex_init(dev, &led->lock);
+	if (ret)
+		return ret;
+
 	i2c_set_clientdata(client, led);
 
 	led->client = client;
@@ -348,8 +351,6 @@ static void lm3697_remove(struct i2c_client *client)
 		if (ret)
 			dev_err(dev, "Failed to disable regulator\n");
 	}
-
-	mutex_destroy(&led->lock);
 }
 
 static const struct i2c_device_id lm3697_id[] = {

