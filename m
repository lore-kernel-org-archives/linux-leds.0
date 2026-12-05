Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431894;
	b=c2AVyx7rXfyLAlFjJe8OIRIYUTaKFaO0THzkC0UQtTLUNg06Xk01ZJSQ459JSg0prpve
	 7yQte/VfAq+R1u6hkXaAfZbAWYFzOBsj36vSOBEaH4MVjosiXxD1QfeJ+VOpmQyN0NnWl
	 UBNjVThSuaj+x6P6YQCVM0f2WktR1khztYxExu9roxEAruL3D7fySx0CSj1uykBsdxUQ9
	 Pbgm61Ve7yRLVCZWO0YYpiEpSYC+iULnDyer/z8x6WOGZTkv23aUI/q2vsJstmLnVjGW7
	 yyBV4pp7yvEJHp9kFE/d3jEUPGABOovZnf9kpMotwYHNwVCq8C4jm7QK9RkMuAgCqWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
	b=VF97VwZc9D8joZrqm4w6OkLDps0IeL+4W3AIgXRIGhTig72l8Fm/KRfLWncbHGn/k5VV
	 AVzvQbHK9LEX9Cez3Am6tshU4evATaNCyRC7jp6OUdrAdNaOfhOzaFtA+0kPuR3YlfcQc
	 AM0e+11LZ9DTUYJVHWpQyO3FyzWw+0xXu1I7nWGIvB80tKhEuKrzzvIcOW3Fmd5SgrN4A
	 geI654sK6euiatPBC3g4x+3dhDgLsE8f4aWM3I2MmqLrt2FZc2r5wo8pLBYI14sHzWks8
	 N1Gjml+cdRLJuuR8KNNsYEcjkJfg4cvhNRD+o0KEkMPCC08pZhUe0SYN1dPM34+WaVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDeiGldx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D3B606A32F
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 00:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D3B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDeiGldx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso583567f8f.1
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 16:51:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796431893; x=1797036693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
        b=DDeiGldxpJWFbGHuYVI8a8XcRUMd2mhpYc3vCIuc0cOf7MG1nOi4DRqrHG5iAcbe35
         wsB69bA/DFGfUEr09fyhiHp4yWhjFxO/bdv5wr046fo/TcLmuEKprMM2p6FiWA0dJCgY
         fxbcwBD/TgL9ocYcqDN8eUa7ete1ejVK1+A2eRmmTmoFVb9B2/IGEPsNdjwehBooxY/V
         Gx0S5FCnCIDK7QkqkWyMbbaGqUPISpEPhVhhUrHUvp1gpj6R3jbkUQ6VbLk1TFgTLiil
         KgxfwZC+P/70OZPj/+M9HEWdejLv+uVIJhU+CPscUa3wwKGDXuaZ98xJxeXP1svx5ZD8
         xX8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431893; x=1797036693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Gp9K/0AQXzcsY4qNw0jz4/oUQBnzQ+Hd/lUQ1wP0Sc=;
        b=FaV3RSMgrf6FGYFE82kgWTyiFP/YWQdT8GeSeSFW6qj7gcuy6L6maGBQus8qXMBDA5
         e7nK+koPP41qDkcT7VW/X0zG3Ivsis8BgxRe1h0578dsNj4VFb35UKQUTWXPAHxVOoWB
         mEH8oELvEYqdkuJZsa20h6PW03FpQ88YUv7rAr7tBlZsfA8fGY9jIdpDzhUDHGkPu8Mm
         ghB+pBDO8ZYUXf6XfyEIPEjkyXtO3fYBO0SMn0/JLR0shjyZVg7JMpsWmSr5y8/6oA6d
         9K6K20DRjIWdybyeb7rRn0iWhkCyFgEKb+wtp3WANEAZwpLDFxxwSDRDZUbu2vPirnti
         i5pA==
X-Forwarded-Encrypted: i=1; AL+hErGG3ER7mp/uIRT6n208TSI9KRT+Gm6hfWLOVcrFfQHgH4l0tKox4F1FcuVOQSy87iv//4eCHdVGWCsP@vger.kernel.org
X-Gm-Message-State: AB4q+uEeeL5coqV1DyQrykXRLVBnmFoiOk+wP49DX6zHjjThxcIvIwZy
	EoqaDEyRsN6RoOv6/N/lVM2aayWf88B8hH0x7JT/SEwvorCEQg7u/8hg
X-Gm-Gg: AZFdTZdnebK0Teqa7deWMpcW+bR0lF7U3uPNSmNyfVO/bKmRBz1azqY4vJvYS0jp6pn
	0sY3UgBJdhBC1lRA2zag9g2Z7n58RfPmQpnHAoGeSjuGlBuKZ4U1hxrX0MKtVZjsVjGKXeI4sLP
	Luo/wOVwU+d1hM3W+ZXr0cacIUumNkM9oIy+AO365eltgtEzFMofE6RzR8wOqty8t5YZ4YM4Jbt
	m6xaHMkGIAYkD5R6TTuvIoVfBstVG7Qfbc44gWdNbc3xvLoITnUi9O0IxDs29kfLpyHEN858Sjw
	lK201HRtfMHKVQePVEhkr6tJ2RMr/7PqltHsKrGQyDJP3BVtRyasarPOBqy7RuQ3Qb3Y2hRACVF
	4jzqCEaxXWoitGJulljo/tP4x6pLyOpN/ocCm7DjRI8ufml6WgBD500SNZF5OFNzLHWmmd2Y1yA
	C/b4T0fRfKgqs8HOUJPY3f7KTheNUVzsbq/Q78LZDvmznbn0inaguOb0kstOyXhxwxoRXunCQ8L
	mCHvSmXF+RnKMvJ7fC4orgxm2mi+gOFNsq+334bc4z1newyRwzntk0F2XaQ6fJ7cRhxofvPaijk
	85Kef5uPvunWCN6p9HcYgRxeMN2w9qDZjlggMOvNcYT8pj1/d540f4wNnIqrEnJQIYzmtkWvVsx
	UZDnRKO2CNNKHKh686Ihe42hjKELtUwbx9i68nEGl12r2wL/G+gqXlu7JEW7RYMzvAiHQ6Xl5Fs
	/48T4=
X-Received: by 2002:a05:6000:4009:b0:4a6:d298:8329 with SMTP id ffacd0b85a97d-4d1ebd962dcmr7784821f8f.43.1796431892434;
        Fri, 04 Dec 2026 16:51:32 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:51:31 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	andreas@kemnade.info,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703 backlight
Date: Sat,  5 Dec 2026 01:51:14 +0100
Message-ID: <20261205005118.884885-3-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
converter and 11-bit brightness control over I2C, optionally combined
with a PWM input.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../leds/backlight/awinic,aw99703.yaml        | 118 ++++++++++++++++++
 MAINTAINERS                                   |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
new file mode 100644
index 000000000000..a08da356542c
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW99703 3-channel WLED Backlight Driver
+
+maintainers:
+  - Luka Panio <lukapanio@gmail.com>
+
+description:
+  The AW99703 is a 3-channel WLED driver with an integrated boost converter
+  and 11-bit brightness control over I2C, optionally combined with a PWM
+  input.
+
+allOf:
+  - $ref: common.yaml#
+
+properties:
+  compatible:
+    const: awinic,aw99703
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to the HWEN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator supplying the VIN pin.
+
+  label:
+    description:
+      Name of the backlight device, e.g. to tell several AW99703 on one board
+      apart.
+
+  led-sources:
+    description: |
+      LED strings connected to the device:
+        0 - LED1
+        1 - LED2
+        2 - LED3
+    minItems: 1
+    maxItems: 3
+    items:
+      maximum: 2
+    default: [0, 1, 2]
+
+  led-max-microamp:
+    description:
+      Full-scale current of each enabled LED string. All strings share the
+      same setting.
+    minimum: 4800
+    maximum: 29600
+    multipleOf: 800
+    default: 20000
+
+  awinic,ovp-microvolt:
+    description: Boost over-voltage protection threshold.
+    enum: [17500000, 24000000, 31000000, 38000000, 41500000]
+    default: 38000000
+
+  awinic,ocp-microamp:
+    description: Boost over-current protection threshold.
+    enum: [900000, 1800000, 2700000, 3400000]
+    default: 2700000
+
+  awinic,sw-freq-hz:
+    description: Boost switching frequency.
+    enum: [500000, 1000000]
+    default: 1000000
+
+  awinic,inductor-nanohenry:
+    description: Value of the boost inductor fitted on the board.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [4700, 10000]
+    default: 4700
+
+  awinic,pwm-input:
+    description:
+      The PWM input pin is connected and its duty cycle is combined with the
+      brightness set over I2C.
+    type: boolean
+
+  default-brightness:
+    maximum: 2047
+
+  max-brightness:
+    maximum: 2047
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@36 {
+            compatible = "awinic,aw99703";
+            reg = <0x36>;
+            enable-gpios = <&gpio 7 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vreg_bl>;
+            label = "lcd-backlight";
+            led-sources = <0 1>;
+            led-max-microamp = <20000>;
+            awinic,ocp-microamp = <3400000>;
+            awinic,inductor-nanohenry = <10000>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..e46fc60bc623 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4605,7 +4605,9 @@ F:	sound/hda/codecs/side-codecs/aw88399*
 
 AWINIC AW99706 WLED BACKLIGHT DRIVER
 M:	Junjie Cao <junjie.cao@linux.dev>
+R:	Luka Panio <lukapanio@gmail.com>
 S:	Maintained
+F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
 F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
 F:	drivers/video/backlight/aw99706.c
 
-- 
2.55.0

