Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853040;
	b=xrsY6iu920TGZaibPLL5jI2HdQzVUSXIKF+7etd1+M9dO4wj9BoQ8nUBLsyw1tfV5eXv
	 JqxkO8kY6/Ba1Y9GpBq9kvqPAY7pOxs3uho5oFBGaj0CABCPS0i4mTyc8amRpn+OfqDLd
	 mL6TRCSNDA11Aqr1bl14/IrFh9R0YJlNcUeAhHG0PYcyC2Ob2P9M+e0imi/ER1v1JTO2J
	 IwpM4ZLEtR6ZgnFJAWrbDswTZPISnXLlDBsiwuPKWvMrKXpseZCltabUIxfpDO20K9TWW
	 Z9r8iDQ654GeRhuWwFiOaEF2zTWaWbxO6uSHRJ6NBmfZXjiZhdVEuCQwah6b8xJyL0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853040;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=qUgxpcceIkAVS1IQtZCc1kycGd+ocO6TctU1ksuhbIs=;
	b=uX4IzSCL+7uxjnUMJlJfxeOM2zlHzxr0I31VeHakPrCmSLLQKoRo2xRAATwbVVqUArNV
	 82c2tIxzRlO6xceIFz+EftH74W5mPosP/evfZm5Wmlg9tsiS0UpeHfTSEeadeTKyowYI/
	 D+pjKyB2NwqVzKD3WBAa2V36w4FgWexMxcwi3G4Gxc+rmyMhkM4N+7S4J3BHvY9eB7UXn
	 fRYjq3nIHZWNQ1W4BNkLdPwoYjGHS6iC5kNSREdsJ8RUDHvupmd+mWuwxJGEvLYOII+8h
	 6uMZWQM4fBVs6Re/QCwlXCXLYEiZofNkW3pXKioIyF6xIKItgUP4AT/JmHl0rSyDGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=J2Nry0vd;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF26606A323;
	Wed,  9 Dec 2026 21:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF26606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=J2Nry0vd
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70599296a;
	Thu, 10 Dec 2026 05:50:35 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-leds@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shreshtha Kumar Sahu <shreshthakumar.sahu@stericsson.com>
Subject: [PATCH] leds: lm3530: fix unbalanced regulator disable on unbind
Date: Thu, 10 Dec 2026 05:50:31 +0800
Message-ID: <20261209215033.1109758-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25cc96fd003a1kunmfc7924bb5f9fc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0pLVh8eTEseHU4ZHRofGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=J2Nry0vdbNmTwrfKqruIBM7Nh9tKNYL6OgArdmeLOBuHIB3sI05HDyMudxlxoeBjZFonESVp7bCUV+JFfCVfdxvOLauLgmkAPFHFc2edCKoYstTFg2NrL41Si/VnJHpTz0dzlFtpAYHb6t01wStIxuSs5i9+zMD/49EU3qBjagA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=qUgxpcceIkAVS1IQtZCc1kycGd+ocO6TctU1ksuhbIs=;
	h=date:mime-version:subject:message-id:from;

lm3530_remove() calls lm3530_led_disable() before unregistering the
LED class device.  lm3530_led_disable() reads drvdata->enable
without holding any lock (drivers/leds/leds-lm3530.c:210) and then
calls regulator_disable() (:213).  The brightness and mode sysfs
attributes stay live until led_classdev_unregister() runs, so
lm3530_brightness_set() can pass the same unlocked drvdata->enable
check and call regulator_disable() as well.

Both callers then disable the same regulator consumer, and the
second call runs with enable_count already at zero.  Unbinding the
driver while another CPU writes 0 to the brightness attribute
triggers:

  unbalanced disables for stub-vin
  WARNING: drivers/regulator/core.c:3265 at _regulator_disable
  Call Trace:
  regulator_disable+0xa3/0x100
  lm3530_remove+0x61/0xb0 [leds_lm3530]
  i2c_device_remove+0x39/0xe0
  device_release_driver_internal+0x220/0x2f0
  unbind_store+0xb1/0xc0

Fix this by unregistering the LED class device first, so no
concurrent sysfs writer exists while lm3530_remove() disables the
regulator, and by serializing lm3530_brightness_set() and
mode_store() with a driver-level mutex: led_classdev_unregister()
itself issues a synchronous LED_OFF write, which must not race
with sysfs writers passing the unlocked enable check.

Fixes: b1e6b7068f02 ("leds: add driver for LM3530 ALS")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4-rc6 (commit 292ac9b693fa) with KASAN, lockdep
and DEBUG_* options enabled.  leds-lm3530 was built out-of-tree
from the unmodified driver source; a stub module supplies the i2c
client and platform_data that probe() needs plus a fake "vin"
regulator whose disable operation sleeps 500 ms to widen the
unlocked window; the stub only provides the environment and does
not call any of the driver's paths.  The reproducer writes to the
brightness attribute on one CPU while unbinding the driver on
another.  With the unmodified module the warning appeared in three
of the unpatched runs, once in two of them and twice in the third:

[   14.933642] ------------[ cut here ]------------
[   14.933649] unbalanced disables for stub-vin
[   14.933654] WARNING: drivers/regulator/core.c:3265 at _regulator_disable+0x14e/0x2c0, CPU#0: sh/97
	...
[   14.952021] Call Trace:
[   14.952682]  regulator_disable+0xa3/0x100
[   14.955959]  lm3530_remove+0x61/0xb0 [leds_lm3530]
[   14.956601]  i2c_device_remove+0x39/0xe0
[   14.957150]  device_release_driver_internal+0x220/0x2f0
[   14.957870]  unbind_store+0xb1/0xc0


With the patched module, running the same test script unchanged,
the warning did not appear; the brightness hammer loop completed
and the driver unbound normally.  The patched module builds, and
scripts/checkpatch.pl --strict reports no errors or warnings.

A reproducer is available privately on request.
---
 drivers/leds/leds-lm3530.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/leds-lm3530.c b/drivers/leds/leds-lm3530.c
index e3f25f3b626a..1c5f47362a9c 100644
--- a/drivers/leds/leds-lm3530.c
+++ b/drivers/leds/leds-lm3530.c
@@ -141,6 +141,8 @@ static const u8 lm3530_reg[LM3530_REG_MAX] = {
 	LM3530_ALS_Z4T_REG,
 };
 
+static DEFINE_MUTEX(lm3530_lock);
+
 static int lm3530_get_mode_from_str(const char *str)
 {
 	int i;
@@ -311,6 +313,7 @@ static void lm3530_brightness_set(struct led_classdev *led_cdev,
 	struct lm3530_pwm_data *pwm = &pdata->pwm_data;
 	u8 max_brightness = led_cdev->max_brightness;
 
+	mutex_lock(&lm3530_lock);
 	switch (drvdata->mode) {
 	case LM3530_BL_MODE_MANUAL:
 
@@ -344,6 +347,7 @@ static void lm3530_brightness_set(struct led_classdev *led_cdev,
 	default:
 		break;
 	}
+	mutex_unlock(&lm3530_lock);
 }
 
 static ssize_t mode_show(struct device *dev,
@@ -383,6 +387,7 @@ static ssize_t mode_store(struct device *dev, struct device_attribute
 		return mode;
 	}
 
+	mutex_lock(&lm3530_lock);
 	drvdata->mode = mode;
 
 	/* set pwm to low if unnecessary */
@@ -392,8 +397,10 @@ static ssize_t mode_store(struct device *dev, struct device_attribute
 	err = lm3530_init_registers(drvdata);
 	if (err) {
 		dev_err(dev, "Setting %s Mode failed :%d\n", buf, err);
+		mutex_unlock(&lm3530_lock);
 		return err;
 	}
+	mutex_unlock(&lm3530_lock);
 
 	return sizeof(drvdata->mode);
 }
@@ -472,8 +479,8 @@ static void lm3530_remove(struct i2c_client *client)
 {
 	struct lm3530_data *drvdata = i2c_get_clientdata(client);
 
-	lm3530_led_disable(drvdata);
 	led_classdev_unregister(&drvdata->led_dev);
+	lm3530_led_disable(drvdata);
 }
 
 static const struct i2c_device_id lm3530_id[] = {
-- 
2.43.0

