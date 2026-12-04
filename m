Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344500;
	b=E6JygGaBj0vE+S+sULVZye3i4i/FOqk0sPVIl4x/Y6P79AuWn9JAneNacW62imRZWtJ/
	 mlUkAchxrOxrBGqypejbVzkRbfqMPYjCFAj/tihSr1exHvKP0X4qaNB/hleuRTjdknJbp
	 EnjbLPCjnfNUBs5EjWDk0k7HdQeCMDO71irBE8+jcuTBhySTDgtBDxOg0YHRwWNP2E5aa
	 gfOBStWMmpCUzW0P6heeyp72Y5L7t9r1zpYlpBlSZ4vAUdKSVRNCJYYPPXFimZuf7oIf8
	 PiQgd2WHOS0uS/PptmwCVsXQDOAGbpd3wiVenVekoLoIEZTNUOYpV/yT9NZcM82f2Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344500;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rAen5xwRdw0JpG55afWdVba+6kzh88Pkhw17CUwdVME=;
	b=VFyvjXHY6xT433eaLG22HvVuI0NjMqyoSgdChLZ+kxlNhn1gWSox1yqJUzKqSeqHNH+N
	 mZfMuhepH5br6oz9Wuo2pAkzcLeFLG2TKcQ7dg8BaNedU48L/HRsPdZwzzsuuEQzoBjql
	 O5Nr3VU08DvhxbKejk7SHMivKbW9fu2Yti4htdcBMMEWnDX5hy94xHG4cf8KHitFGIMBc
	 nKcp1E9Ucgzr+mDVLhg2eFl0cxgKZB6vz2euhe6/p+C0zhCEg7s9EbyncqqdwaFY9RO7V
	 VfGWDkZIo9BgzOoxWm9AhZzU6VVtkoPOp0ytJLdtoCJnGRPI/RNU58Z2/1FroKc+C0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beleaKYi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7AA606A322;
	Fri,  4 Dec 2026 00:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beleaKYi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796344500;
	b=KSe8csufJGlm7PdTSyipsf4eRNiAIcYFW+AHTz9UFHsODBEwnU4yab0yNVxS+79KRhEN
	 H3os793i/DhUeWMjIFkOW3q0VTBVbvbYZqMiwSOqr0QNqpJs1jNzBK4RnTaz4g+ryYf/Y
	 e8u3S9Tpeu9AjVGcY5o7ZFMZEKKW5xTijUTaJ1FS/GCoLiqrxlv7P5RdCQgvZeVUQQ5q8
	 VOiwF+4nuzKKaZBOV0R5sOdp5ccVZgLSVPGBFP96xzA2Zf7HWdY3mqRG5j5PE/Hhq0G3G
	 7JAg4pPuap1K/kjlJAPNAYZvjT6wwc6DPTAFxJn5YbNQ5VDU3at/TybZGAe2TY+fd/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796344500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rAen5xwRdw0JpG55afWdVba+6kzh88Pkhw17CUwdVME=;
	b=BCMWF5p8JrTfYlN0W3kIyVMvbJaB0aRN2c/TZ2qwYcHB+UMv6ogz9ty+ps8llIQdyuX6
	 4jpaVZBXhPWACwnQQX4VOk1I2oa2W2CBE0pOtnDh7CQpXI1UlVN9mhnYtPVdXocWp3Rb7
	 P+TmkGb5HwEpHg+PIpOiwCH89f8yB/AufaYaVtWqUJNE6Xsg9ZfTORk/s34yRZyQTRszi
	 H41sWfo//aoPglqJumyB/YfZpFjnQBR4u7OaB4voqlGSFm6xvGpklWPIhJCLheHfyn7KG
	 LWM96zdpWCPDL+Enzv5vBsCyjtOraS4htNv7D41jdYxQxmBnyGXlhFszFN2G0f4z6bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C2561F00897;
	Fri,  4 Dec 2026 00:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344500;
	bh=rAen5xwRdw0JpG55afWdVba+6kzh88Pkhw17CUwdVME=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=beleaKYiLja8r6R82fpegepOqC05lA5T88CpPGo9JEQiOunKiPRU7GppRFJIQrPgE
	 nIXZpQgF/Uj4TJxlF3z0Nr9oJ11dYav6J1M3oWUFDacF5QbokQeO/8OXPNWPFOLZAG
	 gDgbAKCMPyiHvhjmLz2Lccaha21hjQ4Oxmt/S0ZMe/9v9v+pZtNq6rh0vqd4gcjwYe
	 B2hsw6Cmmv83CbPBvnO6y2QVfHDGehnBhyMlp0dRf/mOnzmGoXpABXYKsieGGNMhVq
	 T07eG3ZOR7b7iXHFvoAXUG8+YzIxe4N8JjiCTXug+paqpQqZ9cq21ZBPQBSpwR1vuc
	 46r+9mDILW7FA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBA48417E3;
	Fri,  4 Dec 2026 00:34:58 +0000 (UTC)
From: Peter LaDow via B4 Relay <devnull+pladow.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 16:34:47 -0800
Subject: [PATCH v4 1/3] dt-bindings: leds: ti,lp5860: Document I2C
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
Message-Id: <20261203-add-i2c-support-for-lp5860-v4-1-dd84962336b1@gmail.com>
References: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
In-Reply-To: <20261203-add-i2c-support-for-lp5860-v4-0-dd84962336b1@gmail.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Steffen Trumtrar <kernel@pengutronix.de>, Nam Tran <trannamatk@gmail.com>
Cc: Peter LaDow <pladow@gmail.com>, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344498; l=2354;
 i=pladow@gmail.com; s=20261120; h=from:subject:message-id;
 bh=fVLEUdVNFEC2aZv9Ut7BOIFpb15zDg3FI5ozaL788eQ=;
 b=sIcv/dgsnv74SBVvHb/ao+Celx+u4RlIZAMbhgvG5GON9SeUiLYK969XeaZ9EpaOgbOhygnDa
 PsoFDSJ7N4QBvG9O5mew1ll4SR6p0XfGiqGMI0EAzy0sqX8KkKZcvyM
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


