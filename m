Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150907;
	b=iKXWrCg6+DctDvmw1fm4s+MQQKGlm2CAc3mv3G5CMBgjiQglYIk9WseUHf9Gzv63OcqF
	 MP3ak+Ok54m1aRrB8U/E21KisWwutaQmijM8ByccHK3IdUJ0hyuCDcnVwSOseD2cDykhH
	 8M11rRUj2KIVk6drKEuNFK3vKPSxtGhdcKAVSaW0edxWvmjuP6pZCPJGDgHQs1qx+UL6T
	 0uTs4V5aWZZiFIoRxERxjvoNwhTxonT24xWYyyp5Ey6ROsuUSnF8SEzLKZ8QvC2+WE8jU
	 xdjYBw+jj3T/iCCyHXnFA2cM6lqIhjXF3bKx8+8msn+bx9H/ZFDTqlFzPWE6AKsSoVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150907;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=b/jXFueLp6/iEmhISRjhS2w+dJhPsZIlMdFVkl2dqGc=;
	b=wpcTTNgtSLEhz4ekpV18GEd2FXXJYHAWZAZVJ3dCPIKDUseSg2Y/hwLmbkiKapzj0Jee
	 SFZtj0Uq6yZ6UrzTCgT1/SK6v3so8+SaYLoEuDc8+z6jjFzaQpdZI2gGubAbF3oTmblIS
	 eAP1cM7hoxUai63wfE0tWwK8MyTEY/+9UF4kQyHUtkula99z4oi5odq23s75Inhosogeh
	 EWza5o2Sflz2oBkdjjDVQ7zSg9neRK1VRRg5MTFDtE5ZOU2psAvbPB/Lw+niO72RuEcDK
	 h7BpOSw0HiK6+rPJDSfO9W7KJAVB/7Jcw9QavYAqgDjhVfVHo0taW3f0/G4cFS9HaPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIESdciN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3688A606FB0E;
	Sun, 13 Dec 2026 08:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIESdciN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150907;
	b=Zgvatr2tEZk9MyckoaGkrjds6huy/RaecxkSbs843xHJg7VsamU+tqUYbeMYldyaOZEX
	 6fIk6ubQBqXaAN1dLLzKMIHsjGFBk9LAENAT25kHgLaVgLeosoZHpyWWjys9ET3DEqgJV
	 EZsBCogk5ED9Gd5HX2A6eEesoSNY/5XOHZkQcG74NvLu3Zi4KoyDqM+aNPa3E79zE6YL2
	 c71eRmGS8lNQfmECHNbu+76V8/TadP1hwiX3wx+KyAWGZRc2N9lKcX2Jrsb2u9YfL3u20
	 +XEhDBI7p3RBeO7EleEACrkYtrGjDSMyG28vAfWMri4F0F3yiziSlOx/4bxbLlzEWcQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150907;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=b/jXFueLp6/iEmhISRjhS2w+dJhPsZIlMdFVkl2dqGc=;
	b=I+aXxplH1IAJAGNezeYrav8QB1VkPstPnncWDi0prIrxF4ScnxOM4EfIQ9VU3XhRZduf
	 6S3susGYivgMamL5eur4qHfxWmwCnfj/xDBLyfKHp9VkH4Sp+rW5HPhxab0KtO9nQ+DAU
	 Yykpuf/Z70jegu/UzVGHin7p4cyhBDYeChJLp51EOaJUUhy5fi5uRLY+onKSoULsbdQkO
	 DSIRNK9DibholUqAd9AJkxc+gy/eTWBNhF95JDcq6DtWQX3/kGkpao1KphcfUblrxSNhQ
	 kd/nSxwuz4WtSEchMZW+jjqgfhYA/NrC8oOy0PmsIfaxkUtwva/tOtWSlckU1HyX+1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76E411F01803;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150907;
	bh=b/jXFueLp6/iEmhISRjhS2w+dJhPsZIlMdFVkl2dqGc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=LIESdciNWM5lzT71AxFUnNM1ixpLCoJwj0tehLyCcJDHWh/q7yEs2tEon2W2QJHQf
	 X0UJjfOhQ4zSGoKlqIj4eFEP35PJUxmrHc8aBKmdIDZeZ++kxnypz9BH4568VzyRVP
	 Eju1lknwZqKZ+n6iBrp9j2HgF1et1WyLHJdNEqGACFuRwMaayfdQpHl/yRruuENpWT
	 r73qCPbqNAx2b3xR3ohYmBlV1y7ath1iEjzAY4vnpLRGBIvS9pTUAR5/05veJp5MuI
	 8YQlel34ve5iGSqX/AxJY+kQhDuo29k8CyoRB0xeZWBQZnCCcGUQNSf/yUflOWZ7Ak
	 jj9JfZuok0PUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0576D53279;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] Add raw camera capture for the MediaTek MT6983
Date: Sun, 13 Dec 2026 14:04:58 +0530
Message-Id: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSQqAMBBE0atIrw1kAAleRVy0sdUWHEhUhJC7G
 3X5oOpHCOSZAtRFBE8XB97WDFUW4CZcRxLcZ4OWulJaGYHvXDhcyKOQaE2nejtIspAvu6eB7y/
 XtL/D2c3kjrcBKT37o9xpcAAAAA==
X-Change-ID: 20261213-aries-camera-0a83b1d8f0e8
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150899; l=2196;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=GK6KiUGUiihhX4rwcy6F9NN9jc8BxDvEYkW1ljgLJ4c=;
 b=7AaOQghcYZhVyIoDccC+KjF8hhFyMGRa3KaYe2am/sIyObH3YC7sHta3gmC4FsMO8Wxoo3qIb
 38KZ2Eia8CtA1YGNSvhMoO8+sLGS7NAi+M0/WyNKJs6XtLVPoy4eYsR
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Raw capture through the SENINF CSI-2 receivers and CAMSV DMA engines of
the MT6983 (Dimensity 9000), the HI1336 rear sensor and the AW36515
flash of the OnePlus Pad. The image signal processor isn't used.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: leds: Add Awinic AW36515
      leds: flash: Add Awinic AW36515
      dt-bindings: media: i2c: Add SK Hynix HI1336
      media: i2c: Add SK Hynix HI1336
      dt-bindings: media: Add the MediaTek MT6983 SENINF and CAMSV
      media: mediatek: Add MT6983 raw camera capture

 .../devicetree/bindings/leds/awinic,aw36515.yaml   |   72 ++
 .../bindings/media/i2c/hynix,hi1336.yaml           |   73 ++
 .../bindings/media/mediatek,mt6983-camsv.yaml      |   68 ++
 .../bindings/media/mediatek,mt6983-seninf.yaml     |   85 ++
 MAINTAINERS                                        |   22 +
 drivers/leds/flash/Kconfig                         |   14 +
 drivers/leds/flash/Makefile                        |    1 +
 drivers/leds/flash/leds-aw36515.c                  |  392 ++++++++
 drivers/media/i2c/Kconfig                          |   11 +
 drivers/media/i2c/Makefile                         |    1 +
 drivers/media/i2c/hi1336-regs.h                    | 1026 +++++++++++++++++++
 drivers/media/i2c/hi1336.c                         |  470 +++++++++
 drivers/media/platform/mediatek/Kconfig            |    1 +
 drivers/media/platform/mediatek/Makefile           |    1 +
 drivers/media/platform/mediatek/isp7/Kconfig       |   14 +
 drivers/media/platform/mediatek/isp7/Makefile      |    3 +
 .../media/platform/mediatek/isp7/mtk-isp7-camsv.c  | 1036 ++++++++++++++++++++
 .../media/platform/mediatek/isp7/mtk-isp7-seninf.c |  395 ++++++++
 drivers/media/platform/mediatek/isp7/mtk-isp7.h    |   21 +
 19 files changed, 3706 insertions(+)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-camera-0a83b1d8f0e8

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


