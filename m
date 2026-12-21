Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813304;
	b=Gay+mERbZe0nX1UY1VnDr0hMREZhryvnn2FbwnKJ+vlzbqOQE9RdSjF4x1oAkEhtwYbp
	 m7q/ENDuUOZT5JaweeNrLmR69v3cqTIod5b7Syv93uH3q7Wtypu7sl0DllDZY9I3FvPSt
	 9xet0WNwfhqMb9hf9xYfVpNS/sOPUVs4C9gZFPkJe/jMA8y/NsQwADJ7kMHQbbZiRDDJ5
	 7HCccyJqNuBp6RS6zuL2mhxZoxtL4xynW8s+vyyRvOJPGLhuv0rAfJcOyB4W5XKR/+DZx
	 EnEsNUoDNVyDGG0StjWfTaWGfuO/z4UwFl7On8BVDEkbSF0xbC6eo5/y/wfaMuYo15w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813304;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aQuxQCrO2ZxhSLJ1XRd+xrCFhPovjL4RcFP9ubvey2Q=;
	b=2RlTG7hwTePPtyNK96+tYBp1XaurtrZlZx3C+J8iPec2IrpLAJ8CvC0Azb59Z5tsDdLY
	 cGfblqj3BW078UIgopIlIl+grBLmtk97H1IZTG0wHLi5Lu5EUvsl0jY00HSmnHebqjVIL
	 qArsZRsWJn9drLufZn1p6kqVjuazlPnBUTfFPKkpEmpMMMZgN8PN6eTDZtqXL5Hn1BY/B
	 QiIcpW7k/WVV97jNGk/T+TsNLQQ8mZt1G/ttEEAZGCUORRraaR1yAMpr/EdUE7EzlDsXQ
	 j/poQmrIkvavwGe5i2mUoKY9cSdJzLJ8IVWYb9HkeOALHJ3+mPfUSkAKUdfZYTNXJIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b8qj3nS/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DEC606A6A8;
	Mon, 21 Dec 2026 00:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8qj3nS/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813304;
	b=RCgxURqk25DQmQ1dcUlzJhHwc2yQ8Rj9hiMJDOzkLIy+2r+aZqme4qgWiCBxTrAUeuax
	 JtoJV8WKRi/nP2snS+idpvOXxgua5XUe+gIpQQ0t7UZXLnQQK99zaQaWOS0y9VSDYuqlo
	 C+RSsL/4YQvaIkDSrorqlGUhm3htwifpVHE64oTTJTCbCvdQNf8F5NfSI2YlH+CkvQMbd
	 f9eiQ5i9BFWfA/7kOjNspXuPNx9b3IlJbVa7S25WO8nUC87Tr5SNF9nOI/lhRCZXZe/Y8
	 ojHaZaVIFfRJ4aBf0h+tIVXj1aiFhkDEmghwNNVds1uv35ByMjQoU/zrSC+l2JdR/Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813304;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aQuxQCrO2ZxhSLJ1XRd+xrCFhPovjL4RcFP9ubvey2Q=;
	b=SpqZStSg/vKp2dFgkI0yJHjRNtu2EGCO6vocHOs58x951ccUEEm/RJuDUcMtjLOl/odV
	 L3jbJNotYWfjmPE6gCVQjFQraooLdErvZ+FOkAXhtNWTu0oyW2dfeqvZA88eJcfIMGZHJ
	 ve9InGXhY6U5BEZeDZASy0oEeipXoiNSi5VNm1A8/cYOjzvT0A7t3eW3xwcvq05mLcVa/
	 NskMzWbX49N8imnDHl+LL9qG21vM4hkdW15ZEpoVUGzTURT6dizv4mwLSvezmbkroF2n1
	 cR7JxoU47aRAWPhpeDTusUPnDH0f07fL5QEzW0p3oedsanLgbmZ0CCqvSnvfhj+3x4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41EA91F00AE8;
	Mon, 21 Dec 2026 00:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813304;
	bh=aQuxQCrO2ZxhSLJ1XRd+xrCFhPovjL4RcFP9ubvey2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b8qj3nS/SWuzc4GlIpEpBV26HhXKnoeA35lpKa8LmgZ7s9nK5fJPBCr5p7bqgJszI
	 ltWvLA/tegLvqCzAogqmagdYTt16wM+OAOw3vukXnL5drJ/Adx3ZhIxR0c1CD5+V2f
	 4Yn9JeeinF6X3iSr8Rj0uATTv+UfPET0BOmOQ/68SHF2klhSeYaGbpreeC5RHm4mhj
	 rWRoe3qY3tpF62jLOuoVye/PVbc5YKp0MdMYX9TdjPDDx16onhFJQ+NhgDUteDh+Jq
	 pZ1xl6/YY6oLUmNjqSVGOndhOMCNz5YkzS016Pui6TrWUV4FRxARWVqQdnFc1iuwQg
	 RllxxUhtggYwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C215A55E65;
	Mon, 21 Dec 2026 00:35:02 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:03 +0000
Subject: [PATCH v3 2/4] dt-bindings: mfd: Describe Samsung S2MPB02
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
Message-Id: <20261221-regulator-s2mpb02-v3-2-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
In-Reply-To: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
To: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
 lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813301; l=3515;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=GxZDMNw7jx/R+JbxwiJTv4j+4ef4d/WBCJguNIEh2hs=;
 b=zuwP1VyJU5mCdIKd2kTB3sWGbllh1/bLOOPzY5dCatk54eVMzaOsfFmmxqT9OEGRTka46opT0
 Zy1LpW1cMxXC3a4wO160kfUq0pFHwJUbJrDX/jgOPidS6rLBXWbhO3n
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
flash LED outputs. Boards can describe the functions they use.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/mfd/samsung,s2mpb02.yaml   | 113 +++++++++++++++++++++
 1 file changed, 113 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml
new file mode 100644
index 0000000..34472e0
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpb02.yaml
@@ -0,0 +1,113 @@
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
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        pmic@59 {
+            compatible = "samsung,s2mpb02";
+            reg = <0x59>;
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


