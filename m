Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253483;
	b=xY1AVP45UHevmh/uMfzMLM4/0CD4Y3510IlpBN1CnHMpXwvMCh/thEyL/Ifk2/qxLePF
	 qhr4eHlNgGhYE1oMdlxTey5tklK3kUIJPA20gl1JRykS8AOriIvqkb9kWffS/tqsCmyhs
	 RahCvQBB46t60qb0kNG5Eoh1I3kIr/EjaOq70zxq+xbhA/tRzK3I17Pz26S+GR/gGfNmr
	 M4HgoJXHgqQoDmfm4Yj6sky+cui4MlDMWSKDYyor7MXTl+T7YGMU8M+vcjuq6P9vWaei0
	 HSEPwXSO16f3lLjaOhFNX34tbtr2vB4KLP8NVwMOIOot4xAufHfG6bar8MFtTf4nqKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZexD9o0W74hxWqvekR+QmqSX1FOcwpx8JTWROkCbUqY=;
	b=KXZiUU5WrWilPp53VAWZVnDZisIJQwaphWrOGghZ01APsk3kFWeicoXw2UNDnUK59kXx
	 K7xf3MZ88Zj2/BzmRhCNZQyNcrX6zHq/9EK+FIzzh5M4Vu4R9JlanFE39+PBej262pVU4
	 paPpIzkebD+Igz/qi8zNa5rxoZ3J0i3wiWewoWEod6TjkUZMM1ifVWFdYJcOXOF1xlqkV
	 KXVE2Jwas8m4BEvBcMLUYCFwxwN/ht8rHCMUMzyoxivGPRLUWCWYTGRofW1TiQ+rXtXMj
	 Rle5LBG46Qt1EAH8Ol/tLEXuy+cZcP/VGvo/esMUsfKu8FrrkMN55jaTgB/UBeg/rDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGwpGQKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DFB606A322;
	Wed,  2 Dec 2026 23:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGwpGQKv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796253483;
	b=OAp4X7H/gPZ6qZXLoMybm1XbKhn6riYPNU9KWBYPodKiETWxcIoKh1QxTyYhUKU1M1lI
	 BG3OTFYYrED7wAlkPHoglpjHboRAkFE+7p+5bBgsnfpKJw+sPa4Yq/fIbVHyez/T0p8J8
	 l3Y9D7UIOUxT0MzdtIaeMbt5p1eS6uNCi6vdiCzNQRm30zKl+2HVGKMvVk0qwHWFmvqrC
	 NOGwt5369IYKC0TBlo72j+tKUefpWeIuMRbujNfpd/hBGyjCYpfT3uJ2gkCWRnAkkFo7w
	 SYcDdmkPMGCtswPizBqgyFj5rFKqHdUKV3lB0lEajYeGiS0XUsr9sOZTtzNo/5aKb4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796253483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=ZexD9o0W74hxWqvekR+QmqSX1FOcwpx8JTWROkCbUqY=;
	b=TNCeVD1bqUEalW3/kDCVxBwqXPAiAdlbdreeivo5B1hMuq4pg261p4wh/fCb9T7z9G0J
	 cHTEwl2MGiHG1kilIn85B/q7czWcniGviY97Xtr7pR/0WbYPD+69t/g1gkxf5qN7SKPe5
	 nwDnQO0soUO5MtndNYUwBS9EnZeWLcOXFE5E3JK2vfbaWv8GTESsrNT5VddpchUIBT9BJ
	 ErftRzW/TGpDGIfLLlPpuwTUR2nU2FaG3v+38IxSpgEz16aNP9LxpZOwaOe+i5dIvqIAW
	 i6vKawP8M0GG8nsZdlwS5wD2XyK7EuqOju0u0nbGL9/smoES/RxJV2pwept4mTQ/lcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B552D1F00893;
	Wed,  2 Dec 2026 23:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796253483;
	bh=ZexD9o0W74hxWqvekR+QmqSX1FOcwpx8JTWROkCbUqY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bGwpGQKvg1VI/XDo1dVW1XUjieSnaywItBsnzFsPoyv3DsMSq07uFd7kwKCY+RVK3
	 KxOoY/xJhbJ1/CPs1QU3gFYB0g/eJ3bgMLAiXvCTkIzwlkWl/+T3KD3Sv0EPdChw8x
	 zQRyrze8eSI8iqGGHlypQL/cuAxH0TcloxXNMCI4mvPXqGNVn6FjE4trXB6ARWFMgB
	 KUHNVwQCwoj3xbnlyPD3WJoVtgckyc+rweJz8W28uBM/rjAltsc3VExvpJ/P6sTwyY
	 jBrqrUD6ookB3dn2eSvaRSdumUbNE+sPpM3k6HzFX4Jt0hEVOdpPX/9slf4krufQ4q
	 iU2uC+fkj3VmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1A6944F6D3;
	Wed,  2 Dec 2026 23:17:53 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 15:17:47 -0800
Subject: [PATCH v2] leds: rgb: lp5860: Fix DOTONOFF register offsets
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
Message-Id: <20261202-fix-lp5860-dotonoff-register-offset-calculation-v2-1-341a53c20e6a@gmail.com>
X-B4-Tracking: v=1; b=H4sIABqnEGsC/7WOTQ6CMBBGr0K6dkxbLT+uvIdxUcoATQolbW00h
 Ls7cAQTl+9L5r1ZWcRgMbJbsbKA2UbrZwJ5KpgZ9Twg2I6YSS5LISSH3r7BLaouOXQ++dn3PQQ
 cbEwYgCBiAqOdeTmdyAVtq1QppW6aSjGyLgFJcRQfT+KRLn34HA9ksa+/t7IAAWgEVnV9lZea3
 4dJW3c2fmJ7K8s/+rdt+wI7/Tc1TgEAAA==
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Peter LaDow <pladow@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796253472; l=2632;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=dZ+dUNKTEMup1VDjKMDeqPZo++x0AN5wT4HaR6jFdTc=;
 b=xH354PWy7iVBsXHBejIa8kfvEq0mZkOp5XmU5IP+WiKcMhFK7q7g1KEb324vrOPTmou+jMl1l
 4glzA0OnKd3CO1K/bIvfVqHz99WvUoLvQVEb2ycwqN9ZtyjAZStAx3F
X-Developer-Key: i=pladow@gmail.com; a=ed25519;
 pk=GEdL9uXOAV0PnykeFpXX87oqKs0/Ac0qAUc4Oow7WN4=
X-Endpoint-Received: by B4 Relay for pladow@gmail.com/20261120 with
 auth_id=1585
X-Original-From: Peter LaDow <pladow@gmail.com>
Reply-To: pladow@gmail.com
Content-Transfer-Encoding: 7bit

From: Peter LaDow <pladow@gmail.com>

In the TI LP5860, the 18 current sinks for each scan line are spread
across three 8-bit registers (Dot_onoff0..2 for L0, Dot_onoff3..5 for
L1, and so on, with bits [7:2] reserved in the third register of each
line). The current driver assumes the dot enable bits are tightly
packed across consecutive registers without padding, resulting in
incorrect register offsets and bitmasks for lines after L0.

Calculate the target scan line first to determine the base register
offset for that line, then compute the sub-register offset and bitmask
for the current sink.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222303
Fixes: f0a66563aa2d ("leds: Add support for TI LP5860 LED driver chip")
Signed-off-by: Peter LaDow <pladow@gmail.com>
---
Changes in v2:
- Remove the long ASCII register table and inline comments
- Wrap the register offset calculation to stay under 100 columns
- Include <linux/math.h> for DIV_ROUND_UP
- Add Closes: tag for Bugzilla #222303
- Link to v1: https://lore.kernel.org/r/20261120-fix-lp5860-dotonoff-register-offset-calculation-v1-1-ec1e78842380@gmail.com
---
 drivers/leds/rgb/leds-lp5860-core.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-lp5860-core.c b/drivers/leds/rgb/leds-lp5860-core.c
index e21d5f2302be..6310fb21894c 100644
--- a/drivers/leds/rgb/leds-lp5860-core.c
+++ b/drivers/leds/rgb/leds-lp5860-core.c
@@ -8,6 +8,7 @@
 #include <linux/led-class-multicolor.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/math.h>
 #include <linux/of_platform.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
@@ -21,8 +22,13 @@ static struct lp5860_led *mcled_cdev_to_led(struct led_classdev_mc *mc_cdev)
 
 static int lp5860_set_dot_onoff(struct lp5860_led *led, unsigned int dot, bool enable)
 {
-	unsigned int offset = dot / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
-	unsigned int mask = BIT(dot % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
+	unsigned int line = dot / LP5860_MAX_LED_CONSTANT;
+	unsigned int channel = dot % LP5860_MAX_LED_CONSTANT;
+	unsigned int reg_per_line = DIV_ROUND_UP(LP5860_MAX_LED_CONSTANT,
+						 LP5860_MAX_DOT_ONOFF_GROUP_NUM);
+	unsigned int offset = line * reg_per_line +
+			      channel / LP5860_MAX_DOT_ONOFF_GROUP_NUM;
+	unsigned int mask = BIT(channel % LP5860_MAX_DOT_ONOFF_GROUP_NUM);
 
 	if (dot > LP5860_MAX_LED)
 		return -EINVAL;

---
base-commit: 5d3bdf40e316f47e7e3f8220b97bbec658852a96
change-id: 20261120-fix-lp5860-dotonoff-register-offset-calculation-bb55622a9975

Best regards,
-- 
Peter LaDow <pladow@gmail.com>


