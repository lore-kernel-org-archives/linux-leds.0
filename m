Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886628;
	b=yeI0Mi3Hu6uV+9DR/X7hXdE68BpMFsHrjjQNFq+62Y5IVUpw6w5LBIqWZ2Y/J6xJikSz
	 xrIFjryThO3fdzPZMgdgqVE7IdzCBUcciLY0HaWyny6hR2GL9V9kztZYj+oZ2GyDTdSwu
	 CvS/fhVAw1J5ViUrhSAa7h9rCz9CZNx5FWxKRSbp5MEmSb28upavD4qZCNsje6K7hyJyM
	 g33msMMkI+Ozxwoff2MufMHmbDECZ5h+JzqZAVZMpgFwZaN4HmsYYiGBlC9VULDaywWEC
	 Q3d4qr7OHJeXinqJYuBFqLXc8SyHMajduHM5iunFDLzAc82C9SNcZR9SXeXx2Y9EsRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886628;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=9DoALq3L0Y0sYK36yz9LzdVaCeYbo5M/7YmM0ic5GTg=;
	b=LhGCFyv2WkekEy0S9khdJ0AEqDqQtsi5pTM6FXqcysOshNiHCV3Lew5mXi01ZqOK5iH/
	 CioW1cGrEamV+IibzCIoh/ufkfQjaGxXTQLKmnpzlV6yOHoGbD5ZXXfUH8ysEjXVxj0KW
	 ZuQgocdBMgONTjzZNild2MsVAiJvHKYmhA2JjAv4XPe22qrsCDnHjAyBXHEu9xhyehn+X
	 oaAuyt93SnU2NRNOoxAGRRR9JmZB/nGzXObOFZR8QGjy7R8cj059tx83Im7BZE5iPtmM9
	 1IUAcPagVBipJQ5e9Hk+iRQ3EwmHrhe1IjiUbKyVdGINPO34Z1XE+vWi91Df24HvdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=S6quay69;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA09606A31A;
	Thu, 10 Dec 2026 07:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=S6quay69
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706afda12;
	Thu, 10 Dec 2026 15:10:21 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Linus Walleij <linusw@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: [PATCH] leds: rt8515: unregister the LED before destroying its lock
Date: Thu, 10 Dec 2026 15:10:12 +0800
Message-ID: <20261210071014.3929190-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25ec9ecf803a1kunm1acaf7187fa41
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGh8fVkofHk9NS09KHh4fGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=S6quay691cdUdgDIyU9dhv65aMVPuy+PDVzbyWF0gt0LSFxZum/rmB1gHjRaGIDSpEH3qsWJXuH0oB47D7DtvPaJ27yOYq6lntClB5v7mAoheoqCHpa+R4tisdTYtsNIvNmCufOzHsT4UEJkf71NhFvJPdTREg2E1p3dc1CRK7s=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9DoALq3L0Y0sYK36yz9LzdVaCeYbo5M/7YmM0ic5GTg=;
	h=date:mime-version:subject:message-id:from;

rt8515_remove() deletes the powerdown timer and destroys rt->lock, but
the LED class device stays registered until the devres list of the probe
is released after remove() has returned.  Unregistering it switches the
LED off, which runs rt8515_led_brightness_set() on the LEDs workqueue;
that takes rt->lock after mutex_destroy().  With CONFIG_DEBUG_MUTEXES=y
every unbind prints

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  WARNING: kernel/locking/mutex.c:625 at __mutex_lock
   rt8515_led_brightness_set+0x25/0xd0 [leds_rt8515]
   set_brightness_delayed_set_brightness+0x4b/0xa0

Without CONFIG_DEBUG_MUTEXES no warning is printed for it.

Until the class device is unregistered its sysfs attributes are still
there as well; a strobe write in that time arms the powerdown timer
again, and the structure holding the timer is freed shortly after.  The
ordering was already pointed out in the review of the single-GPIO
series for this driver.

Unregister the LED class device first, which also drops its devres
entry, and shut the timer down instead of only deleting it so that it
cannot be armed again.

Fixes: e1c6edcbea13 ("leds: rt8515: Add Richtek RT8515 LED driver")
Link: https://lore.kernel.org/r/20260913025029.34B121F000FF@smtp.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (KASAN, CONFIG_DEBUG_MUTEXES=y) with the
leds-rt8515 and led-class-flash modules built out-of-tree from the
7.4-rc6 source, a stub platform device whose two GPIO lines come from
gpio-mockup, and the strobe switched on before the unbind.  Unbinding
the driver gives the warning below in 3 of 3 boots; with this patch
applied, the same sequence gives no warning, and the driver still
probes and strobes as before (1 boot).  The patched modules build
without warnings and checkpatch --strict is clean.

A reproducer is available privately on request.

[    4.899879] ------------[ cut here ]------------
[    4.899881] DEBUG_LOCKS_WARN_ON(lock->magic != lock)
[    4.899883] WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa5d/0x1510, CPU#1: kworker/u8:3/52
[    4.900761] Modules linked in: leds_rt8515(O) led_class_flash(O) lc_dt(O)
[    4.902340] Workqueue: leds set_brightness_delayed
	...
[    4.906196] Call Trace:
[    4.906305]  <TASK>
[    4.907842]  rt8515_led_brightness_set+0x25/0xd0 [leds_rt8515]
[    4.908093]  set_brightness_delayed_set_brightness+0x4b/0xa0
[    4.908331]  set_brightness_delayed+0x1e6/0x220
[    4.909083]  process_one_work+0x5a7/0xcf0
[    4.910042]  worker_thread+0x30f/0x5b0
[    4.910391]  kthread+0x1dc/0x220
[    4.911530]  ret_from_fork_asm+0x1a/0x30
---
 drivers/leds/flash/leds-rt8515.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/flash/leds-rt8515.c b/drivers/leds/flash/leds-rt8515.c
index 8570db842aff..54dcf9d2f0fd 100644
--- a/drivers/leds/flash/leds-rt8515.c
+++ b/drivers/leds/flash/leds-rt8515.c
@@ -371,7 +371,8 @@ static void rt8515_remove(struct platform_device *pdev)
 	struct rt8515 *rt = platform_get_drvdata(pdev);
 
 	rt8515_v4l2_flash_release(rt);
-	timer_delete_sync(&rt->powerdown_timer);
+	devm_led_classdev_flash_unregister(rt->dev, &rt->fled);
+	timer_shutdown_sync(&rt->powerdown_timer);
 	mutex_destroy(&rt->lock);
 }
 
-- 
2.43.0

