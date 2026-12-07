Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662994;
	b=L00Vcbrzsw44+elLG8m0n6KWnzZQ5Aty18oGePOJpR1qneuSxWa9QKAR1v9qsNwTYKdy
	 HqzNXsk3HTqQEpt44K4GImFL58DJ1KJDakp93yP5rdw+EG20aAuZrY1Ef/ilM/PJueGlQ
	 fdNh3RD91pGmehDsmJJMkrdGoBlE5OBXXR+Z4yVT+cNJuvOmbYPVc3bgbW7F6Fm+Jr4UT
	 K4JaBMsp5wqvGbxqYyIE5w1Re6NUouNRD77p2t18COGfKDhzsgjC//AjCxB1E7Y1nBslg
	 PuID7lpK0XmfqxYwMqLusQdhW4e5A+LC9mnH7w5Rlvqn/EosB6jzM6etcpTMti9sVFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662994;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=5K6hXDwhtFEFxIzLRxSAf9BSM7urt+Ulhrl81NkfbWg=;
	b=d1BNZhvsCGltBI3iWH29JMK2DetJHUWf3QIK21Z42Suf7qRUS/VrkZgoyQUILgoTlhfP
	 kIXcJzWVY0vRs3GkUdo92+X8euwfu2tXo5E6OpyTblgCK/4u0yM7nrd2aMj+jFJHg/Doh
	 KYTqs09atSX8pirvpJHM0JHXVH07zKpr/I8g3gTDzUtiOXgTkBak+jYO+b6qv0Qzhc8lu
	 0WwyNthuGHH/BBvQ4NGnk2RTZLNAIRUXoVCj2xnO5O/8N7lvg0pU6pfvaa51lKwa9M6YB
	 xhkwJ3/nqAjdNXlkvxq1XxwHU76OPp9S+lzovk2N2cbKJ96DKDbSh3+0V1EkNuC4png==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=D2BIz+l8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A81606A31D
	for <linux-leds@vger.kernel.org>; Mon,  7 Dec 2026 17:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=D2BIz+l8
ARC-Seal: i=1; a=rsa-sha256; t=1796662970; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Iqa0UNwL28Vfj93uRQD521p5lCd9Vw09y+yuWFOL2qgQMJVqYkjWu6GpcouMzRo/KU1JXxdLZpnEfiynhXnKRxVtxvkM6y+d+NVtEyM+pck57YmYU4HyPiyvYHN/0U02cdxwUBXEPobzW3YyEQQ9QnHrYgkNnR5b83PuBvSQxks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796662970; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=5K6hXDwhtFEFxIzLRxSAf9BSM7urt+Ulhrl81NkfbWg=; 
	b=KfuNpbYD9QH+/QL1lyHirppCgL7lKktKvksW9rDIlyA00/ifOludKAr+kODCQG2rjN8NaJPJT4glMS2P4C8Xj1jPVvCPm/UuUP7ymlXXgNn9LUU1rc3HxuAYzkO5K5quLeA85vTMWomlnJMRM4szYdgdrYN/nmEIWzQQoMTtxZM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=D2BIz+l8LASJxQ9oCboKti62qO/V+v4IlOW60AuUuUhCnFaZ4CuN+6KPLyaPL2qPwvobzjd4jWslADc3ksb98PJ74tuGnev2veqDNNG2aT4iTxT3GKHlI9b8D76iTKWmHi+H9xtiKCOBscBniRCCNGz8VH++tDqMeOCKTPFAV3X/Qzf8ZN1ekmN5QYE4MW24d54lkN/a8U52g4x/Jo2/tdM3INVtXQYUNzd2WzNj+qQs0Fe/BzGRQd7KMxTGN7lB6yzPQt+T+LCfKxr+cJvK4MksFLHolAQlKiVhP2f75Y5OBrR39rdxFUWPeCyEH45ti7UjnMzuEMLe/f7ulfLvOg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=5K6hXDwhtFEFxIzLRxSAf9BSM7urt+Ulhrl81NkfbWg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796662963972633.8804070140847;
	Mon, 7 Dec 2026 09:02:43 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Tue, 08 Dec 2026 01:01:17 +0800
Subject: [PATCH 2/3] leds: multicolor: Adopt guard() for mutex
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
Message-Id: <20261208-mcled-brightness-get-v1-2-d21cdff48269@rong.moe>
References: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
In-Reply-To: <20261208-mcled-brightness-get-v1-0-d21cdff48269@rong.moe>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Dan Murphy <dmurphy@ti.com>, 
 Jacek Anaszewski <jacek.anaszewski@gmail.com>
Cc: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, 
 linux-leds@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Using guard() makes the code more readable and robust, as well as making
future changes easier, so adopt it.

Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/leds/led-class-multicolor.c | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class-multicolor.c
index 89836c2922d6..57319f63c7fd 100644
--- a/drivers/leds/led-class-multicolor.c
+++ b/drivers/leds/led-class-multicolor.c
@@ -3,12 +3,14 @@
 // Copyright (C) 2019-20 Texas Instruments Incorporated - http://www.ti.com/
 // Author: Dan Murphy <dmurphy@ti.com>
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
 #include <linux/init.h>
 #include <linux/led-class-multicolor.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/sysfs.h>
 #include <linux/uaccess.h>
@@ -77,23 +79,19 @@ static ssize_t multi_intensity_store(struct device *dev,
 	int i;
 	ssize_t ret;
 
-	mutex_lock(&led_cdev->led_access);
+	guard(mutex)(&led_cdev->led_access);
 
 	for (i = 0; i < mcled_cdev->num_colors; i++) {
 		ret = sscanf(buf + offset, "%u%n",
 			     &intensity_value[i], &nrchars);
-		if (ret != 1) {
-			ret = -EINVAL;
-			goto err_out;
-		}
+		if (ret != 1)
+			return -EINVAL;
 		offset += nrchars;
 	}
 
 	offset++;
-	if (offset < size) {
-		ret = -EINVAL;
-		goto err_out;
-	}
+	if (offset < size)
+		return -EINVAL;
 
 	for (int i = 0; i < mcled_cdev->num_colors; i++) {
 		max_intensity = led_mc_get_max_intensity(mcled_cdev, i);
@@ -102,10 +100,8 @@ static ssize_t multi_intensity_store(struct device *dev,
 
 	if (!test_bit(LED_BLINK_SW, &led_cdev->work_flags))
 		led_set_brightness(led_cdev, led_cdev->brightness);
-	ret = size;
-err_out:
-	mutex_unlock(&led_cdev->led_access);
-	return ret;
+
+	return size;
 }
 
 static ssize_t multi_intensity_show(struct device *dev,

-- 
2.55.0

