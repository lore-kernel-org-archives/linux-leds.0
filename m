Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513635;
	b=jH0zqFP3hw73teB3Z8/hWYIbZHNy+qWY41AIvjDxPafWlXxPJljXR9n7jaN0ObczwmLm
	 tWjo+MU/5WUz6CeVI3lEU45UcWWbtuGLeVblpo2SUNkTiD0GZfYaMDhVrWqRudS5eh/5/
	 WHW/yKEUku7k2z1gspdGlAmDpGwwIHEd8wnq00GhXuNbUADqVxpNba2sHWEzAqWyAIBUV
	 QURQv000PV7Ku+uUIS2cefupqDo9DLowcXTvLKKcfAa4Omofnv5l2lH6VA8x4qkXYqL+Q
	 NFyC0qxoZjSvPe1bqrVy00DcvYps58q4JuM9K66j1+dMZXAUscGfIB6yT2Bb6vVOlyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pGJHdYrgjKoBLBU616xCoPQG2ObxmWjPuCOrXXDB/Sc=;
	b=B8aGybZSpsas28zoadRPBzh5KfMOFP6nhcuLQLBb2HrT7uxU7AoDQj6IiaC0FKpw1F29
	 ro1r4/t+zOC1EiNHxaN5LbMDHt+xiw16izY7cFoHJSVznOH9blOSZfBUUc/CGthAscoe8
	 pBcKtnA+J/FO7uHX46uBG05LYw1mXj5fwr1FFcRYniraIiRpfoDpTumkWnY1gmjDdMd7a
	 IOrfFV0YodzEk5KRVctrVnZhjg3N9UnqeqDYmLpuFimPLWesCfsYmIMfRLBTq+ti82xoa
	 umfPo9ytPNau2MoEUzWnrTr0fLkhgB8gs62jmG4INZC5o3uf88doU1NqV/iAtg+Jsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhob8WRf;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08A7606A685
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 03:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08A7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mhob8WRf
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so448338b3a.2
        for <linux-leds@vger.kernel.org>; Mon, 28 Dec 2026 19:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798513634; x=1799118434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGJHdYrgjKoBLBU616xCoPQG2ObxmWjPuCOrXXDB/Sc=;
        b=Mhob8WRfYTiqf5QR31ZkMAL8hFrYf42rxtBaH5I7tlTLi1ZCOWrzFvWEGZp4VMysdX
         nAY3LZ5lH7eXclq6+13S2nxNnQepixNl4Wl8DpiGqGz8I+P48uOUp5LPtP0xgliFwIix
         SyWpwz6wtlRHU5H34RiVMDNqXwvHKLfzjK3SLULrYBJ0g3HgCc+Sxl5ryrO/tj3Ip8WH
         VZd8tWm24v87KU3h82QpmXKYoDX3ShBhNjqOi/FIw5ilMshw6m9ERHCrCIMb+/9cA0Tr
         zGqFjC4MXRuGVmaLWT7DQwGagtGuGh0JqJJ4eJ18uXVyembV9DWlbft9DL8aFgXMCE59
         3ctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513634; x=1799118434;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGJHdYrgjKoBLBU616xCoPQG2ObxmWjPuCOrXXDB/Sc=;
        b=qX7whcx/UxTH/PWNINMlohrx05rbY6BgAOxa1TZy6S0oYSbqCjFGkcmAK+Gp74PyZl
         3mXGu7EFFvnza4NHSSputn2956yHBGNCCN3gcXu6wJbKmzAgqrt/Ee09YMUYYY8m/+iP
         uDkrQJKZ984G+2ZMlok5YQ6Q2o+Sx/a8hTKHTuSlMkMhtck0oGOYh8I02nyAwrGa40xS
         zG8VPXPl2wTNMly9pNwuFxujZImcc1igUYIvomcSKPwmkIvb1VbhhiPmu+5nRDMe0Sj2
         McrA9YeKYT31Y3E51r2MGMhiI2d/aN6kHmxAHRq568n5zHa/luv2iiskW8Knr36+vtC3
         xcJg==
X-Gm-Message-State: AB4q+uG6EddH2t2x2oY/ZNkgyEENziEHXbKdVsDvvrkMD/p9N5C8v+Fv
	sFA/DBRLbUKEkuTAPV0XqTg2i7oChMYlUIFzjLYRVADYrvCLTGj+pjctPL7/2xdE
X-Gm-Gg: AZFdTZemFYpHCtZjtdBYPkfbufz9vPEavDL4vo6POJhF6leEP+JV35/C8ZrTpyqA7/i
	NViezgAfWQ5ALEPI39mV8oeKqpF+79Qa52+UfA9HJtZpUkGnknXKTlPqsS+C1kMykaJTOBG+Qsh
	sTXKjfLnG580n0GQSjlZ4kNE9rMpXHQyWyo6NUgxVKmUCpSMZUHAolUqWXNe8jz3kkVNTmMmqhY
	P49xfwoxs8Dxo3AxKfzgK03LZPlLqe4jZz1QUI+1wcBGuEH5CggAyXA+LDqkAwpcDHsBsfuG8ik
	YWMIWiWCcsGXaArbME/ng8uBBaSd0oQ//rrHivjou3C6t5ZyUpKgRjexK+OiqfjOMwGsdSuBG6a
	O4+lzL++RXVrrdQsnpiRfoC+h3cyN1QJaFqtpFr4SNgFpGb+ALpqEYwIIcc9Zki3B+FbwBpXJ3/
	85LULf9lEJudOcR8mFrIwFwRqTSqnWyaoLa5xUem17N7MXp5xhb+Y+3yHen9l44T+gUaRd/EN7S
	uXtfPhbtkeE4YxvmBFNFNrtkoGERZmXkU89BYwprjO/TiS38U2uGsFxUWtAr1yp6N98bK2wqrO+
	3TBculmI30dvQ9wr9LjqFWNohXhm/v3da590A7FJh96A0fRTUaEK5BIqFR0VNECLAIO/8os=
X-Received: by 2002:a17:902:d58b:b0:2f7:1a51:56cb with SMTP id d9443c01a7336-2f772374163mr297239665ad.4.1798513633958;
        Mon, 28 Dec 2026 19:07:13 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm176407655ad.16.2026.12.28.19.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:07:13 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pavel Machek <pavel@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Piotr Kubik <piotr@kubik.pl>
Subject: [REGRESSION] leds: trigger: gpio: gpiod_put() on a borrowed (NONEXCLUSIVE) descriptor frees another driver's line
Date: Tue, 29 Dec 2026 03:07:09 +0000
Message-ID: <20261229110708.623785608-1-junzheyu1@gmail.com>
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

Hello,

Commit 26e15f2558f6 ("leds: trigger: gpio: Use
GPIOD_FLAGS_BIT_NONEXCLUSIVE", in v7.4) made gpio_trig_activate() request
its trigger-sources GPIO with GPIOD_FLAGS_BIT_NONEXCLUSIVE. That flag is
the deprecated "shared GPIO" hack in gpiolib: when the line is already
claimed by another driver, gpiod_find_and_request() catches the -EBUSY
from gpiod_request() and returns the descriptor as a *borrowed* pointer
with no reference of its own -- no gpio_device_get(), and the module
reference taken by try_module_get() was already dropped again on the
-EBUSY path (drivers/gpio/gpiolib.c, gpiod_request()).

gpio_trig_deactivate() and the request_threaded_irq() error path of
gpio_trig_activate() still call gpiod_put() on that descriptor
unconditionally. gpiod_put() -> gpiod_free() then:

  - runs gpiod_free_commit() on the line the other driver still owns:
    calls the chip's .free(), clears the owner's label and the REQUESTED
    flag, so the line silently becomes free while the owner still holds
    it (a second requester can then take over the line);
  - drops a module reference and a gpio_device reference the trigger
    never took.

This is reachable exactly in the scenario the commit message describes
(SFP Mod-abs/Rx_LOS shared between the sfp driver and an LED trigger):
bind the line to a driver, then `echo gpio >
/sys/class/leds/<led>/trigger` followed by
`echo none > /sys/class/leds/<led>/trigger`. A board can also wire the
same line into several LED nodes' trigger-sources; every activated
trigger instance borrows independently and puts on deactivate, so the
gpio_device reference count drains with every cycle. When it reaches
zero, the gpio_device (and its descriptor array) are freed under the
still-open chip and owner fds, ending in a KASAN use-after-free.

Reproducer (root in a QEMU guest, gpio-sim + a one-file fixture module
that only registers two LED class devices wired to the sim line, since no
in-tree board currently lists a driver-owned GPIO in an LED's
trigger-sources):

  - gpio-sim chip "kvtsim" (1 line) via configfs;
  - consumer claims kvtsim:0 through the chardev uAPI
    (GPIO_V2_GET_LINE_IOCTL), keeps the fd open;
  - per round: echo gpio > /sys/class/leds/kvtled{1,2}/trigger
      dmesg: "leds kvtledN: nonexclusive access to GPIO for
      trigger-sources, consider updating your code to using
      gpio-shared-proxy"
      /sys/kernel/debug/gpio shows the owner's label clobbered to
      "led-trigger";
      echo none > /sys/class/leds/kvtled{1,2}/trigger
      the line reads as free while the consumer fd is still open;
  - round 8: the gpio_device has been freed by the previous round's
    gpiod_put() and the next activation dies with
        BUG: KASAN: slab-use-after-free in gpio_device_find+0x2c1/0x2e0
        Read of size 1 at addr ff110001062a603c by task repro/285
        Freed by task 285:
        kasan_save_stack+0x33/0x60
        kasan_save_track+0x14/0x40
        kasan_save_free_info+0x3b/0x60
        __kasan_slab_free+0x57/0x80
        kfree+0x2e7/0x510
        device_release+0xc8/0x240
        kobject_put+0x1f9/0x280
        gpio_trig_deactivate+0x7e/0xb0
        __led_trigger_set.constprop.0+0x2c8/0xa80
        trigger_write+0x20b/0x280
        kernfs_fop_write_iter+0x2f0/0x490
        vfs_write+0x5e0/0x1030
        ksys_write+0xf4/0x1c0
        do_syscall_64+0x10b/0x5f0
        entry_SYSCALL_64_after_hwframe+0x77/0x7f
      followed by a page fault and an Oops in gpiolib_seq_show()
      (the PoC reads /sys/kernel/debug/gpio after each round).

On c44104f3642d (v7.4-rc3-803), KASAN + lockdep, oops=panic, the run above
reproduces on every try. master ec4bfec84a86 (2026-12-28) has the same
code.

The commit was also queued as an AUTOSEL backport for 6.12-6.18
(https://lore.kernel.org/linux-leds/20260831133314.4125787-347-sashal@kernel.org/),
and a review reply to that mail already points at a refcount underflow
when the shared GPIO is released; this report is a reproducer for it.

With the flag dropped again (below), the same run fails cleanly with
-EBUSY on the owned line, exactly as before the commit, and the owner's
line is untouched. The diff is the revert of 26e15f2558f6; if the SFP
sharing is still wanted, the gpio-shared-proxy mechanism (CONFIG_GPIO_SHARED
+ CONFIG_GPIO_SHARED_PROXY) is the replacement gpiolib itself points to on
the borrowed path.

I can send the fixture module, the PoC and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE")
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
