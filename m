Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790268;
	b=oWPvmsRaAqV/5szHl/PyuNnQe4teT8jTMHatQJD1ehowepBc/u/RvhIViJzE0/2J4Z4/
	 Xqz3y9fK3JWmCrroHn/kmi2W1+djacvTCwTu86jOpfPHZ2nVkfGdowMQNXkt5Q1BFrlOF
	 BtjDDBgTQ06o0stoJk7k6g/2u7gaO5fSsJmLZSpy6I4QhKamY4T4cbV0hlPv8jN0NjDOC
	 AsyPPhdxaprnPFYnJ5um2CXKJ7avnWNhyccny55vDHvRqu+qyOVLPNb8MZouqQtc2FapX
	 9unuAoWOlOJkMi1++o+0eek/DrS/JrRSb/5jvREgIBIgS7oBHj86+QjgMHtMFKQ3BGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Dgagu9hFQGyhhceoqfpdToBgE2nOLClc5nOdKukApYo=;
	b=wp07G5AHXrMRbLiWUABHmIciFIxkoRscNY4Z/HqkXSZxa6Zu5Roy/Muusp8liPEWBqNG
	 HXUwuAIrnMbj1tF1ozf0ISnmVoSHmQgbwA3PDTuZSMmNMDCfB5C2eACZMhplKjevB9aob
	 lDyW+fHdJSlfvYyXAtCQtrWiY3KoQdnbQVzGW//8tnIuuKZ9MxpjdeVwORGrtxdh9nphh
	 KSUlQwAsvrsyGi4nvyBneGj+6I6zjEiRy/GUZLeFYdssZuhiJNbcm6jliqruRmJatpVCq
	 ZFRyoSBQIvKx8z6jII9K78XtUFjULJa7i2oucudXuielvh9SuK+kwk0U+kgmc6OpaZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfkqhX2I;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0425606A31F
	for <linux-leds@vger.kernel.org>; Fri,  1 Jan 2027 07:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0425606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfkqhX2I
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3be8dc1fb10so55936851fa.2
        for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 23:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790266; x=1799395066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dgagu9hFQGyhhceoqfpdToBgE2nOLClc5nOdKukApYo=;
        b=xfkqhX2IpU6Wf8zPYADj5DZkCTWhYiu6cSOjcaBy3Yw2rJ1qdpBHIKoJ/Q3VOhWRSr
         3lK3ZnCm+kkGbbyQpbkvmw9qbbV+xAMLvfvumBueTzheBbn6tIIX7yNyd2WGVYztoNlB
         pb+HOv+VYV2yIVyPWmCyEN0ePVyEKYvCymF4mEPyoq1oAOuAa96vl/ROWJGXOv8hbkOV
         XXS4y8ipJufDcv7NUCJ4PvVZdcIoJE95LaaVVodOgoj0vUkjSTIjGtvJU2PTqdWAYooW
         kbWDbTzdk0+6jGkV28k8A1A4jJevyW4BS97T38VkBNRWAcqe7/LpZqd0hjxPS6CMJ4q+
         Yd5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790266; x=1799395066;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dgagu9hFQGyhhceoqfpdToBgE2nOLClc5nOdKukApYo=;
        b=M0OiavuZdRm/4uF6Lq8YUoi6oPqe+jgQ2kT7qST7wOANH7qVGoQEqwQ3qe6ZbTgqQu
         7tKip2xS2uaD+z2rhDl13o/JkPLRRFPol5WzOVCw1T19r5YSc98oWlVChMny0RIMrfW6
         RWQtkbOgsDMEtEsFsunK+LqCikd1e2h4uTyaWkoOH+DSjlaH87MBbTjCmjUbxu8n9eA+
         U4spel/SPnyib1/P8tf2HIs8w4LK1/mbONZPvy/7yqYo32t70sNHr8HroYsexNkMqVG0
         /zGTxlrtWeXpNqtUw40Rf/WzztBL+igS3ydtz7nHvOxHENPJP98BZ8FrXkgAvLn5ISpr
         3Gvg==
X-Forwarded-Encrypted: i=1; AL+hErEk76o2j3RdQAU4d9V+NM1YCuoQ5rsTl/pGEmuzuzveirKNdOUzG7E9UP2nqQVVnCwFPoMyyGlRZ1vI@vger.kernel.org
X-Gm-Message-State: AB4q+uFZF5rGdeyMnD8ogFCjXhFV0jQDiRazF9Zcs0zwT6b5vZI7d4QC
	1/W6AIWI5kYN024skwG1foXx2i0y+1nqNnTCCMcBQGqE/Pq5g/8VytRt
X-Gm-Gg: AZFdTZcqe9RC5w9R324hz4OvJ/NH4Q6y7qhcUrRx3ZxbykIQQjpzHtFTKKO79D+SqxZ
	bpTj2DA0IfjtmlvgXcUsDpuf1DEpgnhVQjFpOoqcKhWfxrq6lAyO4SKllwZ2G+3qt6OyhR++AbS
	g9/Vf7Gn7rZNUOJLYRowjzYEZYrwqXv/2p6x/lN+ukq9GyrKSj8DFejY7XLhvh66K3JaHbJoa2N
	smdOAqBF6oQyF20RsIspyovw8bup/TiJOFZnIF1Bucn4Yp70oYNVLCurEPshUJkfNFOCIYTt0OH
	jenJ6CWXBLRuoELe7hdO7Qg2CFtqhyY440X/YPtoCEj7eWGnZFnXirCHJBNhcrrPYZOwohuFd8l
	LU6Q3oM3l2MxzCpjfT+RNIsY9wO8fiHJdO8tMj1rosVhMCUiT0xv8UKw1w4O5EXGptT37IWn0ek
	o82pS02KPVRJvBWFZq1ukMTpLsWdjB/CNQUZXGAoIWwfKwk+SPEmYycFD3ZbVcnt7lQx2+2H2He
	EDC/hLkZ+sAymL0dnts9JvG4Vj3Mvy0UAYrbeUXSCgZ1amUQz/WMsiHMNgvy6pglWtmM8qx4+PO
	Z9/KeDltaexqHnjJ2OmTSctb6LZ/46LTncMc9f+4RJzUY83tNTPqpzTiUIwNYTpF/iHvfIVQ
X-Received: by 2002:a2e:be09:0:b0:3bc:dcd8:2aa8 with SMTP id 38308e7fff4ca-3c253b5a7bemr64304531fa.14.1798790265837;
        Thu, 31 Dec 2026 23:57:45 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:57:45 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-leds@vger.kernel.org
Subject: [PATCH 2/2] power: supply: chagall-battery: keep polling after I2C errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.176-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074556.176-1-liu1298662399@gmail.com>
References: <20270101074556.176-1-liu1298662399@gmail.com>
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Chagall status worker returns before rearming itself when its I2C
read fails. A single transient error can therefore stop periodic
battery updates.

Rearm the worker on that error path without changing the last known
status or reporting an unobserved change.

AI helped review and draft the changes. QEMU/KUnit injected a
status-read error and checked rearming.

Fixes: fbc1d056d3f3 ("power: supply: Add driver for Pegatron Chagall battery")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 object and Tegra30 Chagall DTB; QEMU/KUnit status-read
failure and rearm. No Chagall board test.

diff --git a/drivers/power/supply/chagall-battery.c b/drivers/power/supply/chagall-battery.c
index a7bdc6eab972..bdeb4e48c9e4 100644
--- a/drivers/power/supply/chagall-battery.c
+++ b/drivers/power/supply/chagall-battery.c
@@ -165,7 +165,7 @@ static void chagall_battery_poll_work(struct work_struct *work)
 
 	ret = chagall_battery_get_value(cg, POWER_SUPPLY_PROP_STATUS, &state);
 	if (ret)
-		return;
+		goto reschedule;
 
 	state = chagall_battery_get_status(state);
 
@@ -174,7 +174,8 @@ static void chagall_battery_poll_work(struct work_struct *work)
 		power_supply_changed(cg->battery);
 	}
 
-	/* continuously send uevent notification */
+reschedule:
+	/* Continue polling after a transient I2C failure. */
 	schedule_delayed_work(&cg->poll_work,
 			      msecs_to_jiffies(CHAGALL_BATTERY_DATA_REFRESH));
 }

