Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798536052;
	b=C4vrr/Q8LcjIp+D66y+LJFrp4Wklk5wOnkQj3qe9q4+7YqXyQiYHwYBWZMpQjK2+E2k9
	 G7+tQGRJuUYvudNN3wPCifDtPvcCUB37A+FsqgcH07ASQn5Ddl5ni+UvwTwkj605ELaQQ
	 CwgcuxM5P+M6cLopfG4lErIaeLhKnC01V5QVjJxqRM2rq5f7OOFeBW2bTK/Ccj3/D196i
	 3D6bXgf3XyXYZhN6Qw8Ru/B3SVN1R9gQkPNopOaR0JrcOqWa5HztPf/ISIH3rg9IMZJbF
	 m24C7745dv/pyA9SbYuYNqEUSgdTs6w6lz0PdUpv0+tbMkG50UI6ybqhNknZU65H9dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536052;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GOZaWnRO8Aui96Ot27vXxz5EZruI7rcakbfCscAkJyY=;
	b=qlCJJgxom5JloogYjUakCmhHAd1EF4WZrM+/5jslDdK70Hscvq83Kgaz2iyn82MxKgoc
	 FB/5WjvVoehOgdphm9kpoGLp7IzIs1ARaDcuqnCvsf1dBP6jbEguhrwpViOJNPQKmJ5r1
	 MKYDcQIw1WYSpWlWBESghbXyKW3XH7/I9fh5tsPfon4U0xfJ0p7Yjol+5ySNK5iVNxdOG
	 8gyeWz+wJ8j5Jhx6Xo42/x7OqhRqY8jkD8t2p4wsVJiHIJ7R+Izz+UFb868p9t8hA5BXB
	 WdTbINdBfDRr9URPRYrKSWedqzw21Tff5Pp1GoYUekRa6PwUilcyQyulp7tYiwT5QwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RStECXsT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3E1606A31F;
	Tue, 29 Dec 2026 09:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RStECXsT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798536052;
	b=tFmvyBUWjPkhg8dXy3e7nDKW20MNI1obqIeICDBD3gYPmZ1gsfbmv5LMtTED6oI16orL
	 ii+wWC4ApQg7XgwMLWU2NOMxShnJw6opinF4YQ8pBotqHZ1/EyiYt0ArA5MxI9DI2BWKU
	 puJ57U+3WiJAhOwtrrWKsb9l7eMyHSIS5ktC38uz0W8Y0m8k2kHb+BrA/97aH2gBpKBFS
	 7bGF9SuzfxJjPAJRoml5saAGhL/NlEBx+YuvgIXF7JUUEk0tbo8GxhnktRS+PVBPka+IT
	 L5ie6rJDlze9jcZj+pK4taNRafnNnVUdM7g9zFNTwmLfBuz2VfrX23wQYN6aFBa4VYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798536052;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GOZaWnRO8Aui96Ot27vXxz5EZruI7rcakbfCscAkJyY=;
	b=eoyJUa8kB8tqvbAlBRWp7MqFQDTvhsidbninH7D/DxVUlbeIdjGku63pDhCsrsIwPFhQ
	 r5oOpD5hYsmeQ3I8bEytYt+KsrD4utdPCUshnQdtizPVkvlglvjkJAS/U8dJzANJN0ygd
	 xBP9e12dMAotIRprHup3xBz0m8cAIQMwj6LboEZRoI+Fz0Yv5ra8G68EmChe7HqUZKneD
	 2VFNBqE1iGVc4Jj29soqBSq8g9M+oqDm8PTLNd+f0UsnN9Mhy4RuTkdksQrVU/6l/uRrF
	 05/AFv07ZbQ8X8FQjkVwTBqjLoICAeWpmZq4M5w1w8K2iJf1UfyGmlZGEmMQ09YhZxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D802B1F000D9;
	Tue, 29 Dec 2026 09:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536052;
	bh=GOZaWnRO8Aui96Ot27vXxz5EZruI7rcakbfCscAkJyY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RStECXsTsV425kwa4mBU15rp8NhCH8+WkwYWgn5NrqZmW78UTnSzETnHqRqZN8BM/
	 3qt7NTGzW7xPfkRZmXnC16M1BzmFnuRMVNPZDBw6s5v6puKdSpQoFlq2JkGjwi490l
	 QkgRO7V4pMMJeifD5/GV8EcAVFf2Raod/u0vt3OeqyvxlPJOYjmWfi6F5spdg6HktM
	 tJkPJ/BkskPq9Q990+LpzI6kgx1LJ69HE1PCqu5nF7G9ZS6V0LR2IPduMWypY8nCxk
	 FkfB48/iOnUQGZ3TVoyL/y91H8o+KvYIAfAf4RUit4M0QexRxEI8ucscaMqiwMFs+p
	 uxb8Ew3Oeet4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C182585E5;
	Tue, 29 Dec 2026 09:20:51 +0000 (UTC)
From: Samuel Fritz via B4 Relay <devnull+samuel.sfritz.at@kernel.org>
Date: Tue, 29 Dec 2026 10:20:23 +0100
Subject: [PATCH v2] leds: mlxreg: Return LED_ON from brightness get
 callback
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
Message-Id: <20261229-mlxreg-max-brightness-v2-1-aa88d3cb534b@sfritz.at>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQrCMAwG4KuE/3mBNerAXkV8qC52AVclESmM3
 V3wO8C3IdRNA5k2uH4t7NWQSQbCfSmtKtuMTJBRpiRy4vXZXSuvpfPNrS6fphGcpkM56jymc0k
 YCG/Xh/X/e7nu+w9lLCY8ZwAAAA==
X-Change-ID: 20261225-mlxreg-max-brightness-163a4ed019a1
To: Vadim Pasternak <vadimp@nvidia.com>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Jacek Anaszewski <jacek.anaszewski@gmail.com>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Samuel Fritz <samuel@sfritz.at>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798536050; l=1531;
 i=samuel@sfritz.at; s=20261228; h=from:subject:message-id;
 bh=Uu7v56dj8ya5iEsKt1m8vXo0T+WreM253FDe6WLNo+E=;
 b=r9sPGlRc6yJdxuxVFla4WSB7QOuy7HYCahDJu7VXCz1nhRBo7wL28zjZwUBjDrDDMBvxC9e4J
 0bvQboolFYYCRgm05itlIMYQHcqbagtqEXM4+Wz2MqiswYGwjNR7M5J
X-Developer-Key: i=samuel@sfritz.at; a=ed25519;
 pk=Epozph06g9TvQJcra/Mt8uDDwDO8QQ3UJCM2psJ4ons=
X-Endpoint-Received: by B4 Relay for samuel@sfritz.at/20261228 with
 auth_id=2035
X-Original-From: Samuel Fritz <samuel@sfritz.at>
Reply-To: samuel@sfritz.at
Content-Transfer-Encoding: 7bit

From: Samuel Fritz <samuel@sfritz.at>

The driver sets max_brightness to LED_ON, but mlxreg_led_get_hw()
returns LED_FULL when the LED is lit. Reading the brightness therefore
reports 255, which exceeds max_brightness.

Return LED_ON instead.

Fixes: 386570d76f2f ("leds: add driver for support Mellanox regmap LEDs for BMC and x86 platform")
Signed-off-by: Samuel Fritz <samuel@sfritz.at>
---
Tested in a VM with a test module providing a fake platform device
(register kept in RAM): without the patch brightness reads back 255
while max_brightness is 1, with the patch it reads 1.

v2: v1 was meant as a test mail to myself but reached the lists by
mistake, and it was mangled by my mail setup. Please ignore v1.
Link to v1: https://lore.kernel.org/r/20261228-mlxreg-max-brightness-v1-1-57da77cc886d@sfritz.at
---
 drivers/leds/leds-mlxreg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/leds/leds-mlxreg.c b/drivers/leds/leds-mlxreg.c
index e428531f4ac5..665f11e3deb8 100644
--- a/drivers/leds/leds-mlxreg.c
+++ b/drivers/leds/leds-mlxreg.c
@@ -125,7 +125,7 @@ mlxreg_led_get_hw(struct mlxreg_led_data *led_data)
 		 data->bit) : ror32(regval, data->bit + 4);
 	if (regval >= led_data->base_color &&
 	    regval <= (led_data->base_color + MLXREG_LED_OFFSET_BLINK_6HZ))
-		return LED_FULL;
+		return LED_ON;
 
 	return LED_OFF;
 }

---
base-commit: 811324a0480318c72c662f66b2f895998ded4be7
change-id: 20261225-mlxreg-max-brightness-163a4ed019a1

Best regards,
-- 
Samuel Fritz <samuel@sfritz.at>


