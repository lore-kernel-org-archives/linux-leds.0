Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436799;
	b=Xg+ScdN+c7pmcJdoFiIxgRCBN5J6y3vTWjo7GvxKg4I1lAjELHP5jXoE78mXcMeZK3JI
	 qRmmqoJXO30rT8LrzEfZQM7nKgtHfkv2HGAd03ICdmyRaJ+p1Dy9J0Y8/RqZOnossFFPk
	 I68zB3qDRFiCRQgkmsnsbZenpeD84A1sN/CLTPBERZlGwqOkKPwgCd3tTR2jBjKHgr2Lz
	 r9/y16A2i/Moc5VeuX0Dw1rDuItFUS16Gc1WlR3I8UTJ2Q2Bn8Oc42sfV/AGjYNlI6DtZ
	 fxS8HC/2Wh8EwghjIJmUrXPXmz2owd1RzM1MlAvL8ac/8c5Izfbik5kO3rbIjwEa1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
	b=Amk5xQuZwcnXX7NYZeRFu1eknTISDS3KA+kz0dhSGiRn8C5c0mBqxnXdtCCpDax73ZIo
	 DlaBe9bvpuT9qdh0VOx6ORDJ8Zku1ImQYj3mffatC6rlnVtUC2cQEKpagB1volMCNihrV
	 3bTYgv41scxE8ebLLnp6gCpsKQCG/eRhzGb1gJiqR+AmxIoYn83d4uuL7T51BFGGOh6JW
	 EGN6SOpGhgji4E8zQBP7YJahFNxoJfE4YZEjx4zFa/Gj9Og2q+sQ2T2IKia7RJ7RjLOX1
	 yHxwoJXL9mkvC/Xb3pA+KQ5ISVr6HcQF5s+j0j07Imvn8N373xNZ+aaxtp9NxmeCc4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PjnFN/ft";
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360B9606A336
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjnFN/ft
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1546179e87.1
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 07:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436797; x=1798041597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=PjnFN/ftF37kx+AE7bznD1+CwUQs0npNbc1GVtoDOf7zQ7sD4xqHe7ldERcUzWLOQj
         IXYeulJb9O0BclZkPac5QFKgk5RNj/DJYT6eR92nyIFHR/wiXYTvXmFBcBG632WJMGEM
         oe9aTwv9Qe2yRtgvNTAAJO7xqjX2IPkPfJyfp5s5M+yvLtRlParJrNACGgthdWOSFcIZ
         /zuK/HwXhvwRn61/76IpIABWBIvFfwcbZech0NbAdyGEHikvMyifW+bnN2MF1Ldy1iJk
         Rh2KJR1X5fxZU0P1oE04+E3UWkFboyWJ6ucPKre0cSXnAvbqXX9xstaqUV5QFcklF8OA
         xULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436797; x=1798041597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=wkvUCm4kX7mOXZv066btS5Hpoip9K4nrrygYjhGfYEQUnYCc2u0fN9YZj7q7Js9KdQ
         xNNaeaEQFnhqg5J9biKlv9qjBuSKfQttXBYDdcUQjVjO+SMjpn4AO3M//rft0wV9VB4q
         NprHaE2RHRbXSnWSPviiPJw8dF/AK+lY/OoWuSZyPH/GROnliUYda0jVYFqkhMZyZ2US
         UFjOtL0VyUkH3o+VcU0EkN3lIRdMWXexReUikfaHSwwE5bp4XGAzVro2aS0N7BFfIxsQ
         rrAn2KKzQ2YtSYUyuJ5yYJeaMCLjt9yayxT1Mv1v25bDLGgW6dAAVrgkCuqw13DfDWrR
         c0lg==
X-Gm-Message-State: AB4q+uEyw/o2UeGE4PXytq0HDFSyUs1xGT7Ib4PxAY8RIkaAcDv0GmsQ
	hQHsRK28fXe1SXNYolSYmFJ4yb18my38kTiwxmO2bPJgpudQ3ukiqeVl
X-Gm-Gg: AZFdTZdKfP9xCr1qzjUMkD+vnspvyqV2fpJQrvG/fSRcNeooOhIGPwH632BwPVdEB7i
	JoK6TvbORoW5+O0H7oLNpSTRvG94ibq5oVawf8sbs4DsVKPKRIqJGAbv2Gehm5PQxgn5Z8GHiWN
	kSLyBKUWE55xADU2wSpquUyBoFKGt7hUU0WYajzIFoSp0WoGAcDmIAr8ZGwFHGJRJLONHAO+5R0
	rAcDeO9WxS5eUiutmkTgWV5NFKcVgB5VE9vM50B3miumAJG6O90pC7LT251aPemR9z2JGl2nwCg
	OjcKcnzpv8U8BVYi0gKNgz1PT2Q+a0wryrhrDXEoiQyWtwLvbUzgt63y25sBhFgO66V23Ryma4X
	J6ppKntGpO9y5qzS89hB0rOEkBLG86JnzgBfnxEX0/zXvf/TaBRBf24K26I2/RRZYg38BXjFQEd
	Mbg6nUSUaOzdYrjW966jtscyAOihCP0qJKps4a844zTNVL/PpIA5W0PaxS5XwgEvXppHP4XxG5Z
	GD4yKeWgl3BO6RJza0t2LfIq1J+OlriFUCQ+U4EHer76fG1tT7opGER86dEwrH8tfyuZ4StMucx
	91ePzigznEXU2uP8gIY0LLd/HxSYodOKrUSNt1zXV+ubnUgJqjWxFv7F1g2Qyy7AW6rMxFWKXKf
	JKdO2hxrljebQNmkrQ0hCUZQKKH8X8pg=
X-Received: by 2002:ac2:4c50:0:b0:5c3:a0b8:a66a with SMTP id 2adb3069b0e04-5c54bfda37cmr876750e87.40.1797436796693;
        Wed, 16 Dec 2026 07:59:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:54 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v9 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Wed, 16 Dec 2026 17:59:31 +0200
Message-ID: <20261216155931.420378-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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

The AAT2870 supports a dedicated main power supply input alongside parent
power supply for its internal regulators.

Add support for retrieving and managing these supply regulators
(vin-supply and in-ldo-supply) using the regulator framework to ensure
proper power supply dependencies and power-up sequencing.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/aat2870-core.c            | 5 +++++
 drivers/regulator/aat2870-regulator.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
index 0fc9e18cae85e..183115452004c 100644
--- a/drivers/mfd/aat2870-core.c
+++ b/drivers/mfd/aat2870-core.c
@@ -14,6 +14,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/aat2870.h>
 #include <linux/of_platform.h>
+#include <linux/regulator/consumer.h>
 #include <linux/regulator/machine.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *client)
 
 	aat2870->reg_cache = aat2870_regs;
 
+	ret = devm_regulator_get_enable(&client->dev, "vin");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "Failed to enable regulator\n");
+
 	aat2870->en_pin = devm_gpiod_get_optional(&client->dev, "enable",
 						  GPIOD_OUT_HIGH);
 	if (IS_ERR(aat2870->en_pin))
diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index c2d67f99498e5..aea9a5526a110 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] = {
 #define AAT2870_LDO(ids, match, vsel, vmask) {		\
 	.name = #ids,					\
 	.of_match = (match),				\
+	.supply_name = "in-ldo",			\
 	.id = AAT2870_ID_##ids,				\
 	.n_voltages = ARRAY_SIZE(aat2870_ldo_voltages),	\
 	.volt_table = aat2870_ldo_voltages,		\
-- 
2.53.0

