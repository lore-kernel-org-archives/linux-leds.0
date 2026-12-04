Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365022;
	b=yi2OqS1GeG00mWZeoE+VJReWc2C4Wij6bLwxorWCy7Z8RW1nmdzthz+BPzXw8J9A0Orz
	 iU9pK+uRA6XoZBM+NJeIE0lAVLqV2q2uMdSSc3A4llrlz0uo/d63kJMywFmZAcbqpip3R
	 XpD/SoQ/INfRlmnYwSB40RfnTkQ8DSpSZHUoJevzQND3OhqV0CSjUmkhPhWqNoA60nrGi
	 RpWcKjbPw9Zp7XfKH/4coQJYZo4zSHUt8mCB93CwW/zjA8llK4qzO8j+CJR+FAZnFXSyf
	 3GyvnlY89mQkYoIvLjSOzfH+XwPsUbYbCHGy6ZPimxa133eqLsdEQ5fCQISZIn7T4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gyt5llSTZGxojpQoWqSug5jot2tOIRqKp6QiwMUphcs=;
	b=VDnnDJwTVEVYc32uJerxao6BRAdm/a1cwrEjPKghoChEEndfBD9yg3UTjRA/+LTwTKWw
	 G33Er4CDmae6a2z8py4Ow8Y11SG7fTzXx89lrTtxKR31UN6/GqVFiVAOVwg7oFf775SQM
	 /LxIP8Yo7nb7zjMtTzo5J0qV0tqVYN7bicD22TBTraHIiKYABVQg2kpBxWNpLbo2eMbLj
	 J84KjnzLyfyuQiD0RN/hQ8A2Mc8yPKWMr9i93fArjBfSz87IKyp2VI7YdY6/m33ZkyIW0
	 PAPWoALKuVJQl1dMw6dmj2aGjv9vdtB8J7qyQMRRYw/tGpQMtWlRJwyhOli82GydjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHjDrqLU;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A33606A33E
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A33606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHjDrqLU
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c126f80426so513106e87.1
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365020; x=1796969820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyt5llSTZGxojpQoWqSug5jot2tOIRqKp6QiwMUphcs=;
        b=qHjDrqLU5dXQ2xattMyuOEjL7mLzoDn/QXUjsnoUp7zqltc77LsFaWl4JocqvxFh3o
         kwDQE/vNnCFNmuWcTqevgsajTVOX7tewRNugCca8ZwstLNxTSloBTjBgQOtrH7mKivbI
         XZkYniIrol1XG/1L2TEVz73EhvEikaPaCfZd2j1zUvWN1Pq0A3f4Wrca+ElnEy4pZtK0
         +ge5PUCQDMVGOpsMXjP5fywLjsaSkXdE8xudH2IRWGehV29fWQnoiMPobmg0sIYSd/hy
         yrPeeQ8xMyFoH6xWiy3gpamnC9PEg/+0dfGl+qkQH4C82qSxvm0kB3UFyowp90gSd4gT
         KIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365020; x=1796969820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gyt5llSTZGxojpQoWqSug5jot2tOIRqKp6QiwMUphcs=;
        b=II5XXNU5BXWjdY7dsF/tZaHvVcyzk91NcH7PNAb509yGI+Rwk6gm9l088nAywmZEa2
         LxtqYjssJqfFQ87ddZhTFwjzSdF+GY49Q6I8MJA3QUz/1AClxmm1WcymYUwGMFaYWDwz
         tAHjR7qmrhzBkcfK30L6zU8Jx30/3XJ4Ft/ItWXOlNAkCmLZO3NKakQIbPvnI1IzTXa3
         H/D5DRy7tZQ/uThVDVxZhP3LH+TY6DyF0foysv6QwzBeTYu0QJPpj7wgV4P+EwBgq+RI
         vF2oS7kYqdyxQQ/Q+QFYciiEGFb8OKXM5/6EwHt1bL9Fd9yHvYMQWTd9/0CkMaS+V95x
         FywA==
X-Gm-Message-State: APuU4Z9P547VTGjQ1LSJYXHvCZAUfvlmy0zmwjnfQv9hhnIFg2xC4jsG
	zsSbvtQRXnf7aL4UNS8qhYEAuWXsAk2zO3ASzsdiS9wMFQDYh7b8gdaXvck+rA==
X-Gm-Gg: AZFdTZdkx4BWYNwINcbYyLp0zppnqbVnyzZM+Uu5YfXRoDaNBAnt8ApFMMZcGyJgB5A
	WQetfa7FTWalNsT08b609QW9eo4GPTPte2yvSemvjksA5CEkzT/wowvlYVses+oT6n3tm15wp45
	Crv+3eNlfdcmZLzkZD2D43HUxaT9O4mLJKHHvM0pN5Hk1Mb+LfQ4dx4m5Bx1D4Mv5ECPe3R1wRT
	Fc1i3aP8zT93ElKAxTdAxz8ekelZBBD/6170QShrCcPQu+t9AR35mOF6foxSgRRpXoCE6zL2MHU
	SEwgYrvV43Y0yxjJGwZme3hqYXtOc3SZqVDLSk0/GRza2yh9Yn3qB3aQhF16XFBrXRKZtK/ll1S
	lrzWwRzJIlEvo1Bd89KDcjHjsV0gUsSGJ8ByZFt4SHNrBb0UQLoZqPh0o39+Cri2NiU/MNHt7q+
	p6Q/WyF4l3aL/+XTj8MZtaSq/x7V5PvVUXwJOgIjXH1NSbCXyEogpZx+qWUeUDxAxR3aZrKDfO9
	4wmhI5NRg9DuAJA4DcQdJdd7StfunKdBUexsuiS8PY3w4RSraa8mGBzKh9EI78U1dxg5Y2o9zkm
	J5xjQw2s8rdVuFREZ3aOKg3vtFwvWBcjmSiYfWY1Gnz3mxw6/QjRWe2Pt36NCeH5+DLnnEkcq3M
	Hqdepf3efLxSLlEqhp51ofs6giYdA81I=
X-Received: by 2002:a05:6512:1591:b0:5c3:2330:d723 with SMTP id 2adb3069b0e04-5c38615b3e6mr239792e87.15.1796365020101;
        Thu, 03 Dec 2026 22:17:00 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a91aa8sm358569e87.61.2026.12.03.22.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:59 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] leds: lm3533: Support getting LED sources from DT
Date: Fri,  4 Dec 2026 08:16:42 +0200
Message-ID: <20261204061642.40608-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204061642.40608-1-clamor95@gmail.com>
References: <20261204061642.40608-1-clamor95@gmail.com>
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
 drivers/leds/leds-lm3533.c | 62 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index 25b2a9225af9e..90fd9a331e2b2 100644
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
@@ -622,8 +632,60 @@ static const struct attribute_group *lm3533_led_attribute_groups[] = {
 
 static int lm3533_led_setup(struct lm3533_led *led)
 {
+	struct device *dev = led->cb.dev;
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
+					     "LVLED index exceeds maximum %d: %d\n",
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
-- 
2.53.0

