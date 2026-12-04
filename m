Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796395242;
	b=bnMOGYP0KHi99YH66qrPnWDqJw7bSs5QzsmFRwl+79EGxJXJ2uh0x5n4707jI79b4xA8
	 28P5ZXnXTub/wo+knB+7y1qBreFZlHXdGtWsD7dwT1x8Ko0a96/qafHikT4aNZbjgroKg
	 2rNJ677h9holnGNICYdaSn8yWPyApudjAiPLTdZNqCLBd+OPBIcfAqhR6YboET0qJBGgu
	 D+JqVLd31wQQLqvWg0gyIK6vxL7TdKODBuBbBt2CrExiH2oMqzdT6uBPV2+pjn5B7tgA2
	 cLquLD07hKmO5wR1Au/Nd8rWCDXlzFtcgl1FGX+PrDqDTCTI15/ZRqwD4Urd0QbN0ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395242;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rAen5xwRdw0JpG55afWdVba+6kzh88Pkhw17CUwdVME=;
	b=4j1dmDBxv/KQuZqcNJzOv/o3s+aDPdk6wBbVTFPhys/ajNvaI3skHsq4wePIkNl4FBOI
	 WF1WAnyTPHdetergR5O7gz8Lth+eRFpnRAUDLoAT4J8GDx3ziSdddaxYCLPj+7SjxSUX/
	 9KOmIUS+bCD/DMrV/M+DAtagz3Eeuwy29CxzvLozclfNptJzglEbJOiHvMYvb0blBD3u5
	 eIJxxNVBNNmVF8GZiGmrpYmTbOtu7ImoJRq0Q8mYN/w2kQMuBcuumVCqqdenCmUrpcH8w
	 vEP3+2Y9vZZggPeTdLbR84XfeQj+5GW4f9Ir42lZQUus9GrEfjAk/8ZB1EP+q4ptyEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFkOaBLP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B7D606A33A;
	Fri,  4 Dec 2026 14:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFkOaBLP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796395242;
	b=G/vAgUORo9zyqOiO7bRqerhaoYaQGeXl9TszpgNmIfERfpyMEMJtYS6AIdrnhm0r+aAb
	 HLHST/f1t0UkYCFhwIAatSMB/K6X3Bu3S76FNPhn3tkaKJKtKqa5NWUnq7TqrGIfReR6j
	 MyMJEDVFWinPZPm+RCmMPgQvxBtmqf1wbBcUq+fuU2iTKJrZJ1y3dNL4TfNZcoFGg+Ouf
	 V3gTdNlw1PJ2//1SX4s6oSxb52YM6erlBix52DAaMVpm2/Wtk9ZAu9lVsFd3YX7Sq+v/5
	 603wBU6mMt/ULCi/pu0Y9oB6TbSSts2SPGGypi7NuDrF5LKd2r3J4uUNOWOSdr0SBFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796395242;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rAen5xwRdw0JpG55afWdVba+6kzh88Pkhw17CUwdVME=;
	b=ra29V9/20SNwq7U28qPEz/s+pLITdZKth9O8DlTkZ42lpuM+64D1amaAIri0DHrLhDtt
	 h70UmkctVHFcgap/WI2200EKoagJjipaqrqTV+bzXfpcR10Spzw8XgSrpfZltRO88GkGn
	 OWFyx3OQ7CjtZoS4aiCnZNjZ5XPb12zj2TwZUTtVjU/sgp2gQ3ZB66PrAG1Whug43NFA/
	 hOtVM4iyGplflowYv+ynZQiME6GNG8Gj9ObO1veCmwhJooFbRvhNUhayAuNLukxnSfJ24
	 u4mVdO6iBQfELAu0F68B8XTPsXm8d9rUaJZqIrZbFRUEs3SW1hNKUgBQyJb8DAc4Ffw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D70C1F00897;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395242;
	bh=rAen5xwRdw0JpG55afWdVba+6kzh88Pkhw17CUwdVME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cFkOaBLPfgokGM1C8UyTzShdtNPKd3sAMb6RmAcfUgug9+WQKu6SWVBIu/pPvTLfc
	 U+jb12tyl9aKNO+T0ywE1MhtIdnLJ53vjxcDBKOZ+szXvJoZdIlLY16HY77VeYsZCd
	 8SY3PLj8nXuCMx/y8dmJeiPeLNEgh472b9ewnyBZ0TbK56fds9//OcXElC/9ZVv/4B
	 mxZ4Fb1hGhxd0nrZlhgfM+Tl3YGe/mdfbRpDE7q8slLev6ehG2Z84skTFR9fdpUWXH
	 CNdjbAzHaRkA752IqzGEiXSPunYgOhphNB7LqwR7XEP8J9cCfu9lrRGyUDhVvkCqJF
	 5SmXAZt9dFBfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 16E544DB64;
	Fri,  4 Dec 2026 14:40:41 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:40:37 -0800
Subject: [PATCH v5 2/4] dt-bindings: leds: ti,lp5860: Document I2C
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
Message-Id: <20261204-add-i2c-support-for-lp5860-v5-2-4cba58fe3c5b@gmail.com>
References: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
In-Reply-To: <20261204-add-i2c-support-for-lp5860-v5-0-4cba58fe3c5b@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>, 
 Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796395240; l=2354;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=fVLEUdVNFEC2aZv9Ut7BOIFpb15zDg3FI5ozaL788eQ=;
 b=Zy+cTwDzJnwHIPa8Emx4JectuesA7/Y2CcBCArByZ+ZZHeSHrl/KZX1ZTlLr5a+3qEv3x1u6E
 y/i6xU3oYvnCoxgLhjMwfMKuIA4aKuuWALnFlPg62acsCIIBdjNKlp2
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
 .../devicetree/bindings/leds/leds-lp5860.yaml      | 45 ++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-lp5860.yaml b/Documentation/devicetree/bindings/leds/leds-lp5860.yaml
index 710fec3738ed..8a204c4717af 100644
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
@@ -89,6 +94,46 @@ examples:
         led-controller@0 {
             compatible = "ti,lp5860";
             reg = <0x0>;
+            spi-max-frequency = <12000000>;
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
             enable-gpios = <&gpio1 1 GPIO_ACTIVE_HIGH>;
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.43.0


