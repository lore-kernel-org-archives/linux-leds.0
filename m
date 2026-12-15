Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316122;
	b=JXosU2ZkNpjhGqVFCdxkolFFBLiutPMj31bU/J9T5P04fsY82WgERBd8dI1nV7CHMpGv
	 JJ2v5xr3vqw5UsZbXIiOMhAiRXygi9HwjSju1o6GUhgbaHsmVyWvtHTi5sA15O03q2y5/
	 tN/ti4iN/x9LZC+Yvu82HGVVIx07S4v3ZQQ86YoPpV0D8OVhXrh+lI81ymaRW6oSTiINE
	 nhPi/cAWI4raU20H+2YB1svODNKmqaq7WsEtsWgso1KH4tXXxuZmdko8mDB5ZYzvoULFU
	 nNdSYg0XuIBIX96sfnrWDl40W3WjviaIt4pxrN+boZJCkfGXe2E1DUnt6tsN19/TlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxqLiQaCHDXOS7gtRaxQdrnTennr5rVwsGKL5lHf404=;
	b=Bunz6UhOX8jf3LKSGJ8SBeY2TjTooD08mVjxJi7v9mC+cbUA6F5FryVgukcD+0GqzRTm
	 4E+Wkk+m+ea0XkTnJ8+h7MPAtluF+B2R2lqU+fmIQ8yxU60TOSNSKQID8DOqWx1OSiOj9
	 BeaFTSFrqPofq+HD1FNQQB2sfOrguOuE/XjdYd2EoUagiVLmPCX/jbADOB+U7Nsxja9Nw
	 0Qlgwtv9b1I8ydjAyVBAc1yl4zRJbltxwtgjaR/iTDILc1PW/yZHIzTzUUjjXw/S2JkrZ
	 0JSvdNlyY7zNIhSdLOutKMTphp47ZYu4yhHuKzv/yhOUbvN7S3OsGxGIiY+NK4cNnRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRIR5763;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DF6606A31F
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 06:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRIR5763
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so48339eec.0
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 22:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316121; x=1797920921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxqLiQaCHDXOS7gtRaxQdrnTennr5rVwsGKL5lHf404=;
        b=BRIR5763T9s0jgcV+QjMT9A3uF76O5Sh8TbvDMKX5dvWma7XBOpac+u6lYCihJnZAy
         W27mAVC+RvJAZiXhi7HdQx4NKMMI5foHHM4CoQPxCa3vmKoKpFlTbsr4PHmIDYmcbpbD
         W72OSoh6sfUM6RDd1wJBWeqbxJQyTdfzCZYTmwaoUZHkPhtH/mUyf6BRrmCYbPcl7viy
         pvbdMr8s9CKxqnZOvqk7p7nyoQpbqkRJT3MKTwNcJUs/PSyJdKCkydsn9ERPVYy1aePw
         SRuolhz7PsI+TwmY0d9OAUyeCQ5FnH6J0tUYN9nWdLwTu6V6PmpLedW4mUU6kJaA7UEX
         r/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316121; x=1797920921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxqLiQaCHDXOS7gtRaxQdrnTennr5rVwsGKL5lHf404=;
        b=b+J0d0SS7YDRSBYQOM8vyveDmrggygT7ZFud9GzC81XikTzo5XEPsbX7XssPtALR5m
         fCQSn0Q1k8Qpz/bYAUyydL7tYrIILuvNqoqdmBpO1Y6zsp2slDUfVqIDmFh/qVRZPpSf
         fXMYEAHB3Rck/WWnUzSzE6MPheySsh8xg96qcMRNqM44TGFChUw3tAbin9hLNxsqDDQw
         iFfo+AWQLzkXY0UQgwCizKKDY9voIIpR5nW40CJ+aKnWmlf8CckZn88rjniqAgF4WXed
         ib/rWzQWIm+5nkE1T5T2Tv6RxasegJnpjbEKtfMoup7sNnbRJfg873CeF4gmz7tvpgtC
         sEyg==
X-Forwarded-Encrypted: i=1; AL+hErGHff0hMfIL9f/v2U1sejCJO0tEOVakVFNYrjA8MJeZW1lXLLFsluiW6mp0ebtYDYHzVS+xqxsyfB4Y@vger.kernel.org
X-Gm-Message-State: AB4q+uF64BqpPrX4Yv1I2/8cy6sYNNGZOPDxJeL1UsDBgRYIy3vaxmJY
	UrqTJk9WwQgWvMSlCbvsOYOJ1YV2MEjr4l7o0U5Mtkkacvy3abwdhWARQWoJRsu1Xu4PBlbJ
X-Gm-Gg: AZFdTZfIosax6SgTjNlasEP0FimTvSrK60jAUc1IE6EiM4sTsNvMJ4Ibcup5+1OMYCz
	yaPDvKxyTzeTlFqA+h/mbUaIuc8Zgxq8WBY5lKtV2f7HdWqCobEUmr+0/8VxV12hooBNUhdbgeU
	AmJG1JTdvnKxud5RyRQ+QQR0wixx/4I5WKtvQtMiaRLt5KhCWEwwzHSfJSGWeQ5Y8RE6jYtcHbm
	ijz2H7hyCM5sFE3+HXzFHzJyBfp+Fhe1H4W9nAqX1tVe/aedKkFBSxUWDsJDiUdeD+W9IAzNezw
	GMqYyraNZMogUw1E3YABy1MEHymC63o3S/rPKfUDwizSDQH6N5J1ODOkXrJsYhB5v7vn5ax4361
	MenvH7NAORkGA3u6KDNA2zDN0EphU5htbzAtgp+Hw0dcWhnNbjj4PubR88REHkx+u2LFU+fWg1O
	oeqmA3Ytio/y4UeYqRZN2fzEy8CHyfgFaoUBrzkKceKeHqAqaGmqRwePJ5GPZkCT+gUeempmPyB
	RX8zdRYTQ9L+7ykvARY8RlbBnTxwr+FPHuVjFNbmWHOp7J5OuYYAipJQZ9Y5L3Z8w0X4CcDsgEu
	20lBa4ddmwIzxdbNlm6Nkm8bED8OdqjvHDnu9oD/dbqLqs+nY06wyCO2Ys3Ekg==
X-Received: by 2002:a05:7300:3203:b0:387:312c:1d5f with SMTP id 5a478bee46e88-38a40ae2996mr1545946eec.21.1797316120836;
        Mon, 14 Dec 2026 22:28:40 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm2421176eec.26.2026.12.14.22.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:28:40 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Florian Eckert <fe@dev.tdt.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] leds: ledtrig-tty: Fix double free in ttyname_store()
Date: Tue, 15 Dec 2026 14:28:35 +0800
Message-ID: <20261215062835.3268931-1-flashhhhha@gmail.com>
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

Since commit 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with
completion"), ttyname_show() and ttyname_store() take no lock. They
reinitialize the sysfs completion, wait until the worker calls
complete_all() at the end of its next pass, and then use
trigger_data->ttyname and trigger_data->tty.

This does not keep them apart from each other. complete_all() wakes
every waiter, so two writers of ttyname can both kfree() the same old
name and drop the same tty reference, and a reader can print the name
while a writer frees it. Writing ttyname from two threads at once
triggers:

  BUG: KASAN: double-free in ttyname_store+0x1cc/0x310
  Free of addr ffff888101738d80 by task ledtty_test-sta/303
  Call Trace:
   ...
   kfree+0x25c/0x5c0
   ttyname_store+0x1cc/0x310
   dev_attr_store+0x58/0x80
   sysfs_kf_write+0xf2/0x150
   kernfs_fop_write_iter+0x3a7/0x570
   vfs_write+0x6be/0x11e0
   ...
  Freed by task 302:
   ...
   kfree+0x160/0x5c0
   ttyname_store+0x1cc/0x310

Nor does it keep them apart from the worker, which runs again 100 ms
after complete_all(). A writer that is delayed that long can free the
name and put the tty while the worker is using them.

Protect ttyname and tty with a mutex again, taken by ttyname_show(),
ttyname_store() and the worker, as before that commit. The sysfs
callbacks use guard(), so no return path can leave the mutex held. The
completion has no other user and is removed, so reading and writing
ttyname no longer wait for the worker and no longer fail with
-ETIMEDOUT.

Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
This applies on top of the two ledtrig-tty fixes in for-leds-next,
c9c2bd69ced6 ("leds: trigger: tty: fix overflow in ttyname show") and
78dade4e33cb ("leds: ledtrig-tty: Fix memory leak in ttyname_store() on
timeout"). It removes the timeout path that the second one fixed.

The worker keeps mutex_lock()/mutex_unlock(), as it exits through goto
and cleanup.h asks not to mix goto with guard() in one function.

Tested on for-leds-next 0e99ba6ce299 in a QEMU x86_64 guest with KASAN,
lockdep and PROVE_RCU, using the tty trigger on an input LED and ttyS0,
which the serial getty keeps open:
- Before: two threads writing "ttyS0", "ttyS1" and names of no tty to
  ttyname, and one thread reading it, give the KASAN report above
  within seconds.
- After: 120 s of the same (about 4.3 million writes and 2.2 million
  reads), then 60 s with another thread switching the trigger between
  "none" and "tty": no reports. Writing and reading back ttyname works,
  and the LED blinks while ttyS0 transmits.
- I did not reproduce the race with the worker; that part comes from
  reading the code.

 drivers/leds/trigger/ledtrig-tty.c | 38 +++++++-----------------------
 1 file changed, 9 insertions(+), 29 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index e73fb8e5be53..626e8f7ec59b 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -1,9 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 
-#include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/leds.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/tty.h>
 #include <uapi/linux/serial.h>
@@ -13,7 +13,7 @@
 struct ledtrig_tty_data {
 	struct led_classdev *led_cdev;
 	struct delayed_work dwork;
-	struct completion sysfs;
+	struct mutex mutex; /* protects ttyname and tty */
 	const char *ttyname;
 	struct tty_struct *tty;
 	int rx, tx;
@@ -41,30 +41,13 @@ enum led_trigger_tty_modes {
 	TRIGGER_TTY_RNG,
 };
 
-static int ledtrig_tty_wait_for_completion(struct device *dev)
-{
-	struct ledtrig_tty_data *trigger_data = led_trigger_get_drvdata(dev);
-	int ret;
-
-	ret = wait_for_completion_timeout(&trigger_data->sysfs,
-					  msecs_to_jiffies(LEDTRIG_TTY_INTERVAL * 20));
-	if (ret == 0)
-		return -ETIMEDOUT;
-
-	return ret;
-}
-
 static ssize_t ttyname_show(struct device *dev,
 			    struct device_attribute *attr, char *buf)
 {
 	struct ledtrig_tty_data *trigger_data = led_trigger_get_drvdata(dev);
 	ssize_t len = 0;
-	int completion;
 
-	reinit_completion(&trigger_data->sysfs);
-	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0)
-		return completion;
+	guard(mutex)(&trigger_data->mutex);
 
 	if (trigger_data->ttyname)
 		len = sysfs_emit(buf, "%s\n", trigger_data->ttyname);
@@ -79,7 +62,6 @@ static ssize_t ttyname_store(struct device *dev,
 	struct ledtrig_tty_data *trigger_data = led_trigger_get_drvdata(dev);
 	char *ttyname;
 	ssize_t ret = size;
-	int completion;
 
 	if (size > 0 && buf[size - 1] == '\n')
 		size -= 1;
@@ -92,12 +74,7 @@ static ssize_t ttyname_store(struct device *dev,
 		ttyname = NULL;
 	}
 
-	reinit_completion(&trigger_data->sysfs);
-	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0) {
-		kfree(ttyname);
-		return completion;
-	}
+	guard(mutex)(&trigger_data->mutex);
 
 	kfree(trigger_data->ttyname);
 	tty_kref_put(trigger_data->tty);
@@ -204,6 +181,8 @@ static void ledtrig_tty_work(struct work_struct *work)
 	int status;
 	int ret;
 
+	mutex_lock(&trigger_data->mutex);
+
 	if (!trigger_data->ttyname)
 		goto out;
 
@@ -277,6 +256,8 @@ static void ledtrig_tty_work(struct work_struct *work)
 	}
 
 out:
+	mutex_unlock(&trigger_data->mutex);
+
 	switch (state) {
 	case TTY_LED_BLINK:
 		led_blink_set_oneshot(trigger_data->led_cdev, &interval,
@@ -293,7 +274,6 @@ static void ledtrig_tty_work(struct work_struct *work)
 		break;
 	}
 
-	complete_all(&trigger_data->sysfs);
 	schedule_delayed_work(&trigger_data->dwork,
 			      msecs_to_jiffies(LEDTRIG_TTY_INTERVAL * 2));
 }
@@ -326,7 +306,7 @@ static int ledtrig_tty_activate(struct led_classdev *led_cdev)
 
 	INIT_DELAYED_WORK(&trigger_data->dwork, ledtrig_tty_work);
 	trigger_data->led_cdev = led_cdev;
-	init_completion(&trigger_data->sysfs);
+	mutex_init(&trigger_data->mutex);
 
 	schedule_delayed_work(&trigger_data->dwork, 0);
 

base-commit: 0e99ba6ce299a80dee3bc03c5f1789ae3aacfca0
-- 
2.43.0

