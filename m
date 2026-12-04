Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397329;
	b=km983wyP3++fYBFpUzgXjV3KtE2IJRWqb9hV3EVNY9Lx1fh/fgPw/RUSuvLk7dTxpenK
	 Cg32opHPvRHWOIELAGuQ8UJLxMgkAvRYIFM0ewC4/cC+bdye/Ye4/BS5e1M+ehWetmAHy
	 b0Mw3DxP8nmHFaDSYPI/UbbAtw3jX8/CIlpo5cR8z0reVlJcCqAaTqqdPplf3JU81KbaM
	 VRCZvjpB4HyjDF+qqPir8ws58e3GnhBWkk3OK2bDfewYP36v03UxsYxz5Ho20PxeSpUBa
	 6D/hW8JV9vDx3j9O5VhekxhYe+4lKMMGuF9+GO0aD1gnwTLQ6jg0Np6MDXhIIl5c3iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397329;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WvAQT/zB0frra4kEWDhv4q+YwyVC/bjCy216x42EZFo=;
	b=zDUxD3uFiS/YMYMKlgcpd2iVa256Yth0vOekc6MPOL+pwxDj9fYVK2fOtzrFuhm/wxD8
	 P+YRFDBdu+Dhv3AL42zzutCFRhU4c5tRGN2WPY79UtU1K0cBiBaFIFtAsv+5DTSXpZwAG
	 ywgBkHglr6jC3Jn6McDnFRMrQw3JHJrj9ruSsQ5rAB9n8vbiP3froSQy7XPBR9Q0wMbCL
	 HGMy1t2ZE4k56K28SOjSXwvvZyx9Yx5ADAPZz1rflRbBtKdGMGXMWNnhvIqqwR5ZEain7
	 UJM6Se2R+ip5zI5qS+kVC+cE55TKVWToGy8M99exDPsnEtroAIYj+XBwnc+zDrXsFeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kp7jW9Ny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5A0606A681;
	Fri,  4 Dec 2026 15:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kp7jW9Ny
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796397328;
	b=QGRcDY1N2cqmbXFKpGM5nYZMrVp8zkh58F49Ps8K24ZXEuxV2TZ5J5oMAjRK+HPpqPi2
	 k0kZx3AympwwGBCVgpYU8SXMBRMZbRueHL4NF7VVFLfmMfxTqbrAyd1UJhT95wKJp7Mla
	 NKWWJmJKNerYc0WAOZXXRhKmP0A2sEEJufcPDO35nK+bjjq+F1gfRrFbA4qeS5zK4i/H4
	 mfmECtxhLVrsH5Bo75yP2yMR3vdbVrdrE/SGXAohao8aLrwbkVdchQh7CaE0z5K1kktN4
	 HTkQaYrRsdL2O1gyWAGjQ7x78YFSIrTObQCH47yqOlxQ5QaUb7aEN7877FNARcE8G6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796397328;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WvAQT/zB0frra4kEWDhv4q+YwyVC/bjCy216x42EZFo=;
	b=paqJfkvD9cIjTFv1QV2wmkRmLiT6rAm6VlCydzpO4qnLAdW9dtV3MGkRKXcVgzZ2Ahtv
	 CvU3scwkr4qoac+eiCwA79jhPtsknUk6e8/g6SWOhGIgEDIUFyu9PfpRVJbFfbQGYNNwi
	 JpS7GBuhpJ7DKL0ntF4WjEa0m/ilN5qI5m7LKoMyOXW80ehH+J/DbFwTt4ltcZDUgU686
	 VmutF4SFlfrxWKqW5Rj8mkv4k3LDIFnmUWWYVgv/qqpMhXffMcO9nkzdYA7yTu/Q7C+Bi
	 W8lvngAAkGEsXeSqFDYUJe4UWe7NNlUjpkDsUMarbfj2jaiDvG9foJ/ejUGmxEDophg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE1461F00931;
	Fri,  4 Dec 2026 15:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397328;
	bh=WvAQT/zB0frra4kEWDhv4q+YwyVC/bjCy216x42EZFo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kp7jW9NyYADKl2iexv73bYpFyphkQ8Y+/CGEDDRIppmrpAGr5rtxBcywsu7beSOZA
	 uk8VOUKWNNeGD4359tX6iTtOcR11G4ebEWdhGfZTD/rfckOhwj8xbY8JRvRzclKRII
	 7grKAFdyLw7/TydkUCpYCn8WQEJHEt36+0g59ABMTESV7Q9ds90cxiopb86rj8K9yX
	 8MwjZQPvDC8K9PGp19tdfA/F0lvxsyR8FyA+6+uhHR640/FJANEOO1nUPw1hAbj6ds
	 6Lm/3MutjExAt4T8MXrNmjGPsH5fFTEpksvnBCfJYerI9wKW5TNnVSXTiTjCtejG7o
	 UcwPQdT89o8zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 666204DB89;
	Fri,  4 Dec 2026 15:15:14 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 07:15:11 -0800
Subject: [PATCH v6 2/4] dt-bindings: leds: ti,lp5860: Document I2C
 interface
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v6-2-08ab1f8f4039@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v6-0-08ab1f8f4039@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796397313; l=2126;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=nhl0yiIpk80GPlaTFEtGHDcuWUZeZYqEaeOWGU9ccIU=;
 b=PE5N7Y8E9tLpNCM8Uzo0Xz7TTam6YzaYCIQUYpKE1VBTFKgUZNxH9LR+v34aCiort9xtzPeGI
 ocgQ3caW8KrAf+uX5QDw1bAYYBqNYtUtiJkcVGSO4BkSIF9BqIQChf7
X-Developer-Key: i=pladow@gmail.com; a=ed25519;
 pk=GEdL9uXOAV0PnykeFpXX87oqKs0/Ac0qAUc4Oow7WN4=
X-Endpoint-Received: by B4 Relay for pladow@gmail.com/20261120 with
 auth_id=1585
X-Original-From: Peter LaDow <pladow@gmail.com>
Reply-To: pladow@gmail.com
Content-Transfer-Encoding: 7bit

From: Peter LaDow <pladow@gmail.com>

Document the I2C 7-bit page-zero base address convention (0x40, 0x44,
0x48, or 0x4c) and add an I2C example node to the TI LP5860 binding.

Signed-off-by: Peter LaDow <pladow@gmail.com>
---
 .../devicetree/bindings/leds/leds-lp5860.yaml      | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-lp5860.yaml b/Documentation/devicetree/bindings/leds/leds-lp5860.yaml
index 710fec3738ed..a7bc59304a44 100644
--- a/Documentation/devicetree/bindings/leds/leds-lp5860.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-lp5860.yaml
@@ -26,6 +26,11 @@ properties:
 
   reg:
     maxItems: 1
+    description: |
+      For SPI, the chip select number.
+      For I2C, the 7-bit page-zero base address (0x40, 0x44, 0x48, or 0x4c)
+      selected by ADDR1 and ADDR0. The device consumes four consecutive 7-bit
+      addresses (base through base + 3) to access its 10-bit register space.
 
   '#address-cells':
     const: 1
@@ -116,3 +121,42 @@ examples:
             };
         };
     };
+
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@40 {
+            compatible = "ti,lp5860";
+            reg = <0x40>;
+            enable-gpios = <&gpio1 1 GPIO_ACTIVE_HIGH>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            multi-led@0 {
+                #address-cells = <1>;
+                #size-cells = <0>;
+                reg = <0x0>;
+                color = <LED_COLOR_ID_RGB>;
+
+                led@0 {
+                    reg = <0x0>;
+                    color = <LED_COLOR_ID_RED>;
+                };
+
+                led@1 {
+                    reg = <0x1>;
+                    color = <LED_COLOR_ID_GREEN>;
+                };
+
+                led@2 {
+                    reg = <0x2>;
+                    color = <LED_COLOR_ID_BLUE>;
+                };
+            };
+        };
+    };

-- 
2.43.0


