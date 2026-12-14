Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261289;
	b=D7iZEcyiKiGcxFC/traZsD/OZAntO+Zc9BQHXd1QzkNsBMJ68r4e1eo9hGai8qrCKGee
	 wuSNUWYsbHHOKAkG4vMjYY7/SuYim3F1EV2QDyv7bLjBM/OEF80C+TYPaMVLc0nHW+VNh
	 n+EIcB+hn4XBVWAmYLXdkDyk4U+fAZnMzzTNUWQ2uz+N61r8PPhlz1MS53joY+FTWMOD7
	 R3DE/iPMMem2yO1Ny/pdDpUA2TcMe54q9TQQL+dpG7lcOO6yEfLDYDAFIDeGnveV1e1hx
	 A+gf4WJqPtDQdvnS7+5NOfeoZy10x2I6pQioFarnvQ2nMKXhSUYrhK0aN0gi2D5dGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LVu0tAigNTB/fUCCtumjBwTs9jrXJeboGijXKHB4iSs=;
	b=FQ2GoTQMPJ2Gu8LDq+ydiGSoEgVvqjvU6BG3fy4uzTiei1vj+dl/kz7yTeaXeL9Fv2mK
	 xP8p+CaeJPjufjuqcdEVoL3fIruQIit4RWcVL0gTUeM34KMkTpguzljdGF+CFhAwWA/1s
	 4gkRB5GJ/iWg4Z1zLcEFVlNleKz7C9NUQ7WQgqLr+ri8l7xhl8v+qr0YYZEUyZHhU8z0m
	 teAEOya8JH4ruQ+1MVJjZgsnVkYPEUcixWxgSKnffgKaFill4hTxSYXPOd9Po8f1VfVAR
	 Mfkb+g6ihg3VJ2BIeZzN06STQJ3CLyIGXWfcPeWISPqYSWu7tYF4txrqgLXaI78yfDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teNXeGFm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601EC606A686
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 15:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601EC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=teNXeGFm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so584751366b.1
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 07:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261288; x=1797866088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVu0tAigNTB/fUCCtumjBwTs9jrXJeboGijXKHB4iSs=;
        b=teNXeGFmhMUBIgzcg5Klp+8uXRGoxeQ7oVcrBhdTfIVO0L9XOHNh1KtWaQhhaIBW0w
         uAxxTuIMYp2sRJ0feGFMH2oBfJIHcvIQR/n435fQUK4DCH1MEgPW2f+Pl33Dbss6BUpx
         Q68/WopG1xPspqJjV5PRwNg8FzUAUk023peepn8VSeuI3kGUUSFSktcI6i1cYoSuDjic
         pufyktaW9BZ+tO/v2aBHAgwQbG2wjkgDgEWh75tUHx7PVwY3HCUzNbAd6XDKMJRNaaQx
         dHxvRFy9VWhOTje592bgC2UBBkQoSJ4lupjjrojhpCKU6EkrmtAWu0S5dzD0FC+T2cK7
         P/2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261288; x=1797866088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVu0tAigNTB/fUCCtumjBwTs9jrXJeboGijXKHB4iSs=;
        b=LMcMBWSTGfe3/OlGa9CGUzivrHPpUhEmEwnWhqJBHQ8mZKC9Hn9Ydd0d53xSSsggNn
         YkzdPTr7/RZltf/3eUfwbGchJs3104Y4Pe9wOnaeJZD45kzpe1NsMvk/6aff5O5dGbUa
         zEg6rJXO3Mz8FBkK8X5e4izewyW4dCN87uUfWsvV4Q7+U2hhIVh4073od2h/zYdyw3zK
         0Pr40EUQjmJT5ojzAjPrQ3t8yjMx5G9nIxvEjr+MblwIFh20G6Uq37Z/yu5/Ef5duwx2
         wYK3mmBoPoLJ1+XY/8JgFDfLR7o4NdIeC7myKcsvE6c3LgiEZyo6bf/BwUKiVr/qUov9
         YD+A==
X-Gm-Message-State: APuU4Z9xK7db0cgJbdcxP5lIg5iJ36RcxC/rvxVDji6/27M5bkytucrf
	ElB1gDkKP6Ud/ftuf6JnGUrMZju9LgcE65m7x3ySgIqYqiV/l5yfkYEr
X-Gm-Gg: AZFdTZcrZDk5vi/ib6hr1k71E+JCo2jjvpMOdIuzIBtOFT4tKoJ0aRDj4brUG+6mlcq
	4nx5HR9qvLqN3Ob+IiBlTN5KLEjg1CCZ7B3uNx7iyiai67rzJm1zjlaP3BKwLtZYHQ2WlgDDIq6
	ZWfqeiIEJeTe6Uu2M1jS+qPihGQs6+9V9+9L0Ebr0h081J5ykxVsBA5cFllMIVJbMEi6C5msYSl
	HBedrkrJVB39TjMDiikzONBCCmcitVmgxPseHkSPLXrv6iAT4vai7NNcRgeOrSeyEb6gpPqS0eF
	IfHJm/PYXdW40xlS52UDOlfay03qVAAly/Ql/3xB5rYOagB3f5Rj5HzgI2b5+elrb23dZHUtSsl
	Xge1p0ZpL1ud8w7gqh2ZXsRv4mn4GhyEDiCDYgDiircUyNtLQgqj6siy02cmiU9rm+JFTQIpnwh
	pkE/Ny4OWpnfj7EQkUDjYOgvkQ+Py2oS3yhNOmCLYi83D3yenJ66BioyTgiMqHSEMVj0Xe+Ktqr
	w1G0Uf1NpvY9RpQ8LpIIdYScT7J0ftu9stTtLWuomFSkPNz2y58B4rqPHuhtRnMcycUhlRblJwa
	2tPClh9ORrnJh9lIKAdm7GQ0T8GWFgqTIzgHlrjFv1gv45z/fljL0aP/27CO30WkFRunTj0yHv5
	V2b579fKtQw==
X-Received: by 2002:a17:906:c14a:b0:c55:8953:a755 with SMTP id a640c23a62f3a-c55ede083c7mr460162266b.44.1797261287388;
        Mon, 14 Dec 2026 07:14:47 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b7413sm192069766b.59.2026.12.14.07.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:14:46 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] leds: lm3533: Support getting LED sources from DT
Date: Mon, 14 Dec 2026 17:14:32 +0200
Message-ID: <20261214151432.57753-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214151432.57753-1-clamor95@gmail.com>
References: <20261214151432.57753-1-clamor95@gmail.com>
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

Add support for the standard `led-sources` device tree property to
configure the mapping between control banks and physical low-voltage LED
(LVLED) outputs.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/leds/leds-lm3533.c | 65 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index bafa2e6115bbb..4dc4af1f756f5 100644
--- a/drivers/leds/leds-lm3533.c
+++ b/drivers/leds/leds-lm3533.c
@@ -22,10 +22,20 @@
 #define LM3533_LVCTRLBANK_MIN		2
 #define LM3533_LVCTRLBANK_MAX		5
 #define LM3533_LVCTRLBANK_COUNT		4
+#define LM3533_LVLED_COUNT		5
+#define LM3533_LVLED_INDEX_MAX		4
 #define LM3533_RISEFALLTIME_MAX		7
 #define LM3533_ALS_CHANNEL_LV_MIN	1
 #define LM3533_ALS_CHANNEL_LV_MAX	2
 
+#define LM3533_REG_OUTPUT_CONF1			0x10
+#define   OUTPUT_CONF1_SHIFT			2
+#define   OUTPUT_LVLED_MASK			0x3
+#define   OUTPUT_CONF1_PREP(x)			(((x) << OUTPUT_CONF1_SHIFT) & 0xff)
+#define LM3533_REG_OUTPUT_CONF2			0x11
+#define   OUTPUT_CONF2_SHIFT			6
+#define   OUTPUT_CONF2_PREP(x)			(((x) >> OUTPUT_CONF2_SHIFT) & 0xff)
+
 #define LM3533_REG_CTRLBANK_BCONF_BASE		0x1b
 #define LM3533_REG_PATTERN_ENABLE		0x28
 #define LM3533_REG_PATTERN_LOW_TIME_BASE	0x71
@@ -620,10 +630,61 @@ static const struct attribute_group *lm3533_led_attribute_groups[] = {
 	NULL
 };
 
-static int lm3533_led_setup(struct lm3533_led *led)
+static int lm3533_led_setup(struct device *dev, struct lm3533_led *led)
 {
+	u32 leds[LM3533_LVLED_COUNT] = { };
+	u32 output_cfg_shift = 0;
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
+	/*
+	 * If led-sources property is not set then either this Control Bank uses
+	 * its default LVLED or is not linked to any LVLED at all.
+	 */
+	num_leds = device_property_count_u32(dev, "led-sources");
+	if (num_leds > LM3533_LVLED_COUNT)
+		return dev_err_probe(dev, -EINVAL,
+				     "Number of LED sources exceeds maximum %d: %d\n",
+				     LM3533_LVLED_COUNT, num_leds);
+
+	if (num_leds < 0)
+		num_leds = 0;
+
+	if (num_leds > 0) {
+		ret = device_property_read_u32_array(dev, "led-sources", leds, num_leds);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to get led-sources\n");
+	}
+
+	for (int i = 0; i < num_leds; i++) {
+		if (leds[i] > LM3533_LVLED_INDEX_MAX)
+			return dev_err_probe(dev, -EINVAL,
+					     "LVLED index exceeds maximum %d: %u\n",
+					     LM3533_LVLED_INDEX_MAX, leds[i]);
+
+		output_cfg_shift = leds[i] * 2;
+		output_cfg_val |= led->id << output_cfg_shift;
+		output_cfg_mask |= OUTPUT_LVLED_MASK << output_cfg_shift;
+	}
+
+	if (num_leds) {
+		/* LVLED1, LVLED2 and LVLED3 */
+		ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF1,
+					 OUTPUT_CONF1_PREP(output_cfg_mask),
+					 OUTPUT_CONF1_PREP(output_cfg_val));
+		if (ret)
+			return ret;
+
+		/* LVLED4 and LVLED5 */
+		ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF2,
+					 OUTPUT_CONF2_PREP(output_cfg_mask),
+					 OUTPUT_CONF2_PREP(output_cfg_val));
+		if (ret)
+			return ret;
+	}
+
 	ret = lm3533_ctrlbank_set_max_current(&led->cb, led->max_current);
 	if (ret)
 		return ret;
@@ -689,7 +750,7 @@ static int lm3533_led_probe(struct platform_device *pdev)
 
 	device_property_read_u32(dev, "ti,pwm-config-mask", &led->pwm);
 
-	ret = lm3533_led_setup(led);
+	ret = lm3533_led_setup(dev, led);
 	if (ret)
 		return ret;
 
-- 
2.53.0

