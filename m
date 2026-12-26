Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798315848;
	b=fb1f2uW+uI8aEhPQtYu/ZjMx4Wr6UvYPN5zSD0v08baPdwy1aYndlMT6iIJDHMF12M17
	 6RR02mghSpD5g2RUhgGp4V4WmuKzbCVsk+X4+M0QGY/lv7a8tK5AweF9WAij2We8+FUNu
	 znMjnhZKjTYQMQHHBBDMLsMi+SXjA0v7IMydmhcUfEvq+prJHvCDILFo73iFHzT/r0Yax
	 ID8UPCnzy+MGdrLQzbZ7HMcGzALyP4ZPethjoNfT5HvMw1UxfIrsZRd46iMLXnWPvPVe/
	 wAWgXCWHtXtiOoZ4pnk36mhaG/z+VqWVwwJxWohwtdyj4S7sunBHNUFHHfZk+h9p0/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ux38o8+QUlzbTkwoi/M6+IYeLCjk80mpZItgPmRYMks=;
	b=ZEF5o/dnPNgBwOzJj5F1IrRb33xqGg4giX4Nisxub+r2Tlx38zyx5MLWgJCyELB9VUjT
	 0Vlfi4GTyPwrP6WQ6lPRHFj6Cr49u5gViDQMmHR9SbQDdsKecZPwLLwlE5rUatzKHROA7
	 VHSmHXOsR/jN0FPWVJ93+SEgOli7Uy4z4gjiMVr1rJDGcYItXTjVC9OL8gooRiwTTNSXH
	 GMevS3dU2kco+Z6g9mBwR7uuWQyidTaltUYpIJi1D3aIcFl6FUyzkZlRiaGuvkY+fcluj
	 rK/i83Nh2B0SmOmauRtLfusKu0IYj8C8FkyYUsoVS+HcixWS7YAtlTK9uBq2J/znfvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ry6Quu6A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53F1606A31A
	for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 20:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ry6Quu6A
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso2618577137.3
        for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 12:10:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798315847; cv=none;
        d=google.com; s=arc-20260327;
        b=TDGlx4hDHpZsbfY23T0YVAv22td3VTaGB6FjC5cUQ05A7ICcV5psJe3jm0bIqNEicN
         F4VrPwTLzCHBKVWY+JRdX3rwjJ35djCL0Pz44hTnZYddroH3xX440WZhEIC0XuYtfxlT
         lMKY7Y2+zJdDlSM4+jwiS4ndChMNXxtd95rom+6C0s6kuXRy3RVMRVr2Zbv/3hPDlIdT
         0gKOeTzuTv/M6jnc7rNaZpkoam/pXRbRNalJzk/Vb5xavcN1s3AkD1finNS/10qmC8gy
         0zY1+NqlYrpmB9zSQ/tvutzi/aCa3ggjp5Q9jLsv6zAZB8XWVr4jWU3QPqP0m5nKILZG
         rFgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ux38o8+QUlzbTkwoi/M6+IYeLCjk80mpZItgPmRYMks=;
        fh=zHLjg+Fkv2yqbJsYDzsnNKk5VNKWN4GMixTTMYQ3clo=;
        b=AAQg9mALlzII1hTSOO4Xe7vaxI50tO7hkKAa0I7v7EtWhIqAkkU1NtKim0H5P4VEzd
         M42MeiCg76uU+xE+h64/5VySiRQqfbaRXhByqp1MDdDQ5bWhHverDwoNAmE+ESSPIwkI
         aTuUSmSsjWmPY0Xsh4BUv0tQu79uPbASFBWhVr79WsHnIpv5Gbcnjgxs2vzy2wFFxBrP
         Cgh3QL29CEFM2GAwCKSCc2r1aYHR3+7WHdGHX4ladSJwkAcI2iOQE3BL863Xo8ft6c3o
         pds/77i7BxjrwBumy9YWChnE82zSveDpUZMeTk54LvjqFnS+Wv3qgTiJ4k3uXRgsvIQW
         XHVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315847; x=1798920647; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ux38o8+QUlzbTkwoi/M6+IYeLCjk80mpZItgPmRYMks=;
        b=Ry6Quu6Ay5MgnqaFzffFQtAzOIyJF9VuNTds9OMvERtwp8VXvdrJ1MC2iln23DIUMW
         xN0sZHqirVML5+MfFrp2e8iQyrQblyN+0LJc6Lg/oSaG+jvPfhkBhPA15tCp0tiTFi+G
         KTL/Rk+g0XTP02RJQiNeLEOt8h7RF/YFDATgwIyBJFuwlN822bGcTmUrBtCuShrSTVWx
         qBWQQDMjs9/8m7RuyslXJtjeSnhEwzNx5SvtIBZu0gqKHNB96vExNBnnYRXL3E+5egOI
         TTftq791pi0STy3+qPOYqPq3vD3Z5GGKXfpjAO3YDIF6w79tVE6JXOyj7cT7YAkLyi0D
         gjPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315847; x=1798920647;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ux38o8+QUlzbTkwoi/M6+IYeLCjk80mpZItgPmRYMks=;
        b=v3hviB6C99VLMKdcvBZJs9m5tZfysMsMdwAPyS+o9wFaJd5njcPT1+3oGRO8af89ae
         loCX9l1QJOlXkAhgTgB4mUeDBn9/+XqDcIN5jrllWwnNN67Wnh87+M9+qeEeJeB/FlPz
         pnC0+3iU5JbzeGGnnQVTlz940Mjr77X8SV7L7NZgiX6gFuhmORSYBTZ67gLB2lfrmVhv
         NfwKOhFUOjs8NxK+HSl4momcCsN7b69rKdWeP9NC6kVvs/ojp8t8XCxcJQAwAb2oJtQD
         IEDvebEGs/09Qw9bvbTV6c3t2IzPBr/YYEYS4VLYPRrf2FUAm0ozRoYAThS5kd2qLt02
         4hEQ==
X-Gm-Message-State: AB4q+uG9jN40ho4Ou2T9y50yGiWUs82iFvgFdPNstIwxUSu5tweehhgF
	8eiR5gAhKrxzdKE0PdTjer/XemzebJ4DwR9Cegzujols844ObJJAuDuwNnXFwxpAaQULTjRApdB
	4gti8eYRkMWaIhcIfhLJigHizxNBL0aA=
X-Gm-Gg: AZFdTZf44NwGSfYT1ZeDFZk7buYRjWdtnnGCFSsB0EYZgkYYFNd5pZXlibwZscXTb7h
	aMjVYDV3/Lld8SrhzsMmN/AUsXkU7bCefMCkjNct3sOwoFhwOrbXLDRf4E0TVhTMvLqf/lXdtEz
	YsC5IR/DlU4YvLpnDXy6vPFOCf3jw7+8EJBkbHfY/N++njlv0ty6MJlLZo9jHoFSGmwG+BhWBUC
	SHzesNcSA7iHkvaf+0CErFrOVt2vTERBi67DJfQUfHXEWVC5AiqqUvxu3vQJnWkwOLPWGUyO8k3
	KBS6nkzKExKJKS2z0JXMv48XCWubskycsKctn/6zEpWMwDuE9yrDplSHTscTXKioLSLKFHN8vPp
	nJDAaWcxcFz9dL2EeMrUbN75DN8Q6o81rn5hzya4aN+T1xaUvBKVsdLZw0/b6Jpfd815xRhY7oH
	BhA9oGQoPYbxK4VaiLI+E8dvGErKnXbl3mhnugK2Eg/ZcmUlaxlZCT+WKCdAg6g7D0g18lIkD4
X-Received: by 2002:a05:6102:2b87:b0:7dd:b2b7:394 with SMTP id
 ada2fe7eead31-7ddbffd934fmr5532094137.6.1798315846654; Sat, 26 Dec 2026
 12:10:46 -0800 (PST)
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
Date: Sat, 26 Dec 2026 21:10:35 +0100
X-Gm-Features: Aa3M54qwpB1s8dBL9uJv93_Tla7IL0gv6xkkzw2La22YKWD4I2DaI7AUqK7tAdg
Message-ID: <CAO7O_xgA4SyNFniMfHVbJtgFrVowFhYQfjgRPdm1w7DBcoOZYg@mail.gmail.com>
Subject: leds: class: Request for 7.4.y backport of LED registration ordering fix
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Armin Wolf <W_Armin@gmx.de>
Cc: linux-leds@vger.kernel.org, Griffin Kroah-Hartman <griffin@kroah.com>, Rong Zhang <i@rong.moe>, 
	Dmitry Rokosov <ddrokosov@salutedevices.com>, Alexey Romanov <avromanov@salutedevices.com>
Content-Type: text/plain; charset="UTF-8"

Hi Armin, Lee and Pavel,

The initialization order in 9557aa813897 ("leds: class: Split
led_classdev_register_ext()") in for-leds-next also addresses a boot
Oops I saw on a Lenovo Yoga Book YB1-X91L running a local Linux 7.4
kernel.

The Yoga Book worker can find the Crystal Cove pen indicator by name
while its provider is registering. Turning it off requires deferred
work, but the LED workqueue is still NULL at that point.

  Workqueue: events yogabook_work [lenovo_yogabook]
  RIP: __queue_work+0x1c/0x6b0
   queue_work_on+0x96/0xb0
   led_set_brightness_nopm+0x4c/0x70
   led_set_brightness+0x7c/0xe0
   yogabook_work+0x148/0x1b0 [lenovo_yogabook]

In QEMU, I looked up a test LED by name during the initial brightness
read. All 100 registrations exposed the LED before its work was ready.
The test skipped queueing work in that case.

I adapted the initialization order to 7.4 without adding the new APIs.
All 500 registrations in the extended test had initialized work and
exercised asynchronous brightness updates and unregister. The Yoga Book
also booted cleanly with this backport. I have not tested the full
for-leds-next tree on the tablet.

Could you please consider a targeted backport of the initialization
ordering fix to Linux 7.4.y once 9557aa813897 reaches mainline?
The backport can avoid introducing the new LED interfaces. I'd be
happy to send the tested adaptation and QEMU reproducer.

Original patch:
https://patch.msgid.link/20261128135954.186682-9-W_Armin@gmx.de

With Best Regards,
Maurizio Casciano
