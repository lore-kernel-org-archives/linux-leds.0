Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074365;
	b=HJxdA9LzfagvWaFaVxGM6ufbExO72FEZPwy21d0ErSE4u+9salnzGzgkp80OCGUEkYYQ
	 bV4bAb7G3SW7T/YxWKSbT5YTDheNz1emhBEjn0Ta26es5HkmEIj1HaZjIUJODfx5w8NYA
	 VniBih6fM+qeJvseKufQCXFIYYgR9OX8JblSqjuc+VtUXdPatvWVI1spb0pAp9FSC23do
	 M+H9qvHAmf9hl+PsSV6qkVm2It0fypHV5+e7VFmavapmEcR7Y6Kr957zoqESPbgP5CaCb
	 56v6/c5nHf3OBkR9JTnZlvYIs/u0aOAANcfzImygz6p9JK5aGO/7uj70HucBGdzp2bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074365;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yZpyjT6D94vJKjv6ZoopUkVKMeapo9hlbvp+5AYOVFg=;
	b=FMODDIvCCzqGQ4z6fNOVinG7rGyZkZrKRH8Hd5NIz6K2a9/rrU29uy+KR/kBtVplPznj
	 vJ3SLtxwM/n1qqfSok25tIVdmrKCRRcu0jDBdDc454uhenm5dYzQWD+rwjypPP+TDBXSe
	 CV+QqT4fLKXJsTLtI0rIoanSvVwjoqVY8s+6z0msCo5O+BFQ9wIbJWBd2gtdXa0xsIz4w
	 9F6sv/YwsZLYB+lCRQwIwL/qNObBAJHBy79bsmnhsLYS4nGXwPs3MpgttIvtjBqlU3uHx
	 o01SjlfQP9Z5peqgBmsMwdu/BUs+8mtjlZP5sM5DZ+yrT5nC3SMtSHTXD6xMuu/KXEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=HlJH0EJL;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DDA606A327
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 11:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DDA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=HlJH0EJL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797074360;
	bh=yZpyjT6D94vJKjv6ZoopUkVKMeapo9hlbvp+5AYOVFg=;
	h=From:To:Cc:Subject:Date;
	b=HlJH0EJLyyx3yLRmq2D8f6BlURyMOvDa7KWik3eP97bHRPzMA/TrF/tIuttZ8GtsV
	 F8TwFVA3HVCqgIdrbKLwk68tkPOqQ8PJkuR/6bHEZEWMu/YEFhuCeTW+UzHKyJNLNH
	 tmlOOOXY7TtXWfmk0X4OcESFmlBaHaRJ8lJEPdPc=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 4D181695; Sat, 12 Dec 2026 19:19:17 +0800
X-QQ-mid: xmsmtpt1797074357t1qnni0jm
Message-ID: <tencent_85440BB05978D0E2CE7E922033C04A742409@qq.com>
X-QQ-XMAILINFO: M4BaUEbNGxdpZkTsLGVCEajUT/btSRfJxK2FsGPaooMtHoTDU5tYSUKbaJ9YSj
	 yEsah52mi9zxZAr2/uRUi5bc5qImU7dC/GgGc0X1gDiC64+bFdI/3W4ThG8DxOpaFXJcxOcs0D5d
	 9G0VPNFuLFqhdkUbUWuPvouzWsyEZrtjiC1eAswjS5CILnlLWsBPtQI/4ICQmwzbBA7P5Uq8Q03H
	 yRK62XPlCVTgEfSSOEM+EldbU0MlcQ51Z9dC5pRhJVbSQj8s4qFOF8Hu24RY3EAlu60LudQB33C1
	 tfsYAOfnhk3kjCH2D+0FnG3yf5fHeDQjotSS+jEBO1DMaSsa6UegCRTk7aTiC4Ix9NwgSaiRCuSL
	 TkWbqz+isIp8WPdHdfDbwXhkTQ13FPFGlzGPGN22NB1ERdKJtnjvg4w91qrzhMhcDeYyRJiOo3vI
	 hXp6/qSIIWFhRiS3hLvCaOTsWek6UZBknRwBFBnqsBtcT6whC5R7ADYYsAFvv0JANrtODR29k3pt
	 Wx9jhsbEV/Nwskodc/uXdS9c6flzXP7EfihHulpF0lhDv+h51cM/cZbWuyill6cYSSyHrj8y5mso
	 8yh9p4MslIppWWkXlZ5WDyXXdSyUGbvF/ERf1UWk0JPfEkGyreBC4bwe2YMfS1Ux2Cuhj1taPkWw
	 g+7rcFdWOXQoZ6I3QI2cxP19B1oOf+o0Y53Fiw13D/uBLJE8E5F8gm90BHguMoPmT3iCXKT/cp28
	 v8cUNgIFe2O/wabuTkYd7gFcsr9sYFcXgJlMDM4bhvLYb911y94F4VWHlSDRL8+jRFCMbl3WOEkH
	 w24ZTZ0b+zY3H3x6cl6SxJzTz6R71BfrTVPlzMX7YZ9cwFRBtp8JlJHD3nA8Ox/hVwmC9lUvJGAI
	 veiFUHtgKzIYuVfzpRiHSZZz8BsMGweFkgEZQsAt+ba/mEnXkQ9/CDJBMhX/NOjk3quVU+KIrMgJ
	 t5EmlrG20DE5vvdJSyjN5e0qrYyoV+Ps8+aB1OJ0VGk8eIiUOEfQgpNAnwlYYtJIVDG0W0FEu03w
	 o7LrmujbD5ltql3T2Qwyb523V32+FRNFIss7Gti+UVjtgZgrXdArlz2cCaKVSshqZTBT5NRPwtmP
	 hAi7lYY7pPU486Qe0=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Subject: [PATCH 1/2] leds: class: Reject brightness and trigger writes during unregister
Date: Sat, 12 Dec 2026 11:19:09 +0000
X-OQ-MSGID: <20261212111910.1837712-1-chenglingfei@foxmail.com>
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

led_classdev_unregister() detaches the trigger and flushes brightness
work before device_unregister() removes the sysfs files. A write to
the trigger attribute can therefore install a new trigger after the
old one has been removed.

brightness_store() no longer waits for queued work to complete. If it
queues an update after the final flush, the worker can run after the
driver releases its private data.

Set LED_UNREGISTERING under led_access before detaching the trigger.
Both brightness_store() and trigger_write() hold this mutex while
checking led_sysfs_is_disabled(). Make the helper check the flag so
ongoing writes finish before teardown and new ones fail with -EBUSY.

Clear LED_UNREGISTERING before publishing the LED again so that a
reused led_classdev accepts writes unless LED_SYSFS_DISABLE is set.

Fixes: 32360bf6a5d4 ("leds: Introduce ordered workqueue for LEDs events instead of system_wq")
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested both patches together on Linux 7.4-rc6 (292ac9b693fa) under QEMU
with an emulated SPI device. With the teardown window widened, all 20
concurrent trigger writes returned -EBUSY and no trigger was reinstalled.

Brightness and trigger writes succeeded across two registration cycles
of the same led_classdev. A separate test confirmed that registration
preserved LED_SYSFS_DISABLE.

 drivers/leds/led-class.c | 7 +++++--
 include/linux/leds.h     | 2 +-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/led-class.c b/drivers/leds/led-class.c
index 00be3cb96c00..2f4f68c920a5 100644
--- a/drivers/leds/led-class.c
+++ b/drivers/leds/led-class.c
@@ -534,6 +534,7 @@ int led_classdev_register_ext(struct device *parent,
 
 	mutex_init(&led_cdev->led_access);
 	mutex_lock(&led_cdev->led_access);
+	led_cdev->flags &= ~LED_UNREGISTERING;
 	led_cdev->dev = device_create_with_groups(&leds_class, parent, 0,
 						  led_cdev, led_cdev->groups, "%s", final_name);
 	if (IS_ERR(led_cdev->dev)) {
@@ -603,6 +604,10 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	if (IS_ERR_OR_NULL(led_cdev->dev))
 		return;
 
+	mutex_lock(&led_cdev->led_access);
+	led_cdev->flags |= LED_UNREGISTERING;
+	mutex_unlock(&led_cdev->led_access);
+
 #ifdef CONFIG_LEDS_TRIGGERS_HW_CHANGED
 	if (led_cdev->flags & LED_TRIG_HW_CHANGED)
 		disable_work_sync(&led_cdev->trigger_hw_changed_work);
@@ -615,8 +620,6 @@ void led_classdev_unregister(struct led_classdev *led_cdev)
 	up_write(&led_cdev->trigger_lock);
 #endif
 
-	led_cdev->flags |= LED_UNREGISTERING;
-
 	/* Stop blinking */
 	led_stop_software_blink(led_cdev);
 
diff --git a/include/linux/leds.h b/include/linux/leds.h
index beaf23993063..0882c43e676a 100644
--- a/include/linux/leds.h
+++ b/include/linux/leds.h
@@ -472,7 +472,7 @@ const char *led_get_color_name(u8 color_id);
  */
 static inline bool led_sysfs_is_disabled(struct led_classdev *led_cdev)
 {
-	return led_cdev->flags & LED_SYSFS_DISABLE;
+	return led_cdev->flags & (LED_SYSFS_DISABLE | LED_UNREGISTERING);
 }
 
 /*

