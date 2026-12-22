Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945941;
	b=cKuWTmXS7d3Gp8knoPZQo0kiHHoTMhvdBjvbcN47CFHqmV2COduZFmKUZ/pP4ThYQqgf
	 ubRkxr6Ioe1mPvSa4pMuzVQBykWaeo6jrMjxzOSUM9NUCAUytqxpno76wJjZyrWgypq55
	 7JdRb/vMpezd0K3SDNBeCNAuBT2Xjoese12I1yplPjdM18xd4aJ7SrWuZ8lPCZP4vKhX2
	 9aC6cMu0cJ3dYu4uoUFZ4+MBmlSBfKDRDX1Ua5dcH/CxJ+3zlueBynwMo7HSLKVv3NLZJ
	 Z8/Zcq2owgwxdVezUFK/wpVnFupGeqhx2cppHnhVaLGj3pLxixakRsJ4sIX8BjGdWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
	b=riLUl07jDM70UBDPmRrue6uotcj64PEOPH9ceKJ51yM5s6ircnYb4Yl3kT4TZK38iMeD
	 eN4K5IfmzdctYLf/L6zstvSdn8G6PDcqotuq0DIPrjyvbyUfM1FHzkc1gD9eLJ42/1Bzh
	 rAMRWsOISmuFGmI4ZHuA2qZbQ5nTFhP+Qe0L65oLtbihkhEgY6KtWtSpWvzeXWlqdLEYt
	 dUiL6mbDX78if7LL35hQg6KcQ3okjiDBN3gAjgG4cMEP73qdceRDdmwDBmounmXjo1UTr
	 zXGGaz/N8GiTZ1PytS2dQ2gx9ZPRndSR8Og22jXIXMtefw6zR45MNt6HFsJp2s7DoWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9yemus;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE88606A33F
	for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 13:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE88606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9yemus
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so443978a91.0
        for <linux-leds@vger.kernel.org>; Tue, 22 Dec 2026 05:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945940; x=1798550740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=P+9yemuswJXBfAXp4jQq61hUfIWyM5QtvoT6dd9LVz8+Eu1DEkX3dHwQ5wy8aQnrlV
         mL+hKc9kg568BJ8XwkYp2KZlnWOf2/35Xk4c6LlVOHW+TfNt7JlL+siDMDeUxOSYpQxT
         ijduvpPzrIWhtM3FcfsFPLSzW8D2R+U9DgNCbTHMxvxqRU04V2jQgeScGGP9mTvcVRih
         7qsicW8XgMemg9QnZ8b+a/Uf62KRpB9cR1KOETA4uF2i+7pXd41LSDDgffjHj5RulObT
         wcEoggb+7nqc0mivnCwRoVvJP0p15hdv/Kk1i1yfRbTNuj0a4MvvymDIV787yZP1X1WK
         1A/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945940; x=1798550740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=13Rm8xDMH4Hxi5Om2ZDHE4mriY0Yobph3OT8cn3McGM=;
        b=Jyxt4ENQUOqP7RL+v7Zip+iK0cfer3Qe8EN9nu2zIPyKFgMw+n+L0EfkKRC1nRutCw
         55Rwli8iqqinFn+f6G0eycZp1CEt7kx1cwzjO9595eGwuvfIcUjM5MQf5apCLHAuuGsD
         U2H1mgWvgL/FJ/4bpcjGXuuvmVL0O5tGvpgJPnHlsGXeX9yRfssq6UvY6rOu0lh9KLTF
         cXPF9fkPFvh2BRja4ZpwjxJUcPEQgO29+rnQgVHU/t031VdUfs9Pm98nh06pjUqkrjS4
         3dCdxwx1/4sDG8SHv6k/F3h6VmDWKnQOD7HmRBdYD+N8Jqgrsf1xnlMUB6sbRCsqokFP
         wluA==
X-Gm-Message-State: AB4q+uHovd77eaFXM4ANOn/8zzaCPSDbmSUaZD+8i+ytOZS1rXpiBg1c
	kNmh/GcQEYuJEUFffe2DB+hwCLlUEg4lbCn+8HjvgBgj9oQLLpmRHeuh
X-Gm-Gg: AZFdTZdBhFYu9pdmYepfXQWuNJX+5ZnRTlgsrbvh/oGNoiVwnzi3li+YatssOHtLOSp
	iulCp+r/5iBm6th+pYnj6zR6yjgx015Eo7M4CRstWYktkEjCusqPZTgnXmxMEvFZfKg0+jc93yj
	cnLJTG07rWQLC92nO8JEGh9pdln4nLebuyk890gOGf6HtP5uq4jCaPhoWP/DnarcR+Qwxxbb8b4
	WiwDaGW2iS0UHAZ54A2WlTVb3pOirv4+4rQigC4wjz5PkEVkGeaCaugkKoh8lYJhiwMYavHLkoo
	jcYZVKHTXymx+axdX0hpJCNOknLcaLNh4WLUIQ3SZl4v3aWdvjBCHUleTbyGxjz1yeZWcBxM86C
	o6fRGkJoMeFSbny5Wv80sUpYKmJHvJW5UifxB3E4Z3QoBENUBmY7JeNbK/+NN/gg7SApPMA27AW
	oXCtHw2nX535hcUgHM7i41N/IlXGLetQP69Ygk3DPVuT5ZxgyXn6QctpOgEk7YFE0vAs44CBgDF
	VE9WYRAGrAkSBxvEgu5l85/A02LHVpIhwtnXBsv3yVyurZRIegOTRwT2YXlWiicpy2TbXk6QBBr
	Yf5CPNDfFB6XOTpDgXNuwaLRCM2EOSa1vJgPOqZN1/Ig5BKcRIrqj8wGuNu+pV3XyCfd5TwkBSs
	8XpcsmUM4l35oB8fGPq0eO+1t0i8tzMC8XFZQQkXUX1qBMs5/WYF67FHRv60gwDzWFuEwHeI8Ui
	L9
X-Received: by 2002:a17:90b:1c09:b0:3b9:be5e:2bf with SMTP id 98e67ed59e1d1-3bbbb0e8995mr1835853a91.10.1797945939144;
        Tue, 22 Dec 2026 05:25:39 -0800 (PST)
Received: from arch.localdomain (ec2-18-166-215-70.ap-east-1.compute.amazonaws.com. [18.166.215.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9091501a91.3.2026.12.22.05.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:25:38 -0800 (PST)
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
Subject: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT schema
Date: Tue, 22 Dec 2026 21:25:05 +0800
Message-ID: <20261222132506.337248-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222132506.337248-1-jerrysteve1101@gmail.com>
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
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

