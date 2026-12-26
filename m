Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285761;
	b=TILnZ1NEKh6t5pszj/ZCjxtv5uRSGa6cNPlMpXWEywrwwz9imlTleo5fVTgwwMmD0xBL
	 A8i+w421HEx8++O9YQAQRFIu0r7MQRoYq73/NyBDfNylu6ETaN52Ly81AKiFzcyMDiI17
	 YmL5cl6BvuQfvMy9Zy+ltbp8shPfEZ+/P7MmQJp/WkTAfbYov8lz/ZeVXF41rHzszSvTk
	 JBir7/VOm3mT5vBm/fX02qiJNwkMKmjXGT+kwmTEwAeY/+EyA8OubVFEFTEikAObMShW/
	 WQ690Z8/6feqgazVtxATO62gE5WOQUoDrGDOJs47uCGenSCWtjXiq+HtRs2ecBDN2Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aMDO2TL81RuE2ElMZO6jMF+Lb8/POZHMiy1XYdEB0Is=;
	b=PK5eIo9JWaiSOc/D7k9lc7IFtEUQwowUWPa8XvOYvzzCOiaLjnJzjEYtIy2Fckzn/f/7
	 mAvAGLa5jRwQkxCuvuiQyN5ikMDQ7O7VkrgCc/XsaOX0U0RW02sGLIGqyDWgaMKfdmdAk
	 EW88xh8LA2rgb+pDE6btsd8MPelwHpMPymCy/S3/x/rzvTxMlbrAHEFz2qj7rGb3GoFJ/
	 VGL3pD5Ah3D4pgArOAd6TGe9V5fdLr6e/YbVIM5R7Oz+mK9+tzxCFs8DO3Qx49kgK5h9y
	 7/9qFU3BpXYEVneSjQsZ+mPIvL/Bm+wfoYDFUXhZYSUXTD7T2Cy849nQF9Z5GMOUG4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr7cqfP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64678606A32C;
	Sat, 26 Dec 2026 11:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr7cqfP+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285761;
	b=GFdu7sfS4ximQ1BiScVrcAlCsNKwK7qjIdihta1UkwBEvBeLyUoQ9J3tRrMbU5Wkq3t1
	 ty5dOITaAHgnhj8P55r56z5G8Puj8jbHCom8MnfT8yTXc+29anZAUM9GMhspbPYmsTol5
	 a011IgyJLLaVNv+3Ik4vR1TrRh00xA6Ny4Q8TH50W41BEHbvsmpwkvQozFS/Z8LbVzeh4
	 NR8N7jwmOU9Z6lYpJK7iQSpgZri3UZCZtzKpbGsXc++zdC+pNHJ+Q2rrWfGPR14xAGx3O
	 1NGHvkbLRU3DN9z4c8LAqscipvRkP0cRmNd3H9CKlAhQPK9i4GjKaTCfbQDOg+7YUvw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aMDO2TL81RuE2ElMZO6jMF+Lb8/POZHMiy1XYdEB0Is=;
	b=Y3a2ms2okN5SkHv+yLgFy3wlg133w7sTT/3uLfo7VEpc54bVhMTDf5Q+x51lQezTmiPA
	 LTZx5M5Frnun5AGdjUB1MXrIr8tVvec6x3yqXwu9rzkUnVdRrEJYcWBJjBJTPvzJCd0YJ
	 kJliacwWQUvWNFBfK0teJrjhqzGdm7fZTPC17rNwjGQofPc3DPR+//A1UKRWS9bL+4slY
	 1YhokDtN4fGffk+MmakI5yZab7Y2jHL0NnF5yupcH9fayUqv4SICLkGrjir63NshmHnxv
	 3WDvTEPrbdgo7ZMZnNimxsvd+2m1L/hmxiPsk5+f3Ps91QSx5LxvJ6+wTrBM7x1Qhag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 569021F000DE;
	Sat, 26 Dec 2026 11:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285761;
	bh=aMDO2TL81RuE2ElMZO6jMF+Lb8/POZHMiy1XYdEB0Is=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gr7cqfP+3We3kDFywtcKa5YtRr0tAGPnXIEYmwv5q6euhRInbyWfGcdjGpVV1Gutz
	 MLdYF6FdpgXA9kTc5PM7suWHOFi6aGD0aCG97mbP2YhboZyzxYQ2ejN1R4KOTdzE3O
	 2g32zfmQ1NpumrDc/y/EBizA9Lut5zejknBe62UN0OLa7qILLgXMOAuJVQEt9KC2si
	 weKpVugnU56k09VOCVhtwAoimgr05BPFe7mDNdltlDFbv/ICWuTMtRWUVTifdbU9TI
	 5oPMxoyiU8dmiek/LJTsokpTtxXJspYTnfSqmqaxSKwiONMHHBdE3g+BPhEPu4brDV
	 nQwPHk9LOA4eA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7DF157C61;
	Sat, 26 Dec 2026 11:49:19 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:19 +0000
Subject: [PATCH v5 2/4] dt-bindings: mfd: Describe Samsung S2MPB02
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
Message-Id: <20261226-regulator-s2mpb02-v5-2-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
In-Reply-To: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
To: broonie@kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com, 
 conor+dt@kernel.org, robh@kernel.org, andre.draszik@linaro.org, 
 lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285757; l=4003;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2MBennjRDYBNsYSlQmDk46RIkRZEt1t5Q6rJE7knGoI=;
 b=5HSzlVAi/BeUmK38el/HAT7hXTsDpcDZw3OI72weC7bw3tKO9z+mRF4vXa8vJWH97qdGgdDGZ
 O9gJXFyhEKoBt1xxPpi/UvjJXbUA1twjvjKF7qYLJsO8qkABIXAOzJx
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
2.98.0


