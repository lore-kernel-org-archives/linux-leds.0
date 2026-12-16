Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436792;
	b=mqE3TVwfA7k0tb6qzz2T2EtIMeGBtKPr++fyO3jBTqsr+eyq1rIXFNsKa2t/yrtwUUOt
	 HdbvNgd0MUDhap5LCR8Ia6IGVlj8cuMzP2QGmoKrGaK4fbcnUlJnoGmZ/VF1DMixPR3u2
	 PvpG+g2mqtJ/3HSYC6a6+qaBA7uch3Yc9I05nW4EQqBnSUgpeUb7qihyh0AtNoiJ3jKw3
	 A2oSa0+wytDYnHXfgCJW0uY8YC+KQsByjJFckaps9qcsB2jr0LlicCpce8ZQCIVlKkcZi
	 a+GD6k000BEIvPzsfzwKxaqL4ki+M44Cgt87AKJR6it2VwsQDFluFAKN9VQ6b5A2xww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
	b=ei7ZpDpjRzH68ro2zqPPGN1+T4YaiIGmmAuzueRDK/W10DTude2lMBoI9B0UCxhAwZc8
	 7JwCxxJiv5shJBl+9N0UCS0eFnp1Yu0+cugqeKPvmbg7CDQhNH5B5Jn8KwGEk/tUk3SgI
	 gEEkFoaLPLKnh7BEJ6oznTGzLs8bhjMwLftuEqSrJfkDkk/XHGpN4oRXA0iZSdAtGGclB
	 B9hGz/UZbZ1twQ08n41e4n2QVdTw/3XJ//3YGSv8tyMK7Dd2FRlDNvGCU1gyrqOLwsPFJ
	 5qgG1ee81lD6MUFTvrFp+9+WUtGs4YWQHYdzWFlibiWnIbxHxzEY5phg+98qmxNoZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk0d8gVx;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D48606A338
	for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D48606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uk0d8gVx
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1394132e87.3
        for <linux-leds@vger.kernel.org>; Wed, 16 Dec 2026 07:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436790; x=1798041590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=Uk0d8gVxxIHN3OMwIHU49nEZGjLSnqT6hl+IP2i0st6X0ElVd6wXvhsOMtPZXFWE8X
         1QIdLDo96JymucOeoxLnGGtv/ieQSrayVmbyAOyE672BNDt7XTqfyaN9+T3E8xvKs4Px
         fXv3LKEpm6+7Tz527mUtkCMls0Tj+ek+I9NE/cjEmwzj7KAa+X5KhCOPem/BhkMItM8P
         jBumooGlivgCxdl1ewyD7Jc22D2Jnq9iuze5aXJ12onc0JBrMGw3rrNSSxdkOKYEp7dk
         csLGdo82EjiGfWeqWUEMRMLzbvgMaWM1kghfh8HsFWwgmeQBEfjJaRpvCHIIqYZwy1Gf
         SgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436790; x=1798041590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=g99cMklsnZgJF0K2B4y0xwbENUOhX5xtiaD2gsYrnW/suNPS1utM/d8FEu/YfO+POj
         5n80oTM8Cs16Okde9IHnNgEUSs/D7APD7dcLhSaaAVTNDNhMmlMpxnMD0JfQHreWY0ym
         fUAyOh0fQ8cPpiksA777mcOAa+haw18SSiF1e2ehQwlPy1VkNjoGuc1wlvnN9AmoRZnv
         YVTldrBK6rf7J5eKnzPqyI2NnRvCB15yiF3yr+RzMYjomyc1yCBaBm57UI+VfyzYdjlB
         WO+KypWrJhRSfjM6V5RAzX2RfWkvzVal8YFf/e1eVhAr2YQXoZUdW6RErpv/5jET5AWS
         3pbA==
X-Gm-Message-State: AB4q+uFSN/AxP40vv1jvVT+gWCyLhYFQiDkHqi+gjPNGdIdqa+k8yRPV
	at8mKkKgbUuQpwboDXqWj0bw/A/x7bVjs5kCmJ9z9jRPIs1u9c9hR0vQ5l/UJg==
X-Gm-Gg: AZFdTZcW9lMc85CX56iuuESqXcot7pHLVf/5R0+1QWJIBgj+LOHkBFIih0JyYgaPTVg
	edHvS9JgadYvERnpOtck72MhtPhNGwlHKnkolJbxqMj5C5BMLU66pV6pHhjWJUlJzQMBiUdYCTS
	Yq9GiM5slwv7h5LUSRjQvh1sAeRvpfPiU+HVhZOzgqaUjqiHdua3CYxUid8GeDQP3He4pJmj4Oq
	M3Ca7AlzbgxeSmqwNTVAgJVONJNgLg1SzygxT+OOTGNvTik5tGNDtvhafai8erSEmfv5jYSBQ3O
	TwCL7Z0BhaeV1LmlH4fTUjs+Z3JMavweuMKUMrHeHIVKUhz3chaxvsJFcUh2jB5Hlb286f0Ht0u
	O2Fil4ytKvWHzZ003RCMzHd/ae34PLIzOpXJk/KaqBVuIHjCyPtFbdvLopzK4g3pKk3XFdZXBaA
	HxElzrQL72jx6qjhI+jJ2vqB5haoT1glV5q1lqIGmCvHMvTctB/EHRqOFDZlf98nPK6prfbunis
	wZbRsnBJj5KU4+df7hqeLfc/iD7JDG+XtzEiwVzzK9jezJPYN6hUWL7bfaWaheQ5l7Ogy94z1MY
	ym1Mq/Y5l6tpi8iTS5Xiid1xPJb+AsvP765POVUtrRq2U08RKhejy2HssRTDXuZfct7e/ncI/Nu
	xcs3Ba8lWqf0cknoQh8GLibArSuopRUc=
X-Received: by 2002:a05:6512:3b8e:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c54bfe9503mr974992e87.40.1797436789868;
        Wed, 16 Dec 2026 07:59:49 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:48 -0800 (PST)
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
Subject: [PATCH v9 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Wed, 16 Dec 2026 17:59:28 +0200
Message-ID: <20261216155931.420378-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 LED Backlight Driver and Multiple LDO Lighting
Management Unit.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org> # for backlight
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
new file mode 100644
index 0000000000000..26e36803860ef
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/skyworks,aat2870.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AAT2870 LED Backlight Driver and Multiple LDO Lighting Management Unit
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+properties:
+  compatible:
+    const: skyworks,aat2870
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to EN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator providing power to the "IN" pin.
+
+  backlight:
+    $ref: /schemas/leds/backlight/common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-backlight
+
+      led-max-microamp:
+        minimum: 450
+        maximum: 27900
+        default: 27900
+
+      skyworks,channels:
+        description: layout of active channels, where each bit represents
+          one of 8 channels.
+        $ref: /schemas/types.yaml#/definitions/uint8
+        default: 0xff
+
+    required:
+      - compatible
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-regulator
+
+      in-ldo-supply:
+        description: Phandle to parent supply of regulators populated under
+          regulators node. They all share same parent.
+
+    patternProperties:
+      "^ldo-(a|b|c|d)$":
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@60 {
+            compatible = "skyworks,aat2870";
+            reg = <0x60>;
+
+            enable-gpios = <&gpio 139 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vdd_3v3_vbat>;
+
+            backlight {
+                compatible = "skyworks,aat2870-backlight";
+
+                led-max-microamp = <27900>;
+                skyworks,channels = /bits/ 8 <0xff>;
+            };
+
+            regulators {
+                compatible = "skyworks,aat2870-regulator";
+
+                in-ldo-supply = <&vdd_3v3_vbat>;
+
+                ldo-a {
+                    regulator-min-microvolt = <1200000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo-b {
+                    regulator-min-microvolt = <3300000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-always-on;
+                };
+
+                ldo-c {
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-boot-on;
+                };
+
+                ldo-d {
+                    regulator-min-microvolt = <2700000>;
+                    regulator-max-microvolt = <2800000>;
+                };
+            };
+        };
+    };
-- 
2.53.0

