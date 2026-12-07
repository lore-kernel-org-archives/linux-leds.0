Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663006;
	b=i2IAUv3Uysyo+JUEgIm96ZlmELc4V3Z3XXxkkiVkvEuk4EuPxW5P7EvY0o4MQZitoGTf
	 YUh6R9w7n9WYHd4JyhF+raM+vVjflqqRydJuaPj3CoxlvSovHh0vHrmLnQwYZoN1JX8NL
	 jRuLJuswY0+43E6I4IIPTIOuj6im2PX/WBOoRDAAYWD0U8HOcxmpQoZzS3ef4nCpaQxXk
	 ES5TojXKxdguBPeqH1lpScZZRq6vD6sRrAlOCsOebhEShYuB5XQI80RSkiP/396Y+szs7
	 8Jw0zFXW4MdkUqzhNguEa687FZ3z7Cwg2ZPWx8nMnZpvLGWqoXVBCd5mcGSNvwlbPRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663006;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ihngPhbTehhZVNZiao/xA9QBT90DSmyJ9oKBDYJj2fo=;
	b=oJQSX0mUP6wNkNHSEAO/uSC31AiZeYbELjslSBeZF/opyHVMJhbO/7ejsjDXAYFS8WJb
	 73PgUEInZ62TfLhGcx/u8Oom+MFo7SmwoYWFNFF3h71ihd4/oUsX5xP2zKvs4ZlDXzsZY
	 3a4/Poo9hExkDL2RWPb+i4NBjfEdOMwJQXCyyeh2Iv/VEqPyZrIM73Z3sL9w9bha+STbJ
	 BwwKNMdLlfRK1ZFdrAC7AD/Swmv+PlsgxwSmRKak0X85VCGBHKiFDCyHWWEyQoc3T3MUY
	 EoyYolzNQBi5K/qd7c+yNbhS3WCjSOPW41LTFyzb/6U+X2dauiFHkM8ZQxN1mTebZng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=iMVqOaay;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90743606A31D
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=iMVqOaay
ARC-Seal: i=1; a=rsa-sha256; t=1796662975; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=M84iAQfNyz93tlmAPQHXAz1ZkCuZWmZdBDacNZJa9uJdsOtMYf7U8dqDjQ+DshjCNT1ge+qRs/VQWl2ucUMbyIKrSNTYB25Ao5wSKg8uCniVGGYOBHJnx8J3H9x5V239F1/9smNjGtPWN6jRsZu2HAiPnTnHdpmBPaKiHXAvaB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796662975; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ihngPhbTehhZVNZiao/xA9QBT90DSmyJ9oKBDYJj2fo=; 
	b=Ld9NW4jQpw2kx6VVY6arEE1EaXlX99xFVl+n+ov/bDXcOiGRy+Os/5JDPEXSo2sEPkOAabMZ5oNyi4v63RNAtH6DSHVNkKUXu0t0vbWHaUpPzy+TfwjTqU0gPhmQBohlhSTHOMHfqoAAnamxdE+gwGDAL6Cd2Xqt+9S6fegNAXA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=iMVqOaayRoN9VeBx9TcSJP+ZkCUd2bhn61zB5t5cEUinQaBWfhaL5Xs8Z4rKTx0FFGJZ3Ocyq/cIM59LdluKAkZM6flKBRKk51I2eqRvL5dOoiqnqtbe6vVf1FYpDvdxT4BkTwBYeARpAcYyBvqJJQ14WHUMx3tq/5x9o5ZvWBCOG5evQBeXVMM197tzT7Vyo6sQLC9UublKkeR+5sSP8m6iomhR4YFFCRCLm6XXQhI56A4vYTP0+m2bvnioW5a/T7NRD5FSFJbQGjsJtZlPgxk+z1v1kdzz6vEwOTvFqShjp/QHrgtZKLJi8DGqkfuNRq5M5obede80xeRvKR3rUw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=ihngPhbTehhZVNZiao/xA9QBT90DSmyJ9oKBDYJj2fo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796662967296575.6353899774615;
	Mon, 7 Dec 2026 09:02:47 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Tue, 08 Dec 2026 01:01:18 +0800
Subject: [PATCH 3/3] leds: multicolor: Align behavior between "brightness"
 and "multi_intensity"
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-mcled-brightness-get-v1-3-d21cdff48269@rong.moe>
References: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
In-Reply-To: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Dan Murphy <dmurphy@ti.com>, 
 Jacek Anaszewski <jacek.anaszewski@gmail.com>
Cc: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, 
 linux-leds@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The LED class attribute "brightness" has some character that is missing
from the multicolor LED class attribute "multi_intensity":

- becomes read-only when LED_SYSFS_DISABLE is set
- removes the hardware control trigger on write
- read returns -ENODATA when a hardware control trigger is active

IOW, the "multi_intensity" attribute has the access to hardware, but
escapes from the LED core's access gating.

Additionally, the attribute does not call led_update_brightness() on
read, causing a lot of drivers to have to directly manipulate
subled_info[].intensity on event without any proper serialization,
rather than caching the event and deferring the update to the
brightness_get() callback. Note that writing to the attribute goes
through led_set_brightness(), so the divergence between the show and
store callbacks is quite confusing and inconvenient. By calling
led_update_brightness() on read, drivers can stop manipulating
subled_info[].intensity and get rid of race conditions.

Fix these issues by aligning with the behavior of the LED class
attribute "brightness".

Fixes: 55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class definition")
Fixes: 96b4ddd6d2d8 ("leds: class: Remove hardware control trigger when writing brightness")
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/leds/led-class-multicolor.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 57319f63c7fd..0976659c321c 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -81,6 +81,9 @@ static ssize_t multi_intensity_store(struct device *dev,
 
 	guard(mutex)(&led_cdev->led_access);
 
+	if (led_sysfs_is_disabled(led_cdev))
+		return -EBUSY;
+
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		ret = sscanf(buf + offset, "%u%n",
 			     &intensity_value[i], &nrchars);
@@ -98,6 +101,8 @@ static ssize_t multi_intensity_store(struct device *dev,
 		mcled_cdev->subled_info[i].intensity = min(intensity_value[i], max_intensity);
 	}
 
+	led_trigger_remove_hw_control(led_cdev);
+
 	if (!test_bit(LED_BLINK_SW, &led_cdev->work_flags))
 		led_set_brightness(led_cdev, led_cdev->brightness);
 
@@ -113,6 +118,13 @@ static ssize_t multi_intensity_show(struct device *dev,
 	int len = 0;
 	int i;
 
+	guard(mutex)(&led_cdev->led_access);
+
+	if (led_trigger_is_hw_controlled(led_cdev))
+		return -ENODATA;
+
+	led_update_brightness(led_cdev);
+
 	for (i = 0; i < mcled_cdev->num_colors; i++)
 		len += sysfs_emit_at(buf, len, "%u ", mcled_cdev->subled_info[i].intensity);
 

-- 
2.55.0

