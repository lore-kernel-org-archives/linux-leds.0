Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571186;
	b=1sGwaVFQ4DrTBrAEYnUZo616iraF6KRTx+Kd2dLulNWBeYfUP2msJWtyfwfSebds1sqP
	 XMXFlmerBiCh3vkstatofBFhl23+ebeA7sYFiNOwsjuwCZrzujHfw0FnW9YMZ9veHJ5NT
	 Prmgrck5ZZ0jLw3/PhdaRG7767tWflbaI9IfmrwZ1kkyDj1BPGNHD+QPzJIGry5mxwGYL
	 XIMUy8fBEzX1lXLkCPOXA+/cVeN1LIJ+vbVGmByl9+CYYewWIxWfKEuTaecG1hd0K+kOC
	 uhSkt3PeREfYmJoHPkgnQlJz8C7ANcU4IcRpiAeHay7tLQWdF058b5U+n4lbevXaTrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
	b=lp7rHAXXPNQgyqNIyNnW4UVCsd5i3FmcY/HmwFQx/t3vszBOJv6pw3rDGxASnFPMGDSD
	 SVayDIsptObiqtSALJIWQJFi3r11c/rcdKPp/Oz20QeQCaiUuB07nWCRiLkYywU26jBN8
	 5XcAgTl/MDwdVssz26wTBnJAEHHKik4z53XJD/JfnTjGXbZchUeFU0U+FMbWhRi1prPzh
	 EDsKC55uQcz2LbEbEpHa6w/C9y7YmLQoNWkh4o1axVv6AQ16fRPFwmveR3eYD4RgRQE3j
	 wnT++tZOzC13K9tWfIIMRz8cW836XqjdFUjPc+ERZ6t8yMakfpGQ2zo5z8FLmSBk2ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osURJu0W;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CF3606A683
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 19:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CF3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osURJu0W
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso3958073f8f.2
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 11:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571184; x=1799175984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
        b=osURJu0WuoJwfTbgEHKzD2hq4Y5xyhKT4SeR6uo/6lfipoEEJn0dFFJNt80zSaWUJ/
         ozx6fY8a8JBLI0GW7ejLgLULR/Do4U7OBwxRkxOqzyGjKuIw378Smt10AqoXGhjSIYyW
         l9oGz4f0R7DGY9GOjQItcZY0eMcQOeKJfmXp7ez4xX0s+robE2Bpexoks/eGeMTmrN0E
         vXH46rQj/9GTJAj9V84yBRaxq253kj3ffKBQhZooTVCx5abj9FFk5bVNKzaOZV5VXZ99
         QUGWph7I5YkHglJFo47oBsMfnl7DeLg8FOjxPGR7qr0W6RfGajBOpSSme1xqbIlPEyzZ
         m/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571184; x=1799175984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QE6J5bgduTtX/3MOGSwx7ot5V1d8fJrecUgCI03yDVg=;
        b=flQiFNWRTc3Q24k/hV22Hi5uNGUPVAYIwQoHz46utXbUnuyKxAUlmCiSH7plYHp7TX
         kCB0frvAhTD5X6Q1ESUF5MA3T253WvnUYOP16ZwvpMvFjPouUyhVX3zjnmJqRYOcqz4L
         calHvZdi64aoGwgzjHiTu5+LmMU54LSRrCjnxRUvqkoYxFNaxwtXWzMJGhjRwOmaC6VF
         epgqK9PKj+1dXXQSSiEGIiqwOvyWUglp9y0ysFbsYS8D3qZJc4h85I1YchJtVeyusCo5
         QDyWznNNI3xb/Yjd+voUfimclo6Rxy3OKnocP4f7WoxNNwBbQxFB2kUyPmzxp4w+dyiE
         K6vA==
X-Forwarded-Encrypted: i=1; AL+hErHyaDvlbrsROjxriaLytwZOAmCLVfQP+2MX5wQS8XYN8k72TpHBCUoYXQ5hM5RHF+XgLfF2htvY7eLY@vger.kernel.org
X-Gm-Message-State: AB4q+uGhfuWJGezQHX/NvUU86Ah5mQ0A2espIJoCoVmTWb5lXOLtywMi
	j4HsD67NQU5k1HZ9lTdRRkwJObzS0P0GFWf89utzpGjdXhmuy9kU3SIH
X-Gm-Gg: AZFdTZfvoiYhvMXo/6y0lWIXLkF5fLuljMvzmATGygo9FNyNr+su+rBHhwxVXqAzUqh
	OPo2dH6PjTK4kt3wu9+RMAY8XTh9bVa1dvv9YsdkOfSQhu44O2edm3rMiWC6jCEQd98lCacRYdn
	64VaEHsuNq4ZKJInLebGAnLuZzjCD9EoBC3XBiMh5xCqQJSFWo7j69/NzKHxtjhICjXw/RzFo7B
	mpoZLhIumyLNnizDXxV0XPv5ktMLnaCSdqgGFjsbfg+A2vjm7wxdweeKUKTsbldDnTfyL35Tndu
	y2UhWALUBaaXQPJvVNq3D6C6z3sbbvYSwR50klh+QwH1hvJcj5n0C7bpYRiG1iCiqaxVyOThZ7R
	rm2o1iQGyWeG73fbW7pT/xjCVzrDnQibEPpDCQqSoNpDOaPO3Ym1Zb+jNlo8EFTyH7sB4qbr7c4
	7fsCziSa3m9uhPAssKAdH6jxZgYXd9Pp+ZyqWvLJzugPpdavIXavGHHaPjlPI2qGbNg4gDlvb/h
	J5erjChoPa8aaU9t4IXfeGeThu7aN8DRePa4Olk2WwpU/0JtasnCZYlPZX1eAX2zYdnBcrbB8DB
	dPSC3Kj4TcqHbAxdHo5A+/Wja0AiKa8CKUBvYqSe7zGO7itSbppBSzmYtD0woTIMkBBscEFDPT4
	b9hWj+osyveHpJpN+EVTc5yPoQIudK6A=
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr304025285e9.3.1798571184275;
        Tue, 29 Dec 2026 11:06:24 -0800 (PST)
Received: from rillian-arch ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm811904285e9.5.2026.12.29.11.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:23 -0800 (PST)
From: Rillian Grant <rillian.grant@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	koreev.r@gmail.com,
	rva333@protonmail.com,
	sakari.ailus@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rillian Grant <rillian.grant@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: leds: Document TI LM3643 dual LED flash driver
Date: Tue, 29 Dec 2026 19:05:48 +0000
Message-ID: <20261229190601.231571-2-rillian.grant@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229190601.231571-1-rillian.grant@gmail.com>
References: <20261229190601.231571-1-rillian.grant@gmail.com>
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

Document Texas Instruments LM3643 dual LED flash driver devicetree
bindings.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Rillian Grant <rillian.grant@gmail.com>
---
 .../devicetree/bindings/leds/ti,lm3643.yaml   | 143 ++++++++++++++++++
 1 file changed, 143 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/ti,lm3643.yaml

diff --git a/Documentation/devicetree/bindings/leds/ti,lm3643.yaml b/Documentation/devicetree/bindings/leds/ti,lm3643.yaml
new file mode 100644
index 000000000000..63c5f09f3bd5
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/ti,lm3643.yaml
@@ -0,0 +1,143 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/ti,lm3643.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments LM3643 1500mA dual LED Flash Driver
+
+maintainers:
+  - Rillian Grant <rillian.grant@gmail.com>
+
+description: |
+  The LM3643 is a dual LED flash driver utilizing a synchronous boost converter
+  to provide power to two current sources.
+
+  The dual high-side current sources can be tied together to provide flash
+  currents up to 1.5A through a single LED.
+
+  Datasheet: https://www.ti.com/lit/ds/symlink/lm3643.pdf
+
+properties:
+  compatible:
+    enum:
+      - ti,lm3643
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
+  enable-gpios:
+    description: GPIO connected to the HWEN pin.
+    maxItems: 1
+
+  flash-gpios:
+    description: GPIO connected to the STROBE pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Supply connected to the IN line.
+
+patternProperties:
+  "^led@[0-1]$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description: Index of the LED.
+        maximum: 1
+
+      led-sources:
+        minItems: 1
+        maxItems: 2
+        items:
+          maximum: 1
+
+      flash-max-microamp:
+        description: |
+          Maximum flash current through this LED. Each high-side current source
+          can provide up to 1.5A. The maximum current the boost can deliver is
+          1.5A across both sources.
+
+          Valid values for an LED connected to one source:
+            10900 - 1500000, step by 11725 (rounded down)
+          Valid values for an LED connected to both sources:
+            21800 - 1500000, step by 23450 (rounded down)
+        minimum: 10900
+        maximum: 1500000
+
+      led-max-microamp:
+        description: |
+          Maximum torch current through this LED. In torch mode each high-side
+          current source can provide up to 179mA.
+
+          Valid values for an LED connected to one source:
+            977 - 179000, step by 1400 (rounded down)
+          Valid values for an LED connected to both sources:
+            1954 - 358000, step by 2800 (rounded down)
+        minimum: 977
+        maximum: 358000
+
+      flash-max-timeout-us:
+        description:
+          The chip supports timeouts from 10ms to 100ms in increments of 10ms
+          and from 100ms to 400ms in increments of 50ms. The provided value
+          will be rounded down to a supported value.
+        minimum: 10000
+        maximum: 400000
+
+    required:
+      - reg
+      - led-sources
+      - flash-max-microamp
+      - led-max-microamp
+      - flash-max-timeout-us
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
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@63 {
+            compatible = "ti,lm3643";
+            reg = <0x63>;
+
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            enable-gpios = <&gpio 42 GPIO_ACTIVE_HIGH>;
+            flash-gpios = <&gpio 43 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vreg_flash>;
+
+            led@0 {
+                reg = <0>;
+                led-sources = <0>, <1>;
+
+                function = LED_FUNCTION_FLASH;
+                color = <LED_COLOR_ID_IR>;
+
+                flash-max-microamp = <750000>;
+                led-max-microamp = <180000>;
+                flash-max-timeout-us = <150000>;
+            };
+        };
+    };
-- 
2.98.0

