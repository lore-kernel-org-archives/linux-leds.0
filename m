Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063073;
	b=LuTwej2c/B7UxTNKEZ7L/G/o6VGD8NjOyR64RfV9JKotEymSFn+g2gPBmrCiS94v0hxk
	 AH02y8PV/5KtNfZtQd1X4WhXnpqcfqBYUy9J9+Odk+88+FvPhL5DlH9VeqFVFP3QMaONo
	 4GMoM4VPPK5P7U5T5Z/Q+A83JJpAktDXz/fwOmJi6PioyrMoLvY4gopEdZGi5soBypO1a
	 iSAcJ4nHK4HQyHoulBElosPeeVKMusJpjxdldtkXboo8oAyOJvnp0fNsabVAO3w60Duai
	 O2BxaFte9QP7amDalebMSWJEzJtV9+vQVZgpzVJjaqo0cYyIzk5NaUuLTVHYEiZ2JaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063073;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=67A0xF5wEhkyIk6Y71ytEfUxm0oBWdZNyPHimTNAbEg=;
	b=qmlqOahPJzZssrkpkEjtBLTSP/n8TqV0FJvaq392ZY8IzcxfS9BoJsJynQc/hDp5sCpg
	 hB4adO7hrzYPE4gTUWu8EzvZ75FZBezsvwPC3XWCtf51z0Lmoc19HuojTrvj1YXbZpgnH
	 On8sHJUmQgTCtLA6EFNguettd4HV6KApEVwJwZJLT6E/dniYEJ7aNv+339QWu2N3MIlPE
	 CkIIXFjqdWURXq3a43gl8SsKtX4xEFQlYruDVQdgmPogSr60hOx5Zjxi5yjqzGCgwsqUq
	 a5dZtUP7mS9O4N0avu2CFQLhPblGjuP5nj33koxrX57ZEPhXSWKBCcEnXOvRdEPgFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=u8nJ0DCi;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C62606A31A
	for <linux-leds@vger.kernel.org>; Sat, 12 Dec 2026 08:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=u8nJ0DCi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797063063;
	bh=67A0xF5wEhkyIk6Y71ytEfUxm0oBWdZNyPHimTNAbEg=;
	h=From:To:Cc:Subject:Date;
	b=u8nJ0DCivh0XDG1IvKa17HO9ikDK8d2PCK34AkExQp/7aPjX5haiMsWV+SjzQk0ec
	 CRGftfLip8kXJ1JcYKhNd9hphtMNaAx+M9JskF0GvXH1PcqL+42qnw2vT6crmT9ihn
	 B2TOvVHwSLHKIFlQPWf2ElbBYPoMq/4nv5vr8Gds=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 2C098828; Sat, 12 Dec 2026 16:11:00 +0800
X-QQ-mid: xmsmtpt1797063060trvsgewkq
Message-ID: <tencent_6A4B1CD78F1EA40E588ACEA06800B62D8F06@qq.com>
X-QQ-XMAILINFO: NhmQchj2HcYZoDAqJn7PVQxVbIQVQdnPRnxgcX5YyJNohfFuZ6WQtGnyslnH5L
	 1KdSkh5A5y0d61th4gMmQZPUEx3uqnYfSsI8+Xhgb4NLg9XET7oVaYkHxVC1ODYT9oCX9xujl7le
	 JZUhR+vjAnGYnu8exA/amI6TLijrtU0AG3Ja5pmxXtHWHOWkbr9YwU3DrGApRzcqZBv7Zw57M+nY
	 cm2+PSSimqvr/CrU8F6gSWNRj6LNqb6kIfCMZgvgw6QIcdKfnNYwRVraniTLIgX18h5CjPtq+vjp
	 fvRSwOkOlwcSsgECXRC6Ge7Px64VaUXZJR4VGF9fg+KeqoH1YeGxZgL+j3MDJ/oc+hYCjhE0TzLG
	 TPwJdae/w9FxBw+h3mZbfSVxtXDHTcEUExD7sLY1cZYxuohf2PRpcanicjyupNlW7oF2HzDhuEUw
	 UXhAV3kETXskYwZJ03wIzbaiKm1+lFI2D/haicO31CtFNBiEZfLq8bIiRpLjG2hSo8wMuIoi8GqP
	 Y+3E2MlneGi24XrRmLiWHJ8/Tj2JpTW6C8XS2qgaK+AAUM6NSvRcFspAxHGwjdpzOBDCwSsTENWE
	 5rUYbAP8CmdyMSIErGUzz+oUgyhbZItSev2YzO6xgrTBhjL9bz45qXK/OSN/bu1Xgr715JqWNHVM
	 AzJHNhQTrwc9Bsm4uB1rCechK6ykWjbIGpeXeq7svVu/Dm4NUAOrygOHHn3ilG6wwQzGr20c0crh
	 P6Io0mz7SMEHRwF8sbpN80Jz3IQFORC0U34W2K8PvwtRR8VUm0uOD2GX2fVbIvZbYNpkAlNdDmAD
	 oK6hbbvdUabhtUF/5jnjQDJSd+eqGUNE4mkZpqqsFoNSsWm73NjoVsRP7bLTrWZiSgbI2jkL8uTi
	 jcGqK7ytLuwf9BXD+Z+XGz6Hnzchj+5v0DL7mQAahFLWnsa7fIpvw6X+ystbNU/6McaP58rAOLQ3
	 l+je0ibFe+A02VF/r/lg/hk93tZqkQfCPAEvRzF7rt9RDandkNv/i3Spcdl40lPnF+VY1mWoTwMC
	 UF0FpwHf8V0FPamtiGSYHG7em6urOB/0tfyUn3P07N6z1GChTsJmrb5nzrPbng06tQFl+/GTqra/
	 fbYdjdyC0eTP1GGhtRicQvUZGpLzKJoJlDR7hZ
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] leds: flash: leds-qcom-flash: Fix premature mutex destruction
Date: Sat, 12 Dec 2026 08:10:55 +0000
X-OQ-MSGID: <20261212081055.905437-1-chenglingfei@foxmail.com>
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

qcom_flash_led_remove() destroys flash_data->lock before devres
unregisters the LED class devices. During unregistration, the LED
core can queue a brightness update to turn off the LED. This calls
qcom_flash_led_brightness_set(), which acquires the destroyed mutex
in set_flash_module_en(), triggering a warning with CONFIG_DEBUG_MUTEXES
enabled.

Use devm_mutex_init() before registering the LEDs so that the mutex
remains valid until all LED class devices have been unregistered and
their pending brightness work has been flushed.

Fixes: 96a2e242a5dc ("leds: flash: Add driver to support flash LED module in QCOM PMICs")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested in QEMU on Linux 7.4.0-rc6 (292ac9b693fa) with
CONFIG_DEBUG_MUTEXES=y and CONFIG_DEBUG_TEST_DRIVER_REMOVE=y. The warning
occurred in 3/3 unpatched runs during the remove/re-probe cycle after the
first successful probe:

DEBUG_LOCKS_WARN_ON(lock->magic != lock)
WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x899/0x1180
Workqueue: leds set_brightness_delayed
 set_flash_module_en+0xfb/0x200 [leds_qcom_flash]
 qcom_flash_led_brightness_set+0x101/0x200 [leds_qcom_flash]
 set_brightness_delayed_set_brightness+0x7c/0x140
 set_brightness_delayed+0x228/0x4c0

The device stub sets leds_count to zero on entry to
qcom_flash_led_remove() to bypass a separate out-of-bounds read
in the V4L2 cleanup path. With the same stub and init script,
the patched driver completed probe cleanup without the mutex
warning.

The reproducer is available privately on request.

 drivers/leds/flash/leds-qcom-flash.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/flash/leds-qcom-flash.c b/drivers/leds/flash/leds-qcom-flash.c
index 4e62a21..e33718b 100644
--- a/drivers/leds/flash/leds-qcom-flash.c
+++ b/drivers/leds/flash/leds-qcom-flash.c
@@ -923,7 +923,9 @@ static int qcom_flash_led_probe(struct platform_device *pdev)
 	devm_kfree(dev, regs); /* devm_regmap_field_bulk_alloc() makes copies */
 
 	platform_set_drvdata(pdev, flash_data);
-	mutex_init(&flash_data->lock);
+	rc = devm_mutex_init(dev, &flash_data->lock);
+	if (rc)
+		return rc;
 
 	count = device_get_child_node_count(dev);
 	if (count == 0 || count > flash_data->max_channels) {
@@ -964,8 +966,6 @@ static void qcom_flash_led_remove(struct platform_device *pdev)
 
 	while (flash_data->v4l2_flash[flash_data->leds_count] && flash_data->leds_count)
 		v4l2_flash_release(flash_data->v4l2_flash[flash_data->leds_count--]);
-
-	mutex_destroy(&flash_data->lock);
 }
 
 static const struct of_device_id qcom_flash_led_match_table[] = {

