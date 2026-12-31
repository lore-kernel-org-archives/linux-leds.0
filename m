Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698738;
	b=0sbKxibIWSNz0HbpicP7lA45Wvq1MHoAuW0t/WQrgflT8MO0iw5//MIfG/hRrmDtUjiZ
	 iELF7khIX9HdJv2wCPf4zMaLfHyyOyxbWJ3MK1f9i369PUeRNoXEVhjvYF93yH3bbMBzI
	 5Q6ZsNsNEhw7+KLJr0Z1ZGgGYy3oKbyjtVBvYAdLY4IDVh1jWqrJ0FaO0/SCBxGVKD6R/
	 cKTGFzoWe4sNLsclN3ksEtomZuJqTTCwgDPjEFcNtlx5q1XkR969SGKKowqThlvNxDcm8
	 ETrMHE4rZrclj5WHCmO6DtrCptkBDkZry+Zf+RiydxS0bJ2gEIQO/0OQnHK00JDkF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Rt8Lrvcok+/0HGE0XfLuaw5oHYX5RSAfNKIW/YKGuQ=;
	b=d3MuxIsWSSyoZnLflxzCW88B9cdC4nsb9Pfa7QpyiYHP0WiVYKdtNgFUzxYf5A2rszWH
	 RmkrSTBXp7s4reXXeY4XoIoEnknZ2pxYOmgk+4tK+XEEeQxZoknkZPeO/zChuiRTY9hO6
	 Gj/pGMghSraya7as2PEop0/1XCgW/NeDXMU0F6t4MATd31xuumis7DSudZPKmsIO8vPl2
	 wU1kAfr88d2ZZz331nI3wM15DmP6CvoYlh5Qbays5CuhGGnaIY9OM2VykrQad+/rLz+ip
	 bMfPm4xRGTp9XXBneuHrogzg5SAnKTC9vNC+G3yXgyk8SbMTrH3/CaD6lB7mc4wANYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqW1bSDL;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A2F606A31F
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 06:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A2F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqW1bSDL
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce4b5e2cc88so664278a12.1
        for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 22:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698737; x=1799303537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Rt8Lrvcok+/0HGE0XfLuaw5oHYX5RSAfNKIW/YKGuQ=;
        b=wqW1bSDL0b+vuV3O2sR+Q9Xfkf6JhzhKshYpMiBlOvulXLnztxsClAG95ifv2bCeMX
         5sS3Cp0uKcmxYt5naKoMWC4n79OSwuSsc/ub/gqVfiWHpntEkc+8mB5zklQ7JqUpMXcS
         s6KjxwYLCs6nnE7I8R1PGbnn2g5Y14lU5cju8IIHgfWuhrydxK+T6Yg74zJhlWhyqjvm
         ARay13rnGTHTH1S9Xi5x45Pj3ehVYcfrDRo3nGhCmZBO8ie8Th8ZIFl0fCtv2KsmtS1t
         GX1HuqlEUpc47GnpZiQnD22f+tpDhcYyRMFM9MT3jmGA9ePxw3ZNgULyysiZvWpW1Oef
         zvpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698737; x=1799303537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Rt8Lrvcok+/0HGE0XfLuaw5oHYX5RSAfNKIW/YKGuQ=;
        b=TxUbKNOLer/TUDvUhPwBI7a8qUH0KvkB4TeFjcKTZ1zBxMwZNTmtXfcXAnE5fq0MnC
         pg7d5XjTGl7snX7rBc4ASUplbLOWCCcEoImAm2hpI8mO8AxN3PjnzpL8+7w2/RxrpVMV
         GxVPfsvM3m7ITN0VD3Tf5HCY2zqAws1IzRCc/sHi/J/8NBRrnTLNAzriVaTAClHbnF5Y
         k8fka/hlj+wOfZH5P1pz3JvT6JHsjz9+u18VurUeEJQoaTz4V0DwSKTrevecPGIOpjnU
         Z/qN68ShwuMbz3BDK/qNKuZ2BJZ+3sMRa36qWQZCijvDFyuA8HnwZdUmRFBK/CHy9Etj
         Pvyg==
X-Forwarded-Encrypted: i=1; AL+hErEoKjxj4ZUuo0cSLCVCuAjEHmziJkvl9MT/f6Ckd3ULNiK8Al1pABgGBN0/plL3S0S/1JuQUJp5Ecq3@vger.kernel.org
X-Gm-Message-State: AB4q+uG66cc4ibECX5i67Q59+ejL2gDxaBBZCBBAYH8b4ZqCrFINvD1m
	zeyO+kH1GhpgDtqFUainBvy4/6h/h+C7XAAz75WLVggRRcRssYDabnf24dBnIRAv1rT8KWqe
X-Gm-Gg: AZFdTZdYhFrrgE3WAvTc1UMcE3uP0cSH+WmS3IpyFf+p+7Kpo3xI6DJovDAEYfLtc4Y
	si0XMdULHhFR5dgW0NmtftprHtqxpkbVgDKiQqQ9eI04JvZqz1dFDZY13NaDdRjG29E6k8jJIz9
	pM0TDkTwIIiFk9BkANWLcUitmvX89ejdi9UdXm5RqNj53TnOw6YEZAdqo8Fq2yUi/1KLFjN+gpw
	RwNCtAdbm9+m8HHD4qVlj27BS6WYR5aX9TIuC2N11usU/ycdwZCFR3bb8TWz4H5tOy/fjWbpCEE
	/KCc1hqgtpFegoV7ab72qEMIr+4Q5F1DRDTNUJSGM6Lw9/TKfPsWRA8J9qSo8Om9Z96GUa3Ywyx
	fAal+gwmyhtvjt2W3+pBRfNJIgq9l8Jro3SpFmElfVEyt5bmRxTKpPiADG/B0qw2xcnpc1Ei1bz
	4LdwY2qIRiUND0rknx21D64qvak/rVE7JbD/3LttRDGjW8frR2KE74tUwuLzS6PDjDRPOdhiYpU
	JasvRDHxSm1Fd4rDubxCO7/0yzCzXZTl+dXVo0rC7SBjSavZRdJG/CC8y1SyptAtfpxFa3CPnxv
	pnTtdtzupAhmWeKo4xuuJr3olEUI4DvGGoWYtzDN6lC+Dzu5szmWNJ6QeGE+WMjRGWrZ9EHbF8M
	Ec1uPK8E/aeJ832l1jy+V1Og6I60YFDNkc5KdbWuhIAhxa2sem/dVKpN/3evZAm0qxEFjfufjCa
	hJ/di96NtKQSmpbYok6gBZ
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr13884177a91.29.1798698737238;
        Wed, 30 Dec 2026 22:32:17 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm39419440a91.2.2026.12.30.22.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:32:17 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	linux-leds@vger.kernel.org
Subject: [PATCH 2/2] leds: rgb: qcom-lpg: Keep long blink periods in 64 bits
Date: Thu, 31 Dec 2026 15:30:32 +0900
Message-ID: <20261231063032.847-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231063032.847-1-carsonwhite060@gmail.com>
References: <20261231063032.847-1-carsonwhite060@gmail.com>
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

The blink setter stores nanoseconds in an unsigned int. A request
for 200 ms on and 4600 ms off therefore becomes a period of about
505 ms before the divider search. The search also truncates the
difference between requested and available periods to 32 bits.

Keep the period and duty in 64 bits, including the multiplication
on 32-bit systems. All eligible periods are no longer than the
request, so pick the largest directly. Limit the duty to that
period and use the selected counter range for delay readback.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Tested with simulated PWM registers. For a 4800 ms request, the
selected period changed from 499023438 ns to 3992187500 ns. The
latter is the closest supported period below the request. Also
checked high resolution PWM and a 4500 ms on-time.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/leds/rgb/leds-qcom-lpg.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 98e39e03b..663791efc 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/pwm.h>
@@ -426,8 +427,6 @@ static int lpg_calc_freq(struct lpg_channel *chan, uint64_t period)
 	unsigned int div, best_div = 0;
 	unsigned int m, best_m = 0;
 	unsigned int resolution;
-	unsigned int error;
-	unsigned int best_err = UINT_MAX;
 	u64 max_period, min_period;
 	u64 best_period = 0;
 	u64 max_res;
@@ -505,9 +504,7 @@ static int lpg_calc_freq(struct lpg_channel *chan, uint64_t period)
 
 				actual = DIV_ROUND_UP_ULL(denominator * (1 << m),
 							  clk_rate_arr[clk_sel]);
-				error = period - actual;
-				if (error < best_err) {
-					best_err = error;
+				if (actual > best_period) {
 					best_div = div;
 					best_m = m;
 					best_clk = clk_sel;
@@ -890,10 +887,10 @@ static int lpg_blink_set(struct lpg_led *led,
 			 unsigned long *delay_on, unsigned long *delay_off)
 {
 	struct lpg_channel *chan;
-	unsigned int period;
 	unsigned int triled_mask = 0;
 	struct lpg *lpg = led->lpg;
-	u64 duty;
+	unsigned int resolution;
+	u64 period, duty;
 	int i;
 
 	if (!*delay_on && !*delay_off) {
@@ -901,14 +898,17 @@ static int lpg_blink_set(struct lpg_led *led,
 		*delay_off = 500;
 	}
 
-	duty = *delay_on * NSEC_PER_MSEC;
-	period = (*delay_on + *delay_off) * NSEC_PER_MSEC;
+	if (check_add_overflow((u64)*delay_on, *delay_off, &period) ||
+	    check_mul_overflow(period, NSEC_PER_MSEC, &period))
+		return -EINVAL;
+
+	duty = (u64)*delay_on * NSEC_PER_MSEC;
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
 
 		lpg_calc_freq(chan, period);
-		lpg_calc_duty(chan, duty);
+		lpg_calc_duty(chan, min(duty, chan->period));
 
 		chan->enabled = true;
 		chan->ramp_enabled = false;
@@ -922,7 +922,11 @@ static int lpg_blink_set(struct lpg_led *led,
 	triled_set(lpg, triled_mask, triled_mask);
 
 	chan = led->channels[0];
-	duty = div_u64(chan->pwm_value * chan->period, LPG_RESOLUTION_9BIT);
+	if (chan->subtype == LPG_SUBTYPE_HI_RES_PWM)
+		resolution = lpg_pwm_resolution_hi_res[chan->pwm_resolution_sel];
+	else
+		resolution = lpg_pwm_resolution[chan->pwm_resolution_sel];
+	duty = div_u64(chan->pwm_value * chan->period, BIT(resolution) - 1);
 	*delay_on = div_u64(duty, NSEC_PER_MSEC);
 	*delay_off = div_u64(chan->period - duty, NSEC_PER_MSEC);
 
