Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364397;
	b=FXuxfWGQypTdg3na0eHIxVYnngrB9Ie006BKPcei9sWQhzCg28wGzsISYDl/DK4N6wbv
	 c/72aZ8izDsW00ErjuOHcGtFaudV8dKsD2g64E8PciSu12auH8w49eH2bS7NJAv0M6ViN
	 JfDprlldo0dHRSgpMUMUzHxJP6g1m0prWfOOherrC+QM2T/LPIQJJcCLDYSN4BwxtFLBt
	 3V49uI4G8+trQBKzchPOQCAd14clfWRXNsCvoI4jhCUzIgJKu1L+ZNOXeHywvr8AVbf1y
	 bkW+Y4/YrV77hZ1lBG82BPus9W7yKYezpz1T0rcHUorSl6FTay4GctfKWCtyi/vLBMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
	b=OD8sdHNtmSoaryrSnz3px7K9CyD2NiogzIS/pR2eXrNL/uQrvSxA8bn1NOr0Un3Gvb3W
	 cBCZHV9IG3RrWb4j5/AhdtDmB/8gUTAc7qtmkPfFKPnWNwu0Sgbe4JbROI9hQQWu47IZe
	 5stBFbZ55CGdenLPRA6t3HH3v92twkc1n0q311Up8Z0gouawrxygFtH5sevACd/m7W/8n
	 C5TyypQmiNcUItBmEJ32MdI748adRQDuZfBmXINNu7jRY3bh+O2Nt2AeSlRxVqGTB/ECn
	 LmIyHDd3YAqeG/PB2Wa/558haVGoOyS9Ao3az7zzL5UOVXGIpy8SoxYnld11mNRQ1nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmGc51A0;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466F5606A680
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466F5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmGc51A0
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b00804c30aso369781fa.1
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364396; x=1796969196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=jmGc51A0KOYc5BzTv65eQmwrMibYqFuCHK8V+UNwLbSKV+0R/HA6+KV3DS8O8j6FOC
         lQMTlGoeZkBYPv9DqkZFb4cN/nodyTK9rVlolyE6REH4L+9J7KYAeLJjbyeElx4tiXU5
         Mc6T/aywHgzyD9gIXBI9XO3q0MeCLngSKkfgNlg88Gd5GaBs41N9KiWClq/uGtzFaJ0j
         TQxBSn2v9vg4tH954aZOqsIqMEDiqbPKZo1l8aXiCVGqgi23MwR6qhKX8GtW20Ei9H9v
         2KsKCDmZxvAJ++QZYbSZUX/8wmEG6qKymZCnJLnxAUtQZd352JYealXzR6RIecJwdw4Z
         Ehcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364396; x=1796969196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=JJIK/WW0KnWLcCc6MHyIzTZ10JHG/yr6EkXicdPCyE32rl7blggQKLvyJlq3zZJ3vc
         gPJCQt/TbNKLuwSBZS4i7a/lk3Xees249xiITJcq0t0K8EjynQm94nh1hHoJH/UJ4FIk
         +120s6AABm0FLuu38/cgp8WDICWaCCrjkL2KyW69h/3bViHkZYm022d3Klo9MUL31Fwl
         YKUBo1HDS/0+Xv6JWhFFr6byV75kBUlzvNKkfhEN44gW3PDtIqOpMM3JqvAJX2j74D3C
         FDjC5yJ3p7a2bbIXr2LCAMwXdGgKAj+BNbACzZM4KkCDl+quc59+/wEdXNFUUIVNKpBb
         LGLw==
X-Gm-Message-State: APuU4Z8gTTzRzrofu25lsr1FP56ByIhJ5QQd8IKoBUzKnPOkdZI4c0pm
	K5pGOYy64OHz8mfXtrswlgypSCmQQDk6N3lfxnT3PKy9bPPmOcjgoNPv
X-Gm-Gg: AZFdTZf1Ltbyv2J3exqBGGj2993Hw7wys8+CO0UK2G4s3NTvATLNPyzTzVt4k3geGIZ
	+kwAyvM2s/0le0VNFKx57KsXMgFJqDxygLLZhGXUl/we/WLtlLYwmmg4NJ96kPUjbf8hapmGnx5
	c/nsoIoxRO+8SjG1n1dEjdE5puLiJE5B0KdjjlI7zd3xXTtxYLep8qDptZpWCBBYXmrT5qDfO6o
	27kRv4dNIAYEmo6zGc9AHvNrv7c+tNqC4Y8S0OVwgTkLeFia6GN/1dxPbxmZVh7ZD0y0pzuqdDF
	n3FpwLP6RD3ORz6lFx8usTYr/90MFXc2p4uNimmFWzjt42slCexCaWU+GwJHNplfa59XM1lvaaF
	W7LmoU85NRtJG0ZWVCAVre9RiWjSeCrbOjj7ubXVyNz4tv/ATuBXIgGRwabs++zp4Fe1v11JUjP
	a8ghFIsfFQK1RL+MIiLEdyv2gGr6qBOpl9zysRu7GGarBbMVoduoUamH6E1dNVZQ6ULfGpSOy23
	OgQxqhqyymTqs4zNVIGuhm2wDMS9xJ7c/X/Uel4wpcf6trjC+gPu7N61vCVvOJ1p9LXe19N0Adq
	iqb25lRN6JJF3Y1DpF3KUht/uUSvt8QFil7XvlMwqMqe5WhiX50YwZY/PDrPi/CfytKlR76+VZt
	nouNy0JawQmhRr1hepohRDGvcLIk76Kg=
X-Received: by 2002:a05:6512:693:b0:5c1:5b06:27c0 with SMTP id 2adb3069b0e04-5c385f4676emr155254e87.3.1796364395520;
        Thu, 03 Dec 2026 22:06:35 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:34 -0800 (PST)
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
Subject: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Fri,  4 Dec 2026 08:06:05 +0200
Message-ID: <20261204060605.20688-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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
index f5409dd91efb3..9017960ee73b1 100644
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

