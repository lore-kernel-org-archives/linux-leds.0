Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437756;
	b=qZ84n9DP3lApWX7zQejtQs37jySwf8PgczZ1AdqgdsBYAsqIDa0wofXGT/KTch+Atbmm
	 n7J9QfL2iylH/spBgivOFSjt4BjNWiokehQWlSqx0qxGotGO9WbJAgrlzeYUxzjdKSJrJ
	 0Jdxvm9bQL1Gj+YHf3qZ0j1dgisNbwban+Yt81lZXJABAgtllickpqMiWZOGfIlRlYk1G
	 7+ZdzGnPYQ814RC7qVM3TlMJgLr9mZCqc4T70fWgrBqJozHp3XIAw6L4LOGwdZmXV72Kq
	 uD+vR3474sWzeyVrubtrxot1+P/hTLyo/KMxfo+PmXHLk2IvUOpS6OTckCBIzUk+yWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
	b=f0B2GQgqHjpnxX62fy8bAeVsTqPDdh9ue/wL2wQnIhDCcfJu0A6BoWc9v088WSwPstR5
	 2KuNdvkOtGt0dubW02/5BCQ+P1GlBLuhELzR+JfSzXQUOTsG0R0ejokIDmb5q7aeCu23f
	 9UmwrgUM5yT2gocn8EjsfI5hMJsxQfo7/ULi5JXcBBXBQCy6VkeMEUMd3PkTcnxjIKAjp
	 NeDojRyifnToMvTIwns7Rgj8dqWae9c5vi0NqAtmeG2A0y8IjFqlZD0RxdH+pumE7aiD4
	 z/JfB+CU5IDKu3CYnrbk5Jo9oJnWEj0tlV6j0JbQBR8LR0DRpAfgDJKY7nwgLKXcU2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F015606A31D
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 16:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F015606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=gVsuxMZo
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1850685e9.1
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 08:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797437754; x=1798042554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=gVsuxMZoTUMGsYmbj245WB6z/xg9BDDxjWTrluMSoF6KqKVMv72VFxQ+0Nkt4NHYGF
         poMgQXyMX9UdMSPnTVm+ZbkQ0dX+PP2dxfBgrSuxVJs1UPcS9KkoZvlzl8wUxC8SmtMg
         WFGuw1BweOeqZJ8kCSff6RhrUojINRZXev70t2xRRdgl8tfvCYXk8Dm6xdtWXjHa13LL
         4fSlEe492FdRiaKDDFb4DVeGi+CuLdJpVfrdSSaGr+JmIGJ8TF1YcQmsNLtIoXXQJtqQ
         LY+tCzeTkNxgtr6TPNkFE9YQEIdfjMb7heLOHnwadPbhIMwsQdH9TLhPfMkCqdrBKVK9
         1H1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437754; x=1798042554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kvX3Y44So/xh7DgQLKMaKogHjKNjMG0a9dsLLljGl2E=;
        b=y8LvYem0HH7csFJl+heRejaw533MzBjQF16/QWH7YQcRasCWeyExJ95NmnA2clm1kw
         yydEoN+A3TaKqHs/jNuxvOvA/ey0rFNsO8zwERun5bkQ6/2T+PXMNCzWvu2BWfpVbAjj
         CMya/x/UZonHjjVdtoulhGXJawbmL83OHyG/EGKPh5Z5rhjuh7bquYvgks4GywobR3Up
         qrjwqJ1+ZJ/TvgKPipyZYZMMT81LEyhhLMEJkLEMhHut3lVQCQJWcyGO1gF95eZk2gFf
         SCpMfPqtxuGUrZyzCYCWKsOwArTF52p6j4jwjjDWu3PF8I6EZLhnxH0LW6HFV99dCuOj
         /8fw==
X-Forwarded-Encrypted: i=1; AL+hErHcZjX9EIRRtxadeAu280KZkKw5C2VT4JBmM4Of1FwPIKyQO3BSgve7bjkGKNFbOzQ8Kb0NE7IYoVSm@vger.kernel.org
X-Gm-Message-State: AB4q+uFhIFZNRbDGkSUqRD32/y5RvZB778hPWW80X2EofK7IHn3H7aJY
	+LOAncVUVxmhwRjDNdcM+MQt3+doGkIaqFvAnQbVisZgfnlZH1DmTby+8WYkuyOwlGo=
X-Gm-Gg: AZFdTZemsZGAam6qxySbdH6Hf9vNMnL3u8ajBYXDb3LJBsvKTiMkETKBCzN6L76Us0g
	589F5m7xhkh51B/hsK6qi3R08SrGMaCDXl77GKv3shpIDN/5KUzIpKMWKJCT6xhIYXeTZ4/gpnM
	FxRHteQ5uMW1ZZ+nQOfJv0egT1VFkKGrE8kodD+A40UhJpTcPyIqnyIt9AUBG6W1R2r/9nZrmYy
	xZ04nlWEtuPqrUL8HWIi4Tv3Ke5DLCWPDFJxMjFywzbVHR7pa1a63zldnm2TGTKqY5c4FjpuIKt
	B8cNNcaLeLKoLry5e6BIidvDSeilqeCj3FEhd8PZ+ihAcW4wPwDSViXzlVoOMbKQLsscMBipdAT
	QhEvwPC8cWFHGW1VkjNrKUAwLGrRvvUk1dMIwjlda+v6nhpMbVNtMkNUyUsz0lJ30KL/cMAX5oF
	O1XOPUbFHhd+p+2Ez4qxw8AbB11yyeM7MuF209n/c6DGqGoONml0bonioGfPXbVxo+Qu9bn3Yjc
	FwICmumArrVSRRyPo1SB7Zz7tRkccvaCsgBAr3+UK5dNSxiVe/GMWBpml9VfsOnJwvAKZAJjSyA
	WZpRmX71X1Cz7h4L/CdvrY4U5R11jKWPvaJoXt1iOKXH3uYdm4ZOYmutqMTHuAHXYhKKGEc5QA=
	=
X-Received: by 2002:a05:600c:848c:b0:4bd:9905:f065 with SMTP id 5b1f17b1804b1-4bd9905f0b6mr9627775e9.0.1797437753663;
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
Received: from box-zli (78-199-60-143.subs.proxad.net. [78.199.60.143])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm1466995e9.1.2026.12.16.08.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:53 -0800 (PST)
From: Zixun LI <admin@hifiphile.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vt: keyboard: only set the LEDs of the keyboard being started
Date: Wed, 16 Dec 2026 17:15:51 +0100
Message-ID: <20261216161551.1120431-2-admin@hifiphile.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161551.1120431-1-admin@hifiphile.com>
References: <2026121639-surrender-nimbly-dc51@gregkh>
 <20261216161551.1120431-1-admin@hifiphile.com>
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

kbd_start() is called by the input core when a keyboard is connected,
uninhibited, or released by a process that grabbed it, to set that
keyboard's LEDs to the VT state. Before commit 5235552273e6
("tty/vt/keyboard: define LED triggers for VT LED states") it did so for
that keyboard only. Since that commit, with CONFIG_INPUT_LEDS and
CONFIG_LEDS_TRIGGERS, kbd_update_leds_helper() ignores its handle and
fires the kbd-* LED triggers, so the LEDs of every keyboard are set to
the VT state.

This breaks the LEDs under a display server (X.org or a Wayland
compositor), which drives the LEDs itself. When its lock state differs
from the VT's, typically NumLock on in the session and off on the VT,
connecting a keyboard or ending a grab on one turns the NumLock LED of
every other keyboard off while NumLock stays on. The display server does
not write the LEDs again until its own state changes.

Set only the LEDs whose class device belongs to the started input
device, walking the triggers' LED lists as led_trigger_event() does.
kbd_led_trigger_activate() still sets a keyboard's LEDs when they attach
to a trigger, and kbd_propagate_led_state() still updates every keyboard
when the VT state changes.

Fixes: 5235552273e6 ("tty/vt/keyboard: define LED triggers for VT LED states")
Cc: stable@vger.kernel.org
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>
Signed-off-by: Zixun LI <admin@hifiphile.com>
---
Tested on the base commit below in QEMU, with uinput keyboards A, B and
C, the VT NumLock off and on, and A's NumLock LED set to the opposite of
the VT's (test program in the reply to the bug report):

                          before          after
  grab release on B       A rewritten     A kept, B = VT
  keyboard C connected    A rewritten     A kept, C = VT
  VT NumLock toggled      A, C follow     A, C follow

Also tested with Xorg 21.1.26 (xf86-input-libinput) driving A.

 drivers/tty/vt/keyboard.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/vt/keyboard.c b/drivers/tty/vt/keyboard.c
index 51d6d4251..d3a847d22 100644
--- a/drivers/tty/vt/keyboard.c
+++ b/drivers/tty/vt/keyboard.c
@@ -1133,12 +1133,36 @@ static void kbd_propagate_led_state(unsigned int old_state,
 	}
 }
 
+/*
+ * Set the LEDs of the keyboard behind @handle, and only those: the LEDs of
+ * the other keyboards may be driven by someone else (a display server) and
+ * must not be reset to the VT state when this one is started.
+ */
 static int kbd_update_leds_helper(struct input_handle *handle, void *data)
 {
 	unsigned int led_state = *(unsigned int *)data;
+	struct kbd_led_trigger *trigger;
+	struct led_classdev *led_cdev;
+	int i;
 
-	if (test_bit(EV_LED, handle->dev->evbit))
-		kbd_propagate_led_state(~led_state, led_state);
+	if (!test_bit(EV_LED, handle->dev->evbit))
+		return 0;
+
+	rcu_read_lock();
+	for (i = 0; i < ARRAY_SIZE(kbd_led_triggers); i++) {
+		trigger = &kbd_led_triggers[i];
+
+		list_for_each_entry_rcu(led_cdev, &trigger->trigger.led_cdevs,
+					trig_list) {
+			if (led_cdev->dev->parent != &handle->dev->dev)
+				continue;
+
+			led_set_brightness(led_cdev,
+					   led_state & trigger->mask ?
+						LED_FULL : LED_OFF);
+		}
+	}
+	rcu_read_unlock();
 
 	return 0;
 }

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1

