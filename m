Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930836;
	b=ioRCTsACdf8R1OLCJnuroRGLKfkvd9LsT/qPLY/WcFpK2AYtQ1dO0Quj8OfiVKwE/IlV
	 NwcWAFCN5cNJLDNXP9r0pOc2fsqPSdPG1TrcU6m0H74/GNfRik1rQnMBP/fqQLlAavugb
	 0nq2CkoW/RK3Ukg7ml0EV1lnsjgqMk3jM3qMSHYKPLU4qZ1Q+B129pSCHvXeH4DUCNYLG
	 g7EQzzFqP0/rmeP+F1VywL+QjYwRNeaOF14cmQfMANquu83d7H5gpYbnDO3LPD5FWoq0p
	 HMfnLMIddgbc/b/jlm/8H17jdADP5tIdOmoG2bKor7uqaWFpsn3WUteQ1pV8ox6wG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=pzZMD561GIr1rM7ncezqYtv5qRCf4NCaG/gy+8so8gQ=;
	b=BdVmHZPHVR/K1UudMCuxdZ1Yv11aHCcnOuUBogOwD6wnS0qMzKIHdDRd1eHxQ1kg0MgS
	 iwCGeyxbYjTTBaFbIzv0z98w2HSW5mmFmKZ1mfMBQlmrenGIAhYbEVd2TUiDAKOreUcNg
	 XhFTi1Afkro9JhhlIGS+uhB2NPEh4iRl7CzsqDYPNUaujwzR7272Hcx1XY7/t/4qEBgtf
	 /zrCzutQFpyYues30lGorkFd1ITTEJ6AZ7g55nUqcQc4q3fYfA3R14ZS0gcdtLINaKPSU
	 kJDCiauG7MyXwByWhjvnrZswSqV1CthPvIVAoVgMefUi6ggI4pMrFuRv018Kr11TGaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IzoCj0Em;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7B3606A32D
	for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 19:27:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IzoCj0Em
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491971ac844so77987f8f.2
        for <linux-leds@vger.kernel.org>; Thu, 10 Dec 2026 11:27:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796930833; x=1797535633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pzZMD561GIr1rM7ncezqYtv5qRCf4NCaG/gy+8so8gQ=;
        b=IzoCj0Eml69lv5BowlwCEXX7PB6kNzXiLKOe/iHHuqBoM/sC7+nWgMHcd/44/YXgU1
         ojXEN+K/zA3K3HoZqoFsaJT4LbC7Lydd4D7Bcs4cv7IjU3chJP2J5iJLZVqnM5eMFR2b
         e3AnMbEuOStU6ew7WQhpRSBTXs6LpwPurMcqw7dRM8+dWpDpuxUzAjvo/kB3UTxedG0E
         fq0WefoPXQTVi7ciqyE3EkbBLOmaStVMAXXSxxsEhUroeVHuGTutNiJ4lxq7lCWD6ETj
         Jeg22Q0jlBrKwoPUZMI/NCQxtzGFsorCrM55FlL2rH+RU0QrT/KXKlKM1gwxuHKd9NLu
         vvjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930833; x=1797535633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pzZMD561GIr1rM7ncezqYtv5qRCf4NCaG/gy+8so8gQ=;
        b=GeNTJJhf4bOXD38K+KCVvWAXxqDjTUMcrIwY4ISKWhPSrR+aBkoL8PK+9iBd4Y3gY3
         7mPXkBmA/4hEEnDpRUupkh2+n2QqbDjmd/NLqpLfjrAMdMVm4G6k6uU4UIpP86Oszk4H
         cSDMtQKa64+0QNoZWC3YJY0Jze/MVJAeFYy10eH0x6D7Y0y1R2RAcGPjO2MEKuELhSVD
         Kh+VMW7OH0SMDcGP7hpOBG7mJnMeZ/IrW8SXRCNkfDTcA8HtY8YHkZ6wKC+ZYkE9vCYB
         HzJkCtPlB8fYPQTHq/W2gppSNG6qh562Po3IzpgTFNU73i39q8xQh+pLLDohQLbOxYxV
         zwVA==
X-Forwarded-Encrypted: i=1; AL+hErHhpY0cw4HlolYQeEJtIyN2nw05ckicldR0Plus2oGEj839KeONxoUllu8qqMWC8kQQlAnxDCF+VBSy@vger.kernel.org
X-Gm-Message-State: AB4q+uGECUjD2tSSxdxTwGhXEzAGva8B7lu/Tdq5pKQ0rMSEujgp1GCl
	qE/QBIVbasLOk6A32WdeMwTrspr/NepREMvJ6T2f0auuugTa22PAEkGktY1zY5luPhg=
X-Gm-Gg: AZFdTZfpv9612EiSN8QPUK0v8xO+/gJ3GrcARKvWPzSI37KXOX6wi3havz+nG9F/D92
	8DTfT+/ahqMEB5IephgpYWLyesSORszJa3Mx9IqstDwtua8vrr6YUpu7wC3kMbJ/vmBhyRl3FTm
	6EOi7O9ZAN2mNswMv7ywaq5egA9EowCJ2cp78mNGKbNrTglOWJC9qawkY1YUMbg5+Lq8UNbQwTB
	qAC/XO6RhjARDoXZRYDTRrEIPgOKV/+LPSYoJKGEFRNklzDX+A3KK0oPvSlczltIum1iuYzyTI4
	Mh803eHtjN+kMhoAUgy9J/z7l8Ll52WNT/0Rj5FzUnMsLALT72KchHOam5dn3c5i3DriYV5WSOb
	IogvUXqMsIMJLLW5ofeLbTKY9l4U/x2TsctZirlFlPe+b6PwmdKl8kwd79rsJnsWjZFyHYUH46e
	03icJem6DGV8IJ0pfxD98rVXGDBEud2055ct/QOox2SJoL/X6VbJVOg4rWGdnrPPzePkg56c3R6
	Ad8BZ9D3dqog9V15AKIgBOFRSjWXCWmK0M7/BGBP6ZDGGjNTjnw9ii8fEkOJXBbGTrk50PTM5XM
	spplD0Kc7PF/V6nWimk=
X-Received: by 2002:a05:6000:604:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e33e3b67a9mr342115f8f.27.1796930833578;
        Thu, 10 Dec 2026 11:27:13 -0800 (PST)
Received: from localhost ([2a0e:439:7826:0:5dbc:126b:124d:7b91])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm378189f8f.50.2026.12.10.11.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:27:13 -0800 (PST)
From: Francesco Lavra <flavra@baylibre.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-leds@vger.kernel.org
Subject: [PATCH] leds: lp55xx: Use gpiod_set_value_cansleep() in deinit function
Date: Thu, 10 Dec 2026 20:27:12 +0100
Message-Id: <20261210192712.1549149-1-flavra@baylibre.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062; i=flavra@baylibre.com; h=from:subject; bh=KjoanTUXb9O3aQ2hGF41ZtspyeeWpQJJdHcBmCi95RU=; b=owEB7QES/pANAwAKAe3xO3POlDZfAcsmYgBrGvzHhLL/LophYCCRWO+OdgfrtBfHiDsbG2Srm TcAGY3bS+6JAbMEAAEKAB0WIQSGV4VPlTvcox7DFObt8TtzzpQ2XwUCaxr8xwAKCRDt8TtzzpQ2 X/37C/9wc0DI0TkmUdOqHgdGpxL2luoFxPrtx4fN64WuHdtQ/U1Tk6YAX5Qbd/3g/dP6NFqlJpe baiViEKu8S8aYVji50oOU8m0ACYppeeYiPm4Q2RFfiwytENKuT+8SweOoBndyrpn17R/naZofM/ sDgaS8n3y4PBBuPuFenF2Wosb3eSeLB8Akys+8LsTHmXTIeUBHPUKiv8ZdYqXBr1kMKNbt7z9+O 6KbshVmHUyZsY0ou0u5pX4Z1jGdTsBX3wq/t0uj/fV6MvYGgXimeC8hixX9Ulfr1HH8WCjoGmRx mlUxqf1tp34nDf5yOLY1Um96eoSG1Wb6Sbje2+rpgzgl5lEOoe18xKWHRtOCCbiHD9Xr4Hqy1sP VuG7ncxagpuVZUM/rBgqk0W7b2kljqat+e6JL2jI5xxUcZQhGGkDPQG+nczaTRxzwPfkP6Er7/U pCT7Go7hbRf0EDTRuvz1YCnDb1sYgnjHPBhIzaP+QxGEccTa4fIAl4oFgHYd95qcIfwY8=
X-Developer-Key: i=flavra@baylibre.com; a=openpgp; fpr=8657854F953BDCA31EC314E6EDF13B73CE94365F
Content-Transfer-Encoding: 8bit

Commit 7c977019c53e ("leds: lp55xx: Use gpiod_set_value_cansleep()")
changed the lp55xx_init_device() function to avoid WARNs during LP55xx
initialization when the enable pin is connected to a GPIO chip which can
sleep (e.g. a GPIO expander). Likewise, the lp55xx_deinit_device() function
should be changed to avoid a WARN during LP55xx deinitialization.

Signed-off-by: Francesco Lavra <flavra@baylibre.com>
---
 drivers/leds/leds-lp55xx-common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/leds-lp55xx-common.c b/drivers/leds/leds-lp55xx-common.c
index 8fbd7a846cbf..d8013dc2ebdc 100644
--- a/drivers/leds/leds-lp55xx-common.c
+++ b/drivers/leds/leds-lp55xx-common.c
@@ -987,7 +987,7 @@ static void lp55xx_deinit_device(struct lp55xx_chip *chip)
 	struct lp55xx_platform_data *pdata = chip->pdata;
 
 	if (pdata->enable_gpiod)
-		gpiod_set_value(pdata->enable_gpiod, 0);
+		gpiod_set_value_cansleep(pdata->enable_gpiod, 0);
 }
 
 static int lp55xx_init_device(struct lp55xx_chip *chip)
-- 
2.39.5

