Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285761;
	b=IFQk8gmPjGmr81fQhS7SaGmJfKnT8pWw9nEe87cP8R1lXvIdRNwvP1h3gORM0p1SSUjl
	 KrtKaznlDp++gNmyCLwjRdJyKyIwJ8grvxSHEbbz8ja1R1EK6OX2vSuzCAhDN/7zJIySb
	 XO0Jwim4bGZpjGJcF/nibw/OnPBTTKyM27h+2XjCs0FcXpUrLA6wUznfF0vatjEj407Ko
	 WX5yt4w+/cPNfrqper3ARwmojtq5M0dqLKoTnIPgzlFR5zf+TyWUoIHP42rlq4GofZPT+
	 CuRUiIlvY2hugtDQrzpT2keWNT/yWfzrDvHmE80AADfmO/VnvsyB6hjgCrBlp3Z3xzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PYMHmO8NnekhidmpIP4mraS/OavDdk9fSOz8ziFdxQE=;
	b=44DRAlpzr+zWTnbLJS65laWkbGge/8avqNtcI2gV1MGXO4Yyk8pQpZHm9QlCGti9bNPD
	 ngFKYhrDkosW62XKW9bTuQGmvKdh5v81E2aF2AnNr+O7nTfYBy4wnRDQMBMpzoTWO8HyI
	 NExUDzyueIo/IhDECg8UmMTdknPzo5EjSZgKvl/Yqs7cgREo5+I6fyNl12Jj/xYcmtT9u
	 gljCJ3FIaD536+hCjGP5of5chQYH/zDhvst/tiFZhHO+fT5Ro2klsB3dElindbbCbxm7C
	 Q/VBOTlaUPZ6yNQ+PxTwL7PoBwVfMJljZlAkX9tDrUQDqbJddj7p7bguheW3qMb7Yng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQQUzwDm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D182B606A337;
	Sat, 26 Dec 2026 11:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQQUzwDm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285761;
	b=dDJIuHoWKFfkI8xTowvfaTj+Agc+szOoLiZpa3Jv8EGI203aYTzvBqdebCl0JuFr5kel
	 u1P1CxLSJk7Mqkk7g5eklXmlayW1e5cJRZMNr36E2tnvqQ6GUgofE8VLH4pjYoMRnuKk1
	 UcUOPXzSNOEnWJxXwC3aYrV8zQIPVrk+gZxPjzC2Z3JjDgeRCFd/tMNf94UkJm8214vWB
	 rwdEub07ZMi8k5qwMgSCOSK9SfxZOCfuqDyHDh+wgEqybpnK1U2W6Qg2lgQaHEJbceHoK
	 WZOfnCuEZh8mWPG7uaMYw0+mwVUROYeZ6UFcUgmkpDeJ+ltP3PZtQ/49uqt2AIVbw0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PYMHmO8NnekhidmpIP4mraS/OavDdk9fSOz8ziFdxQE=;
	b=qBz85Ov/Q8eNaWJg53Y9H0yYHWipu1dh9zFJVb9xXjgYTGOjjut2K3FGT/Tif1/DPcNk
	 7f+aI1/m/eSgo6XrND6DwKjenVKkfcYot+pgg2AeasPTsTC4o8qLAi3PnOnC/gINwe36m
	 DNEp9bx+NnFQHVrgojkFbtoVAWDHFe46MUVIB1ewL3nszv9JPIC3kaiIoYP+xtRi1YPY5
	 jFliliD+07Rkf+JVigBY41ZRdLfda/9POlN3lZdk8PbKgjEwWiGmkZ5jdncLkK6NNKoBE
	 gC+Swo+Pp7cyKf1v0F46Bkz5W3ih6q74y+5FJAp1kzaT8Tyz3E+y/NzD2gxFnCzwvEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BB121F000DC;
	Sat, 26 Dec 2026 11:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285761;
	bh=PYMHmO8NnekhidmpIP4mraS/OavDdk9fSOz8ziFdxQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lQQUzwDmfdeVJSKe+vqm3s5G/48R3ZJ0hIMFjW4p+QsrgB0b6Jc0PsJ4E7+HbUNGn
	 ByR0tzDqeDQ3TuxLbWAHOZU0TjEmwN8dXSFzL5AD117BwK6Q186tekEgLHxD/3Xw49
	 0QBUiCrtXkkplEoqtkQ0il2aE/6w6/EWsukCd2mxbY81WwxaXZVG7Cp+yKsS0vZplQ
	 YodykLVabshVxdXUj1agNjBVxOckA4svihxmu+W7J/XnLcfh0tg70fLKm1qKJvgsAg
	 XXMYvJ7BxGTW7b8KVUuuzmRD/8Y3mXhqbch4z4YkZpSVcrzzHLuiDa3Ahqgj+Tf8BR
	 48YyfpnCi4phg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D32657C60;
	Sat, 26 Dec 2026 11:49:19 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:18 +0000
Subject: [PATCH v5 1/4] mfd: sec: Skip IRQ handling during sleep without an
 IRQ chip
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
Message-Id: <20261226-regulator-s2mpb02-v5-1-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
In-Reply-To: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
To: broonie@kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com, 
 conor+dt@kernel.org, robh@kernel.org, andre.draszik@linaro.org, 
 lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285757; l=6408;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=QsjeuOZmqe3VMSrsEmNa3hvpwR8W1MJ5uXY+QmNxgtc=;
 b=9O10Q+9iWF31m2pNC3p0kk+qI6JuUY7UUlferh5FY/eI1X5vz96R/ZA7Kmdkbd0NPYb6ZpGQX
 GBGHzI+zPJbB6TzHZT+ynuzLMUA6xS/FLzUCRlmzhtG3byTRkpslL2p
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Moving disable_irq() and enable_irq() outside device_may_wakeup()
made the PM callbacks call disable_irq(0) and enable_irq(0)
unconditionally regardless of device_may_wakeup() for PMICs with
no interrupt specified. For example, at that commit the
Origen S5M8767 and SMDK5420 S2MPS11 nodes already had wakeup-source;
without interrupts. The I2C client got IRQ 0 and sec_irq_init()
returned success without registering an IRQ chip.

An IRQ number alone is not sufficient either. S2DOS05 can have
an interrupt specified but sec_irq_init() returns NULL for it.
The driver must not disable a line it never requested.

Clear the saved IRQ number when no IRQ chip was registered and skip
both wake and interrupt operations in that case. Also omit child
regmap IRQ resources when no IRQ domain exists (cloning the cell
array only if any cell carries an IORESOURCE_IRQ resource, and
clearing resources only on those cells) so mfd_add_device() does
not expose raw chip-local hwirq offsets as Linux virq numbers, and
track enable_irq_wake() success so resume only disables wake when
suspend actually enabled it. Drop the stale @irq_base, @irq_data
and @wakeup kernel-doc entries for previously removed members in
struct sec_pmic_dev.

Fixes: 360d15d6ef6f ("mfd: sec-core: Fix IRQ handling after resume if this is not a wakeup source")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/sec-common.c         | 84 +++++++++++++++++++++++++++++++++++++---
 include/linux/mfd/samsung/core.h |  5 +--
 2 files changed, 81 insertions(+), 8 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f852564..362d582 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -11,6 +11,7 @@
 #include <linux/err.h>
 #include <linux/export.h>
 #include <linux/interrupt.h>
+#include <linux/ioport.h>
 #include <linux/mfd/core.h>
 #include <linux/mfd/samsung/core.h>
 #include <linux/mfd/samsung/irq.h>
@@ -22,6 +23,8 @@
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
+#include <linux/string.h>
 #include "sec-core.h"
 
 static const struct resource s5m8767_rtc_resources[] = {
@@ -189,6 +192,61 @@ sec_pmic_parse_dt_pdata(struct device *dev)
 	return pd;
 }
 
+static bool sec_mfd_cell_has_irq(const struct mfd_cell *cell)
+{
+	int i;
+
+	for (i = 0; i < cell->num_resources; i++) {
+		if (cell->resources[i].flags & IORESOURCE_IRQ)
+			return true;
+	}
+
+	return false;
+}
+
+static int sec_mfd_add_devices(struct device *dev,
+			       const struct mfd_cell *sec_devs,
+			       int num_sec_devs, struct irq_domain *domain)
+{
+	struct mfd_cell *cells;
+	bool has_irq = false;
+	int i, ret;
+
+	if (domain)
+		return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, sec_devs,
+					    num_sec_devs, NULL, 0, domain);
+
+	for (i = 0; i < num_sec_devs; i++) {
+		if (sec_mfd_cell_has_irq(&sec_devs[i])) {
+			has_irq = true;
+			break;
+		}
+	}
+	if (!has_irq)
+		return devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, sec_devs,
+					    num_sec_devs, NULL, 0, NULL);
+
+	/*
+	 * Without an IRQ domain, mfd_add_device() would treat regmap hwirq
+	 * offsets as raw Linux virq numbers.
+	 */
+	cells = kmemdup_array(sec_devs, num_sec_devs, sizeof(*cells), GFP_KERNEL);
+	if (!cells)
+		return -ENOMEM;
+
+	for (i = 0; i < num_sec_devs; i++) {
+		if (sec_mfd_cell_has_irq(&cells[i])) {
+			cells[i].resources = NULL;
+			cells[i].num_resources = 0;
+		}
+	}
+
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE, cells,
+				   num_sec_devs, NULL, 0, NULL);
+	kfree(cells);
+	return ret;
+}
+
 int sec_pmic_probe(struct device *dev, int device_type, unsigned int irq,
 		   struct regmap *regmap, struct i2c_client *client)
 {
@@ -220,6 +278,8 @@ int sec_pmic_probe(struct device *dev, int device_type, unsigned int irq,
 	irq_data = sec_irq_init(sec_pmic);
 	if (IS_ERR(irq_data))
 		return PTR_ERR(irq_data);
+	if (!irq_data)
+		sec_pmic->irq = 0;
 
 	dev->coherent_dma_mask = 0;
 	dev->dma_mask = &dev->coherent_dma_mask;
@@ -280,8 +340,8 @@ int sec_pmic_probe(struct device *dev, int device_type, unsigned int irq,
 				     "Unsupported device type %d\n",
 				     sec_pmic->device_type);
 	}
-	ret = devm_mfd_add_devices(sec_pmic->dev, -1, sec_devs, num_sec_devs,
-				   NULL, 0, regmap_irq_get_domain(irq_data));
+	ret = sec_mfd_add_devices(sec_pmic->dev, sec_devs, num_sec_devs,
+				  regmap_irq_get_domain(irq_data));
 	if (ret)
 		return ret;
 
@@ -324,8 +384,17 @@ static int sec_pmic_suspend(struct device *dev)
 {
 	struct sec_pmic_dev *sec_pmic = dev_get_drvdata(dev);
 
-	if (device_may_wakeup(dev))
-		enable_irq_wake(sec_pmic->irq);
+	if (!sec_pmic->irq)
+		return 0;
+
+	if (device_may_wakeup(dev)) {
+		int ret = enable_irq_wake(sec_pmic->irq);
+
+		if (ret)
+			dev_warn(dev, "Failed to enable IRQ wake: %d\n", ret);
+		else
+			sec_pmic->irq_wake_enabled = true;
+	}
 	/*
 	 * PMIC IRQ must be disabled during suspend for RTC alarm
 	 * to work properly.
@@ -344,8 +413,13 @@ static int sec_pmic_resume(struct device *dev)
 {
 	struct sec_pmic_dev *sec_pmic = dev_get_drvdata(dev);
 
-	if (device_may_wakeup(dev))
+	if (!sec_pmic->irq)
+		return 0;
+
+	if (sec_pmic->irq_wake_enabled) {
 		disable_irq_wake(sec_pmic->irq);
+		sec_pmic->irq_wake_enabled = false;
+	}
 	enable_irq(sec_pmic->irq);
 
 	return 0;
diff --git a/include/linux/mfd/samsung/core.h b/include/linux/mfd/samsung/core.h
index e489ca0..0308032 100644
--- a/include/linux/mfd/samsung/core.h
+++ b/include/linux/mfd/samsung/core.h
@@ -58,10 +58,8 @@ enum sec_device_type {
  * @regmap_pmic:	Regmap associated with PMIC's I2C address
  * @i2c:		I2C client of the main driver
  * @device_type:	Type of device, matches enum sec_device_type
- * @irq_base:		Base IRQ number for device, required for IRQs
  * @irq:		Generic IRQ number for device
- * @irq_data:		Runtime data structure for IRQ controller
- * @wakeup:		Whether or not this is a wakeup device
+ * @irq_wake_enabled:	Whether enable_irq_wake() succeeded during suspend
  */
 struct sec_pmic_dev {
 	struct device *dev;
@@ -71,6 +69,7 @@ struct sec_pmic_dev {
 
 	int device_type;
 	int irq;
+	bool irq_wake_enabled;
 };
 
 struct sec_platform_data {

-- 
2.98.0


