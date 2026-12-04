Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364389;
	b=Kkoq2Ikm9C+GrTQXNM+eRtQcTiuvkf82Vi4VB6yMVnNmN8J06ebxazbovfYvsySWye/N
	 u1DBjiQSH4YqemS0QpoM0sQ6KLBD/f5NT/sWBaMiTuhDoLTK4SrgXRbFvgE7ueLhoNiyg
	 ad9a49Q0TIfHGqh3PBDa+wpRA5BvxTYy7c3aUevN7z3dNrsg6L8xmYrNH8eHUBMIg5q0W
	 eFlH/OQHsvTTYBL16kfPtGflUexHwkxJGAyfacLCXM2iZtNXRe0hYfHCf1/7/3Mn+NnL3
	 1WeJIihiTTWutwsJDiL1QxWohsark+tVYrmlrgitJDwdPVSTbtJSB7HoU/4meU2+OUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
	b=cxbvo1Sxi8E2wk/I5ybNYsRenJ20PKwi/pL6+5dFmmaKbyzMUjBt6+jH9t+/m3F1h1J4
	 Ux75SWb3VFKfRRFK6Lvx1acQU8SV67UUMf+tz/5R+QhK7y7PwQLCY5x0ke9ZD8XUcRaa+
	 o3Wfh1r8GBTpxXkExpd2jlg6MeQom1v0lvlTAPkEuUpZ4Mj5QcGT9MtgUxTqCbWYVh9p3
	 gOJrH6jvnoztkV91mllwIkDBCpato5Jfj0rARHqLYLx0hXexB0m9nV2yAgj9sYToS0eTb
	 9R5xE0lFe2yvPPQBd/xx7ySVrETjf15h02RC9J5nRuBPEneHSOFHq3tuDHM1Lbn1b4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+CSUroV;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CD5606A339
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CD5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+CSUroV
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so641084e87.1
        for <linux-leds@vger.kernel.org>; Thu, 03 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364387; x=1796969187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=K+CSUroV5l9v2puknTQt4w8pbFtMPmR9kj5WbIxT5iiwGQCmrGOnIUaZV5MsJWh0AX
         EZGcdte8I2W5euDLvRFWk3VhB3RrrPqk1UVDjNFoVqsVfWfuIUOiGqV9VJ++bE9rMJ7Z
         K8869jpPrOhI3n3NEI1RfxhGXdYOTZVaWJAG9KCHC9jybxvew6/m5l1CR2HV/v9V31P9
         wRRRqWI9zRnMtSjtGBvzzsGiAKohs5w0gk1qA9mO4G4L09hPHV4bGr6WqjHy749rDYxt
         tnnOel+Yj0zT4fNBgMb2en/iUtP8MBJSHKLAcrIzSPlFaBZ5JMSu1GbiGIhxp9dD/HWE
         /OvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364387; x=1796969187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=2i+aiakATXDq5787JTu4uatrywZhrMcaIrXz1oMtOQmKmfScD1VXsMznA31/ODwLJ3
         jxxkNKrJwf93FZ0LsRCbZY1vWq5B9mK0INoR1Ad3QHrdVTjQu752S5qRZYD3bNzywtvN
         nIlj901QF0VX6gSqFPrd2fi7S/mHrj1lsaxsYhacjLucDpm1Rm36NqqXI36mzmwawWgJ
         fUvStqcoqp5Ipad4bh/I8BTuDc8ygzSeyPqt7zvxP46ly6g6Oj+heY5sHwmOQntEYjJs
         k3cRWj4HjFdtHq4/vOZdqD4RjHVzN+QzAYdf/UOqkZOlkJTOuZ3dObVu22wts1AC1hm2
         KMYw==
X-Gm-Message-State: APuU4Z8saWT4EeJ95QdfUGjaSdCoSfWuDDPSsEgNpKv9/bKaZC1vQGmQ
	QMYEatrtLq/zuJ4lwmgg3G6OnmEyK/ImcNlVQ28JAdQO4dLY4L9xGIQ+
X-Gm-Gg: AZFdTZfc8azwGwFanAd7odbVM9nYyBQZ93FEOrBDvtXQT5zpAdSczhJz0mjxZmkVUI5
	vmd4GNhHV0oYpFaAgAnUFqWx0qvJvqI/lmNWMXLTSfQcsIBlCidP9MasZfAVkGNKTz2lushpo+m
	bKVik1Xc/H+GM1ypkOYtnezO9CJTAaqlYoII/xuhXrVsa2G6vtwjEgn+FQUzKg0JkEwYdtjuNUQ
	RhX9Bx5r3oqAs/YPyaC61JX+5f74MwM5G1vS31jAlqvWjzva/N0LN35lPKybTBYKpmtb7IDeA3h
	HXb2mONim52Z0XweqRYi2+NDFdqrs1cHqy9mEVK0SjGJTjTyGWXbr9gaiUCytws9xJTONZVwyVO
	XYoa/LDpnlAdJ9cWBr6kW0KTiRqFfC32LzVSg3pert+5d/UmaqtNGUtbV6pS/A+8xEHlRE+3W92
	gBE/dT4bnNsVGa95fuLXx/4UZdjrCVtTpS4oNNVH/Uev8XCNa/MF1irj/OuIMVxtsf4Ge+cSk4b
	C9vSWQRjjyvrOvB/qmKrpZVWzmG7R8QEt+MuzfsHw6UNwSrstakar7+XdnqSFvvjnGM1QiM8Dcm
	oSsDEDTXIciI2GsECoQgHUZ0puvjQ0D+9crITVfTwpDgAwWz5oT695nsP5OABuEldTV/crb1M0E
	3tt6bZE+mqQ==
X-Received: by 2002:a05:6512:b0b:b0:5c0:d7c:7a1 with SMTP id 2adb3069b0e04-5c386168e53mr234768e87.25.1796364387464;
        Thu, 03 Dec 2026 22:06:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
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
Subject: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Fri,  4 Dec 2026 08:06:02 +0200
Message-ID: <20261204060605.20688-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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
index 0000000000000..3f3f3058af52d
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
+                skyworks,channels = /bits/ 8 <0xff>;
+                led-max-microamp = <27900>;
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

