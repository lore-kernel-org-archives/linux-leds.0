Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674197;
	b=3hOB61Y7Lg9CGZeE9hUNB6Oxsft7jNyG6uDhLJwI+Bn9mk8RvSvhtn9kwPw8YklBjGcm
	 HlyeWXXb1NYvW+U7vybv2bw2Z3OiJ82t54dLHp5z3kIpsYUpZ0I7vhZCUxpH+NQBZYYdT
	 BLwgqI5Ic4/rnTpFLMCWweHlKaco/fGglGDPrmJPqbMIbsy4KlL5B5nmhOvopwwLeiJ/6
	 uzXPahmAGpfbrUXOQ7cBMoFnqmr/1i83mdNr1If7fR1QBSFnWA/z/Zk7yUizfLVW2r3l9
	 CcoFPG+STMN1IjlCPN4Fu5TmHuZgJbe53BUGr1UTOZOupQpLzB/laMHZWEkMQyQBj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
	b=kN5XDd0QnLNvo3lSy+8gVunM+Uo4weAfsl2OrIznCiSV+vRSZOGCpdwDi9ASdewQ3F0z
	 EhZ7g9bP0TWe4Xlh1sFFIhhh9waACC3Ez9krzq6GjudljBJuLXNMhiVth8xRAnup3yw/W
	 xZDiXa3W86Gb/O7G+6dOBDg1wElOxVwWh6MrYscOcrXoIyED2QLy/3pDqsG1Pko8R61TZ
	 FL7N1cUzc3kW1anSdwlJW4FJ2MmbOURkhPTCg+UeUXbo7PiHuEez0qD3IQTWnSreC8XRp
	 WYnS54EbhXe0s8pQT7MJqN40jvc/T4WfOE5k0DD30X5KcBGdA+lNcmZpJiogwZB8xLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0jLucFl;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876AD606A338
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 09:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876AD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0jLucFl
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f47a86637fso15361635ad.1
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 01:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674196; x=1798278996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=H0jLucFlL0c/CECE9BvQLEw41Oj+Nj6dajKR7DTAAbscL4IpZHOI9+1vS9k33crqci
         ZK9S0N6flKtTOI11OxQEPQv6f4t7CZhK+BUwiPt84Bb/ZODdg8uDbPlh8aKz6dSLx1KZ
         nPF/uenjaT6jKj28AEBL1q6DX5mTlydcF33KKBR/ZNSl+63fqVhfNlcapMrioSDu3e52
         BWW/MaNoShmyMvMn1Q8E8lFBMW/lS3rls35cWEGH2AzjtyhROYWXKtvOE7NcvQEsWQGn
         V6fYJOXuc8gJTPI3twvVAq/Jtx1VHAXNgVa6loPJK/TBrq9UPOm9e5Cn/Bj+RXibqjiH
         73Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674196; x=1798278996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=B/uMQIdoKLnfXvbdXaGkXs7rILoJQ4ZBJtclYmF8iyBEXSW6UzYE86ES+O/fPuXDQW
         u/QRPUFSuZ8z0PBKDAlUQqWWHp2cUdLXaBEsXv6O48dAt8MbB6I8tPjpiBoyUHoNiSJW
         fxT7NvlaEwelwp3TIV1uc3mynqTZtBY/tqUonjVjomByPBoidRtIXuwS34TF55gEoBLf
         LZMQXXMlmLMRLSwy+F+zOxeoI234V2aDzRp6ZG9TFMewaaV66JCxS846meuRSeADXOxh
         FEWlK5JOkFsEmDocJfQgJGFYurS7UzZ01tnGCqhHH2G2YYAhW2yJjas1MBpg6BZlcx+x
         bxQQ==
X-Gm-Message-State: AB4q+uHvZW+DiHCSK4bezuQzjVoDIIUhh3Kf2raQlYx3IrcHDa+V0QJ1
	Pgv69JTkJn4I2BTJUgE/GkhB5betPoPP/Ata1Ul2uWsy/Li9cHJqX8Ca
X-Gm-Gg: AZFdTZe+aE9yu6QmfnTLscUNcBYuwd5jEeJl4JtZANd4Odu32Mut/ZpLPmPtrmaC5/Y
	P8dGjTE8vJ4yWHRaeaDnwfXqLTVINnMdMJbmx+QorGlGxI62V+7coLRtk2rPRPK2uGIVd9upoj5
	HCDtfVWLfNvZml+vCgcYyizK60x92yEoQzl077qDTtuuFOihccz0Xju/MZTFdY1Aydc09Mwowfa
	rdRZUBepjFTWXl6ZR8iwgL4q0WcSOqu2+7p3uqqMevYrc4o/Uzy+sujZW2pysKXUxCQ0pKnGNvA
	i2q4rBx9azbZDVGUpHTt4Qrl6g/ZF9DIn2sX/N7lLbbFNl06o4PXHKB6/M82PTy+h82VhwP66OE
	f4Cdg5ghG8FJYkUJw76L0VkhTAdXGB0brvw9OLpJwhnAQF98fOdWzmN3v4ee6CegCT5hL6/kGQj
	rD1YCrr4kwoeRgZApcQTebMy5sn9J1/SB1nXBL2IawHzgoLEbU5uukYvk6re9uR/6672m71uCGb
	AjRXLpT2TPB/lFdqc9oRj/M6s65kvKs1YqyRQqNyHjJN3+6Y0PeUtOKrsdSGFSmRhn+BzlyjYVd
	rk0I3irnDW8RQrpQJJ+yrE+04B33qQr5Vop5zosInM9ZOpr55NsP/vQHbVREveQR+MJ9WXcXx1H
	OTluMIqLU4RBZgJ/6lreXElFXXpi7PDMxGoGhlVhk2w6IRZcSMsNiuld3/DtvtmrVMqYvjZbhms
	k=
X-Received: by 2002:a17:903:2351:b0:2d6:f6ba:263d with SMTP id d9443c01a7336-2f58f946a0emr9799325ad.7.1797674195743;
        Sat, 19 Dec 2026 01:56:35 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:35 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lucca Fachinetti <luccafachinetti@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: [PATCH 1/2] dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
Date: Sat, 19 Dec 2026 17:56:21 +0800
Message-ID: <20261219095622.112833-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219095622.112833-1-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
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

Convert the IS31FL32xx/SN32xx LED controller binding from text to DT
schema format.

The LED child nodes now reference common.yaml, the product links are
updated to the individual chip datasheets, and per-chip constraints are
added for the maximum LED channel number. The example is updated to use
color and function instead of the deprecated label property.

Co-developed-by: Lucca Fachinetti <luccafachinetti@gmail.com>
Signed-off-by: Lucca Fachinetti <luccafachinetti@gmail.com>
Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 167 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 ------
 2 files changed, 167 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
new file mode 100644
index 000000000000..79b3f73c84e1
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -0,0 +1,167 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/issi,is31fl32xx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IS31FL32xx and Si-En SN32xx LED controller
+
+maintainers:
+  - Lucca Fachinetti <luccafachinetti@gmail.com>
+  - Pavel Machek <pavel@ucw.cz>
+  - Jun Yan <jerrysteve1101@gmail.com>
+
+description: |
+  The IS31FL32xx/SN32xx family of LED drivers are I2C devices with multiple
+  constant-current channels with independent PWM control. Most variants
+  provide 256-level (8-bit) PWM control, while the IS31FL3293 provides
+  4096-level (12-bit) PWM control.
+  Each LED is represented as a sub-node of the device.
+
+  For more product information please see the links below:
+    https://www.lumissil.com/assets/pdf/core/IS31FL3206_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3216_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
+
+properties:
+  compatible:
+    enum:
+      - issi,is31fl3206
+      - issi,is31fl3216
+      - issi,is31fl3218
+      - issi,is31fl3235
+      - issi,is31fl3236
+      - issi,is31fl3293
+      - si-en,sn3216
+      - si-en,sn3218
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
+  "^led@([1-9a-f]|1[0-9a-f]|2[0-4])$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        description:
+          LED channel number (1..N)
+        minimum: 1
+        maximum: 36
+
+    required:
+      - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3293
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 3
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3206
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 12
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3216
+              - si-en,sn3216
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 16
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3218
+              - si-en,sn3218
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 18
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - issi,is31fl3235
+    then:
+      patternProperties:
+        "^led@":
+          properties:
+            reg:
+              maximum: 28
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
+        led-controller@3c {
+            compatible = "issi,is31fl3236";
+            reg = <0x3c>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            led@1 {
+                reg = <1>;
+                color = <LED_COLOR_ID_RED>;
+                function = LED_FUNCTION_STATUS;
+            };
+
+            led@5 {
+                reg = <5>;
+                color = <LED_COLOR_ID_GREEN>;
+                function = LED_FUNCTION_POWER;
+                linux,default-trigger = "default-on";
+            };
+        };
+    };
+...
+
diff --git a/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt b/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
deleted file mode 100644
index 06f85a1c6aaf..000000000000
--- a/Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt
+++ /dev/null
@@ -1,54 +0,0 @@
-Binding for ISSI IS31FL32xx and Si-En SN32xx LED Drivers
-
-The IS31FL32xx/SN32xx family of LED drivers are I2C devices with multiple
-constant-current channels, each with independent 256-level PWM control.
-Each LED is represented as a sub-node of the device.
-
-Required properties:
-- compatible: one of
-	issi,is31fl3236
-	issi,is31fl3235
-	issi,is31fl3218
-	issi,is31fl3216
-	issi,is31fl3293
-	issi,is31fl3206
-	si-en,sn3218
-	si-en,sn3216
-- reg: I2C slave address
-- address-cells : must be 1
-- size-cells : must be 0
-
-LED sub-node properties:
-- reg : LED channel number (1..N)
-- label :  (optional)
-  see Documentation/devicetree/bindings/leds/common.txt
-- linux,default-trigger :  (optional)
-  see Documentation/devicetree/bindings/leds/common.txt
-
-
-Example:
-
-is31fl3236: led-controller@3c {
-	compatible = "issi,is31fl3236";
-	reg = <0x3c>;
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	led@1 {
-		reg = <1>;
-		label = "EB:blue:usr0";
-	};
-	led@2 {
-		reg = <2>;
-		label = "EB:blue:usr1";
-	};
-	...
-	led@36 {
-		reg = <36>;
-		label = "EB:blue:usr35";
-	};
-};
-
-For more product information please see the links below:
-http://www.issi.com/US/product-analog-fxled-driver.shtml
-http://www.si-en.com/product.asp?parentid=890
-- 
2.56.1

