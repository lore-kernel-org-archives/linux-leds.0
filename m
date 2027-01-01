Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770103;
	b=e6bdenNeiK+fAgx0lVvKJ665/BLmArz09FY8Job6qbD/Pts+pn6RkFnwGofhtdNMib/b
	 pUdIQ60uLq/5xfCHO9AUZVcHhnF8tf+cdndfDkvLrrNJWuT1JYta8YMLQ/Bw8rndiBehs
	 RsWJWFGNNqTwR9E67YgxwyfFRU/jXD6JXZ8c8n/Zk7Y1VqPHiLk6pvo7XC7lIkWxBizzK
	 SJliyJiRdyOgX6WQkBESsFPvEIx7dkGb+ETEnVx3/8NpE5NEiD09CLTBZPAxjx+Kfs9fS
	 gjs0HdvtlhIe2koZW2QtDlqtxn7g5+Fzsg+EN6BR5fNTQ84zQzWIqK9FrrXQIUR38Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
	b=4lj6l2g9Y3suwTT/i7Ar81EC693xxutEKgkSczQPwHeEzOlR0g2Ii+gmbkbgKJ9Vp19K
	 B3gqm29oMNBV7PWz1ExXAAl2urk4e/nHOO3+tth7QenSaKvEnPvV7DvUsoUnJm0wc8xz1
	 30Fv94SvCv4O3pujENMM0RKKuzMbB0R4p+1G1FXXkvn7ImSCrrHY6pDdl4SmWG0AIuHaT
	 /TRa4PLYi9SApvY70OMCjUQ7gg7RJReN0YglW57WyXsIUWz92XBK0onUtSDhHaakB8lSI
	 1lZHzC6/GHfZmsFNAo5796FQeeh+ww4lQdvjPJgpeTx+Hdh/FScn+bSFs95Ck/SX8AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LIy5A/Yf";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66D1606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 02:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIy5A/Yf
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59b2ae0f8so10608865ad.2
        for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798770102; x=1799374902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=LIy5A/Yf/WI/tfLL+uuM3a4ix9VBJ8BVFxHkHu/HCEUN70uvVfNGVN82vCBuu0W5s4
         67jp2GYC9/wzu6fOb35h7k2wGHRKMhoLYGg2mlO7jAaMwR4abVKRpKuN3bZstAe8gBtW
         epc+n3hdrBwuzRWVOIxcSShlD9xrjOjVKKd1N9vV6qUow4kwESKTKQYy6U0Vbe1UikLJ
         l5vz5oLNjlqnoCSqGOO9vr4lH8l0Rdm10WApDy0fz3r4HbLYEG3J0rVbHgEFTnenGj/D
         maTU/ly/6H75+Rh4kpSrVCzCuLyxkqVbnvUVKUmWOCIQnERGa/kSOaxSYwIv5c05dKAh
         85Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770102; x=1799374902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=nRl9agibaS2LvjOYpeOK/wsgU5CiLFSgVWFtXhZUm22ZQw91JR4d7OV0Umm4BKyqqv
         TQgOg0uCT/Bd+ErQNbija+l+nRBkIFqCF1KNYOOxp0UgQ0//v77PmjBEfYXmov8PMm4+
         tHtK3qUncsGDKDoUx2rda5kFci1tYss01T150E4DgzavTWAJlBFHjxaP2CGBKn20gYSP
         rgMSAOgM9wcsNrlM0E8H1bL6VoDR5KqCp8lUdE0lP0pWnHoWe8mZtN8aSqZErDzbtrbG
         DkBb2LoNzNXGnd/tdLCOaPDVDM+8ISJLpVPyKEkaZyFN2Y51GHxIvg6p8lD1eURPPuKS
         viAw==
X-Forwarded-Encrypted: i=1; AL+hErFiKkSDBcJYgGGtY1ylh3RIfWiSclvDb43PS2Jzk/LHRPQzkYyMP3eyRph1qHuqg1upejjsaKypmtrJ@vger.kernel.org
X-Gm-Message-State: AB4q+uH9XDe4Vof7cYKUXORjHIdTUuQB4WVYVyVq9LqzWYuYE02hgMUq
	U2boK8uE47+XvTthR1iJdojvE7qOFeY5wqBrndaoAMpjrV5lOLHcowPR
X-Gm-Gg: AZFdTZd2Rw1kZCuINbH433IwYdKA7gDltuU2Z/f2sn7YPmmzIMxOTbhRJ4og1zB9jg5
	cyuHJMA+Cn/+9rPlxczOYoYKx9GKelQ1HeuZTf3PJJGi3Ya994H23iiP8Yu9mK9B8f1lSjcwowZ
	MXCJ2k9Cn4PTw+y9jLcBUlPt5aElEngGEYbpvHvLyfbPw/GPIi8oeB9uMcPfHa+NKnULgnWrEne
	zY2pUIXcvjPWLMi7wWOqX8Ib45Dio249M/OI/CYndktPikGtF3YEyYf5amTIM6u0pIJ0FBkxCZ8
	K3lilnrD6zaT8LON6Lw3Kz22R01rb38CN+dkXdkN2xqIBsX8VyZf3ntCB7MkUlzlO4+T9eZ9I0z
	zqh13AZNHfRWISk5K9ayoaRVAkPX3qewBDGn9XcHH28OhWh4Bbp3oqr0kGAYcUkcHlT6vgj7wV8
	aEg1XbTOLBiuHtZUYwVmviA3rX35LCkO4WieO/VHidLzBq6723OcTFbaRcYOUYkRkjARP1NdB7h
	NJSB58Al6MbIsXF4sJdEriVAnG1U9ef2AXzaceKDdQXdmddUTtwNkCbWferlnH3nuaBrPAROb5+
	J3rJphr96na+ILTxot7yjeRDKmwQbWK57gcdc+0LfweL79+HQg2HWQ5f5iNpN/sEsRZ7gZc=
X-Received: by 2002:a17:903:32cc:b0:2f7:2bb0:95e7 with SMTP id d9443c01a7336-2f771b01ebamr421520725ad.0.1798770102113;
        Thu, 31 Dec 2026 18:21:42 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm188408705ad.5.2026.12.31.18.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 18:21:41 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: stable@vger.kernel.org,
	Piotr Kubik <piotr@kubik.pl>,
	linux-leds@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-kernel@vger.kernel.org,
	Junzhe Yu <junzheyu1@gmail.com>
Subject: [PATCH] Revert "leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE"
Date: Fri,  1 Jan 2027 02:21:38 +0000
Message-ID: <20270101022138.1392-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229110708.623785608-1-junzheyu1@gmail.com>
References: <20261229110708.623785608-1-junzheyu1@gmail.com> <b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl>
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

This reverts commit 26e15f2558f66b6747ef981df8054d0d92d01b60.

GPIOD_FLAGS_BIT_NONEXCLUSIVE is the deprecated "shared GPIO" path of
gpiolib: when the line is already owned by another driver,
gpiod_find_and_request() returns the descriptor as a borrowed pointer,
without taking a gpio_device reference or a module reference of its own.
gpio_trig_deactivate() and the request_threaded_irq() error path of
gpio_trig_activate() still call gpiod_put() on that descriptor, which
frees the line under its owner and drops references the trigger never
took.

With a line owned by another driver (gpio-sim plus a consumer holding
the line through the chardev) and two LEDs wired to it, every
"gpio" / "none" trigger round clobbers the owner's label, marks the
line free, and drains the gpio_device refcount; the eighth round dies
with:

  BUG: KASAN: slab-use-after-free in gpio_device_find
  Read of size 1 by task repro
  Freed by:
  device_release
  kobject_put
  gpio_trig_deactivate
  __led_trigger_set

Piotr has confirmed this and reproduced the use-after-free of the
gpio_device independently. The SFP sharing described in the reverted
commit message does not work in mainline anyway: sfp_probe() requests
its GPIO interrupts without IRQF_SHARED, so when sfp owns the line the
trigger's request_threaded_irq() fails with -EBUSY and the error path
frees the line sfp still uses, and when the trigger comes first sfp
fails to probe. The gpio-shared-proxy mechanism is not a drop-in
replacement either: it creates no proxy for "trigger-sources", and the
proxy hands out the real line's interrupt, so the sharing Piotr wants
needs more work on top of a revert.

With this revert the trigger fails with -EBUSY on an owned line, as it
did before the commit, and the owner's line is untouched.

Link: https://lore.kernel.org/linux-leds/20261229110708.623785608-1-junzheyu1@gmail.com/
Link: https://lore.kernel.org/linux-leds/b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl/
Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE")
Cc: stable@vger.kernel.org # 6.12.y, 6.18.y
Acked-by: Piotr Kubik <piotr@kubik.pl>
Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-gpio.c b/drivers/leds/trigger/ledtrig-gpio.c
index 3b3e686..fc911df 100644
--- a/drivers/leds/trigger/ledtrig-gpio.c
+++ b/drivers/leds/trigger/ledtrig-gpio.c
@@ -86,8 +86,7 @@ static int gpio_trig_activate(struct led_classdev *led)
 	 * The generic property "trigger-sources" is followed,
 	 * and we hope that this is a GPIO.
 	 */
-	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources",
-					      GPIOD_IN | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
+	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources", GPIOD_IN);
 	if (IS_ERR(gpio_data->gpiod)) {
 		ret = PTR_ERR(gpio_data->gpiod);
 		kfree(gpio_data);
-- 
2.53.0

