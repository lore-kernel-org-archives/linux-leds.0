Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806771;
	b=w28wDrbahgWSJsJWbSMgbI+AcRNtJvp0pa+n38sdYzqkmw10QdCXwbPsAa2usc2cVsq4
	 j7REKV/2tWKU/S4H4NY/0aIwuv4b2wB4ntwxRlKCv/C7cSoOJiPr4ajng6G+erhvXFd3p
	 AL5ejkqR699vfbx8cfE0+YkEDUCsK3lu3uyoB/OmDAgX8jOngiy0Gy8Us19SycbqKGSjT
	 b2aM9otZdRjH0JuXR6fI8fQ8OvpHldqwS+WlT494EQJvpgLt4/ZAKStZoCD4FiI1UVpfe
	 KlBuHfOuKJtC68p0KunraOvWGIfTfenvXXPqKTucIdzD5SKK4RwrA7GCvgnzWDE3jXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806771;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=QVf9P/X1Q1SrwZpuM5nB+jd8WpwKzLbolDifmrKye9o=;
	b=Rz3httNicSR/BukZSgNRV7juq1aCT0glCalE76jAnApzvvlrXcJY6U3BL6gJjsDyneW2
	 hPtKTRfYOfxgsgXifG03Jb+XLgbJ5f11Ap+2RtW/HmTV4VoWSJZ8Z/OW7KCVVee9ft1Dc
	 tOTI0y8kqLJ1hoi/Wx6FRNhBLEtnp7IrLXCZATUU7SaQYDQJixD9c4IJb7dbHYtU5rkdB
	 FdZT+IYxyNIQrXZ85HzCQmXWBWNtyYsuSc2+SWTkq2VYSlpjiaY5fh5W7P5LJTjjaU4GT
	 rlyJTyEa+10SXJpsXpocqG6ulVJasSENlrbsCzgDgwT+/II/rLw+KL3via1Je0R10EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="N7chW/Rc";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB00C606A31D;
	Wed,  9 Dec 2026 08:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB00C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=N7chW/Rc
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7049db3e6;
	Wed, 9 Dec 2026 16:59:26 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] leds: tca6507: cancel the work from devres, before the LEDs
 are removed
Message-Id: <4668F3AC-C018-4A60-8571-556DA4A22156@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 16:59:16 +0800
Cc: linux-kernel@vger.kernel.org,
 Griffin Kroah-Hartman <griffin@kroah.com>,
 Andrew Davis <afd@ti.com>
To: Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 linux-leds@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a076f6903a1kunm7eb586a53b632
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTRgYVk8YHxlOT0kaGU5PT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=N7chW/RcT1HSlwwoxpZveGDFQ6viY/CjY20T4uAE1lhBOo9v4BHltJrAuYgq/9BX0kcJMDX1Zfk1+a2ZLcswS4vl9TU9PKFuFo/dnD8nZ2LoghNgJiv32tr/Wza+nuVdYEvL34vkvSFeRt0ZuKdxR5UVd1HPsetBcYQvVGe33tM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=QVf9P/X1Q1SrwZpuM5nB+jd8WpwKzLbolDifmrKye9o=;
	h=date:mime-version:subject:message-id:from;

tca6507_remove() cancels tca->work with cancel_work_sync(), but the LED
class devices are unregistered later, when the devres group of the probe
is released by i2c_device_remove().  Unregistering an LED that is not =
off
calls tca6507_brightness_set() with LED_OFF, which goes through
led_assign() and queues tca->work again.  Nothing cancels it afterwards,
so the work runs after the chip structure it is embedded in has been
freed: tca6507_work() dereferences tca->client and writes to the I2C bus
through it.

KASAN reports a slab-use-after-free read in assign_work() when the =
driver
is unbound.  An excerpt is included below the --- line.  It was
reproduced on 7.4-rc6 with CONFIG_KASAN=3Dy by unbinding the driver =
after
setting a LED brightness.

Register the work with devm_work_autocancel() and drop
tca6507_remove().  The cancel action is then registered after the chip
allocation and before the LEDs, so on release it runs after the LEDs =
have
been unregistered (covering the late queueing) and before the chip is
freed.

Fixes: 1b5c2fa7081c ("leds: tca6507: Use devm_led_classdev_register() to =
simplify remove path")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=3Dy) with the leds-tca6507 =
module
built out-of-tree from the 7.4-rc6 source and a stub i2c device with two
LED children.  Setting a LED brightness and then unbinding the driver
gives the report below in 2 of 2 boots with no_debug_objects and in 1 of
3 boots with the default settings (in the other two the worker finished
before the structure was freed); with this patch applied, the same
sequence produces no warning or KASAN report (1 boot).

A reproducer is available privately on request.

[    6.967460] BUG: KASAN: slab-use-after-free in assign_work+0x49/0x1c0
[    6.967466] Read of size 8 at addr ffff88800b37c0c0 by task =
kworker/0:1/12
[    6.967468]=20
[    6.967471] CPU: 0 UID: 0 PID: 12 Comm: kworker/0:1 Tainted: G        =
   O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    6.967475] Tainted: [O]=3DOOT_MODULE
[    6.967476] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    6.967506]  ? assign_work+0x49/0x1c0
[    6.967510]  assign_work+0x49/0x1c0
[    6.967513]  worker_thread+0x213/0x5b0
[    6.967517]  ? __kthread_parkme+0xef/0x110
[    6.967520]  ? __pfx_worker_thread+0x10/0x10
	...
[    6.973678] Last potentially related work creation:
[    6.973679]  kasan_save_stack+0x24/0x50
[    6.973682]  __kasan_record_aux_stack+0x9b/0xb0
[    6.973684]  insert_work+0x32/0x100
[    6.973687]  __queue_work+0x748/0xaa0
[    6.973689]  queue_work_on+0x7c/0x80
[    6.973691]  led_assign+0x113/0x160 [leds_tca6507]
[    6.973694]  led_classdev_unregister+0x16b/0x170
[    6.973698]  release_nodes+0x5a/0x90
[    6.973700]  devres_release_group+0x149/0x1d0
[    6.973703]  i2c_device_remove+0x6c/0xe0
[    6.973705]  device_release_driver_internal+0x220/0x2f0
---
 drivers/leds/leds-tca6507.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/drivers/leds/leds-tca6507.c b/drivers/leds/leds-tca6507.c
index 07c8f8deeed8..a72836726585 100644
--- a/drivers/leds/leds-tca6507.c
+++ b/drivers/leds/leds-tca6507.c
@@ -73,6 +73,7 @@
=20
 #include <linux/module.h>
 #include <linux/slab.h>
+#include <linux/devm-helpers.h>
 #include <linux/leds.h>
 #include <linux/err.h>
 #include <linux/i2c.h>
@@ -733,7 +734,9 @@ static int tca6507_probe(struct i2c_client *client)
 		return -ENOMEM;
=20
 	tca->client =3D client;
-	INIT_WORK(&tca->work, tca6507_work);
+	err =3D devm_work_autocancel(dev, &tca->work, tca6507_work);
+	if (err)
+		return err;
 	spin_lock_init(&tca->lock);
 	i2c_set_clientdata(client, tca);
=20
@@ -764,20 +767,12 @@ static int tca6507_probe(struct i2c_client =
*client)
 	return 0;
 }
=20
-static void tca6507_remove(struct i2c_client *client)
-{
-	struct tca6507_chip *tca =3D i2c_get_clientdata(client);
-
-	cancel_work_sync(&tca->work);
-}
-
 static struct i2c_driver tca6507_driver =3D {
 	.driver   =3D {
 		.name    =3D "leds-tca6507",
 		.of_match_table =3D of_match_ptr(of_tca6507_leds_match),
 	},
 	.probe    =3D tca6507_probe,
-	.remove   =3D tca6507_remove,
 	.id_table =3D tca6507_id,
 };
=20
--=20
2.43.0

