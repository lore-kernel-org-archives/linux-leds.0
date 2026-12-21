Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859655;
	b=QQnuy0faGkcrKxTVCLRZzq4jDgiWQiOOsEaFOy4xtFBUr7aBy9Ipwf6Vm/SnQ5XcIPm3
	 FD0K1Ju/alEBgehWXxRsdvo1xGiHFBeLPK6ehGkzcCIqaf6Wygj794WPbT2WPY42T6Dqv
	 l0OKxy4F48ViKuwUQB+aYuxlqd0vJaJfyo0KIA9kl76cf9Mmko2w1xknFfR4/z4Ap7eF7
	 GUHVcSU+PTeTz4/4nm+2Ck+CGZnqoQknzuuEvi/rHMdrv2W7eIOB4XLcltlKL0KhQbrzD
	 zwHd0skmy6SdDzGjhGR/00SFaPjQKmI01QbKSmVG6SZURdB4lNthC16r1G2J2FQNvtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859655;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9fILKz/AO84lWyaH7Xq/dyzY0IyuownKT8TXj48FiTQ=;
	b=zbs7r0pp92yMn3IDJUGpu25/h98/C7znXgJFEdK58hgmKYs5+8C0IIFodNUf70k/CW1f
	 +r+F/fa+2LlyT88Cn3Ny3t577q08EQnuF3Z13L8q1pfGhX1Ka69vDIPvB6cyZOhEPDyir
	 k43DYTFAfCwVul2x7W6EcVFK4I6kGt9dG2dk/KgLg7Iewf21WADUamkAr3h4dj5z64Rnb
	 fW/q7HWaoAQqE7HUh5PXGCyq4PzFAi2PeKVukzwu9eh/jysBERWZ7ZtGQBzNg1tb+4C8z
	 U0p6hmupwocHLiTsqKxL2f83PTvAPbOPu5F8hrIALNMdk2qPY0qzxlk8tMydMv/KVVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVw+OKMb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F66606A6A0;
	Mon, 21 Dec 2026 13:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVw+OKMb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859655;
	b=C+8EpjjFxaq85147Q042k+OTPY93hxkQlWPAEQBTGuolRmKl1rAgQl18chnK7yxLJ0rH
	 gQSZiyAhfgb3nC0plF+vuuqmdhpctygS+QWT4NlGhtrJ7zmcUE4cdt3P72MMVIeJQpXcf
	 WJGauRz86DlbMkj7lhmyBMakOtH2GTVczgkOG+1wRg7SYhwOzVjIADEFWpINor7ntSKE3
	 lJfyq/z8SCArZEEGMjvZzwvO8/YReZdAp7kAg8ivSW2Optf/VI+Nhrq1uEyW5Weeu+6H8
	 3qt0AK2l3lqPh9yGMtrnq/u1CXFgNIPao8m+IW8yMQHxFkweQbuyhRFZg58g4Y1HCcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9fILKz/AO84lWyaH7Xq/dyzY0IyuownKT8TXj48FiTQ=;
	b=dgRt9v1sDqrLkl4LW4U2MW1oSauthE0UDDBlEnveI99Db8wTYE/vf1tDxS55wHr1oi+C
	 4Hi3cGbnuHcvI4PBD5KrBPmpzPLWqFGAXm5al2I+BpayEdUIVBtI5tb4VRHwWCfWCWti8
	 iH02231hr/Khp+mjyRRDiEXC5tHpUgduuYIzCih/xf8gCohYWly97p19xGotQlid4J0Qp
	 7QBymTGC9AWcoAmRxgFd3XoiwZ/+PwjXKjJMj+B0uZVS/8RJVfQuJy92XknYfzoYT/AIE
	 wP8E+bx1C159NNg2mU/jAxbc41oBbE2V7j5E2dzHd4sUSGNQVJVMTuoH+nkezLbQAJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7256A1F00AC4;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859655;
	bh=9fILKz/AO84lWyaH7Xq/dyzY0IyuownKT8TXj48FiTQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NVw+OKMbVE2d5Be4eIH4d6ZZ1bm8F5KdbXmdN9RXaf41YW3Us4N1VREUh5p2mLYLR
	 Upq9AqgJoAwHFivtoG8YlcLazHB7BKGB8lnQsHshMxqc4vsu//2eWm1J/tq3wRLhsQ
	 kUGxSfXGX4D9+RfOiUUAaCQo4EN/Pm/T/CnxWsOG/qVpvJJfBHdV2N3G+yKo0ZtS6S
	 svVy9nyid0T7jYBzm2sVTZoCDxhT6a3tqxueFvu0wa9f+OmmkNJ2pvuNQbvEK8+VuI
	 PpOXlUNqPzUE3OKMnCh9ocSELrd+vPqdh7GjUUNvB7dzqJ4HOV6g64r7V9DKgO8qao
	 FEos6dIVBVZAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 025625628E;
	Mon, 21 Dec 2026 13:27:34 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:33 +0000
Subject: [PATCH v4 2/4] dt-bindings: mfd: Describe Samsung S2MPB02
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
Message-Id: <20261221-regulator-s2mpb02-v4-2-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
To: lee@kernel.org, broonie@kernel.org, krzk+dt@kernel.org, robh@kernel.org, 
 andre.draszik@linaro.org, conor+dt@kernel.org, lgirdwood@gmail.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 dsankouski@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859651; l=3930;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Cn39kdsGNpZSRVOvfWREokguL/BNCVdACKuJ0MBQEVQ=;
 b=NdVKh0NqEac+34GKZMHxYfToyfCgout9PxJQDzqk1BntUw2N6msX9nSjNrb54dmJUvzmk4DS9
 RBWw5uV0abCDmx0TXZD8TJ0qk38taLm4pVwSm6Xav5FHS00KcV3mT0s
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Describe the PMIC at its shared I2C address, including its interrupt,
two buck regulators, the BB1 buck-boost regulator, eighteen LDOs and
flash LED outputs.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 128 +++++++++++++++++++++
 1 file changed, 128 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml
new file mode 100644
index 0000000..aabfcb0
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml
@@ -0,0 +1,128 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/samsung,s2mpb02.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S2MPB02 Power Management IC
+
+maintainers:
+  - Jiang Tianyou <jiangtianyou189@gmail.com>
+
+description:
+  The S2MPB02 is an I2C-controlled companion PMIC with two buck
+  converters, a buck-boost converter (BB1), eighteen LDOs and a flash
+  LED controller. All functions share one I2C address.
+
+properties:
+  compatible:
+    const: samsung,s2mpb02
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  leds:
+    type: object
+    additionalProperties: false
+
+    properties:
+      "#address-cells":
+        const: 1
+      "#size-cells":
+        const: 0
+
+    patternProperties:
+      "^led@[01]$":
+        type: object
+        $ref: /schemas/leds/common.yaml#
+        unevaluatedProperties: false
+        properties:
+          reg:
+            description: Flash LED output index, starting at zero.
+            enum: [0, 1]
+        required:
+          - reg
+
+    required:
+      - "#address-cells"
+      - "#size-cells"
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      bb1:
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+        description: Buck-boost regulator.
+
+    patternProperties:
+      "^buck[12]$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+        description:
+          Properties for a single buck regulator.
+
+      "^ldo([1-9]|1[0-8])$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+        description:
+          Properties for a single LDO regulator.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/leds/common.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@59 {
+            compatible = "samsung,s2mpb02";
+            reg = <0x59>;
+            interrupts = <5 IRQ_TYPE_LEVEL_LOW>;
+
+            leds {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@0 {
+                    reg = <0>;
+                    function = LED_FUNCTION_FLASH;
+                    color = <LED_COLOR_ID_WHITE>;
+                };
+            };
+
+            regulators {
+                bb1 {
+                    regulator-name = "s2mpb02-bb1";
+                };
+
+                buck2 {
+                    regulator-name = "s2mpb02-buck2";
+                    regulator-min-microvolt = <1000000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo1 {
+                    regulator-name = "s2mpb02-ldo1";
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <1800000>;
+                };
+            };
+        };
+    };

-- 
2.56.1


