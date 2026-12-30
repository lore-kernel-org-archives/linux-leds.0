Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661123;
	b=5qdDC+8pVva0HFbyKUClNWTfTB4qw6itBhAI1Aa7RglN7zgVeIpeU4WfNEm1xZ/3XOn9
	 suAaAh39G/94R3lhb9X1URNfRQWOWF4bQZZy/R/8c00iiqYktLacu5jDi0JLYBqW34wyY
	 OH1gQf8zb+pYixYE/yVjfRPXJu/614qhGK8cm7qzMBaIuyi55lKlDx7+FV/fc7MTA3b/g
	 1nPaM3FZOy3gLZt3v7q3tCZOe87bt6/40H+TIQpA4L/TBSxLMsYp9fcwRt/lddzP1Zu9B
	 7544rEd03bF/e5oFtZArwXS07Ie6if2pK+qWaepSGNlVGiZKR6cPsoLzVObZm4lwlow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=WzxrB8/SRAKGMQKAUAhptyjvlI3/3B6kIJaIbGbm27c=;
	b=RxGFpUL1u0TE+dDBXKmpk2qxg++w5YpwFrSKAMZEUUa0/0i1LUD0CZnUDus3RLPuluk2
	 6IYLxOXwVDHLWAFoPWuix+0I1OQdeTB6zrn0Dsx8BhqqcOMhoXAak38sM0ZPzq3pzgfoH
	 wObdQeJXzf94ZMNcpsqVk31I2E7ROCDMsHRm0sw2Y1L/iftd0FStrwe283jb+HyISMjCX
	 6F1J41Edo6qR1buJM6jh6czVj2emdIQtBt6uYde7afDYWi3SM0lKXXqgKKfPE+if2Pz1T
	 mjHa920MNmrXZAAwaPH++K6b/Nxzjaqz+mfGT5NHi5xQq1AOsiRLmZQ71TimVqJnsyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=HOEM1DBZ;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E11606A6AA;
	Wed, 30 Dec 2026 20:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E11606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=HOEM1DBZ
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 40AF9E835A5;
	Wed, 30 Dec 2026 21:05:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661120;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WzxrB8/SRAKGMQKAUAhptyjvlI3/3B6kIJaIbGbm27c=;
	b=HOEM1DBZKehIyWdshS3Uo1FQYTZ3S4HcOmuQ+Sj7fF0P26GV05BdmxIfEdWb8YguictGqu
	T6CD+wmyV5nCNi0os/BQ/9drUjaT08GFzSpebv6Ws8HnhOrRyPE83SiuMLnMYTfSOsucLL
	5oXChgDn1255xevfVYERN6G6pSt/3ZX0DSEf9iufvKWu00xzP4jG6xp96ZHPiLDa2s2CNG
	9Er5z5rsfj8UYu5ocTOxVaZVXuwnH+kRCUw2MdjiaL5M7W0d/ZeVmKibomMkBkqcvgS3HJ
	q24Rl8tYfcWymnzjOZgVpLtPqRngYLtnaKsQ0E1HG5Z5NtFwYliSF5A1eIrGwQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id s2oIxj0aSI3q; Wed, 30 Dec 2026 21:05:20 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:05:19 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	Manuel Stocker <mensi@mensi.ch>,
	Kory Maincent <kory.maincent@bootlin.com>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] dt-bindings: leds: Add Hasivo switch PoE LED MCU
Date: Wed, 30 Dec 2026 21:05:08 +0100
Message-ID: <20261230200509.1903881-3-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230200509.1903881-1-github@szelinsky.de>
References: <20261230200509.1903881-1-github@szelinsky.de>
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

Many Hasivo switches with PoE have an STCmicro STC8 microcontroller on
the I2C bus that drives the PoE LEDs. It runs Hasivo firmware, and it is
a different device from the management MCU, which is the watchdog.

The MCU has no part number of its own. So each board gets its own
compatible. The other boards use the S1300WP-8XGT-4S+ compatible as
fallback. If the firmware on one board ever turns out to differ, that
board can then be handled on its own without changing its device tree.

Each LED is a child node. Its reg is the index of the PoE port, starting
at 0. Which register and bit belong to a port is fixed by the firmware
and the same on all known boards, so it is left to the driver.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 .../hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml  | 97 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 103 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml

diff --git a/Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml b/Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml
new file mode 100644
index 000000000000..e0d4efe78393
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Hasivo switch PoE LED MCU
+
+maintainers:
+  - Carlo Szelinsky <github@szelinsky.de>
+
+description: |
+  Many Hasivo Ethernet switches with PoE have a small STCmicro STC8
+  microcontroller on the I2C bus of the main SoC, which drives the PoE
+  LEDs of up to eight ports. It runs Hasivo firmware, which has no public
+  documentation. It is a different device from the management MCU, which
+  is the watchdog.
+
+  Each board has its own compatible, so a board can be handled
+  differently later if its firmware turns out to differ. The other
+  boards use the S1300WP-8XGT-4S+ compatible as fallback.
+
+properties:
+  compatible:
+    oneOf:
+      - const: hasivo,s1300wp-8xgt-4s-plus-led-mcu
+      - items:
+          - enum:
+              - hasivo,s1100wp-8gt-2s-plus-led-mcu
+              - hasivo,s1100wp-8gt-se-led-mcu
+              - hasivo,s1100wp-8xgt-se-led-mcu
+              - hasivo,s1300wp-8gt-2s-plus-led-mcu
+              - hasivo,s600wp-5gt-2s-plus-led-mcu
+              - hasivo,s600wp-5gt-2sx-se-led-mcu
+          - const: hasivo,s1300wp-8xgt-4s-plus-led-mcu
+
+  reg:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^led@[0-7]$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description: Index of the LED, 0 for the first PoE port.
+        maximum: 7
+
+    required:
+      - reg
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@4d {
+            compatible = "hasivo,s600wp-5gt-2s-plus-led-mcu",
+                         "hasivo,s1300wp-8xgt-4s-plus-led-mcu";
+            reg = <0x4d>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            led@0 {
+                reg = <0>;
+                color = <LED_COLOR_ID_ORANGE>;
+                function = LED_FUNCTION_POE;
+                function-enumerator = <1>;
+            };
+
+            led@1 {
+                reg = <1>;
+                color = <LED_COLOR_ID_ORANGE>;
+                function = LED_FUNCTION_POE;
+                function-enumerator = <2>;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index e47fb4f276bc..104b6da24b69 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11951,6 +11951,12 @@ F:	Documentation/hwmon/hasivo-mcu-hwmon.rst
 F:	drivers/hwmon/hasivo-mcu-hwmon.c
 F:	drivers/watchdog/hasivo_mcu_wdt.c
 
+HASIVO SWITCH POE LED MCU
+M:	Carlo Szelinsky <github@szelinsky.de>
+L:	linux-leds@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/leds/hasivo,s1300wp-8xgt-4s-plus-led-mcu.yaml
+
 HDPVR USB VIDEO ENCODER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
 L:	linux-media@vger.kernel.org
-- 
2.43.0

