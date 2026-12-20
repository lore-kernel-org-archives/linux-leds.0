Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778472;
	b=SQmyGz64ZmaiVts2SVoUGbQ49Z2g9RBBojGfWTA6OQzEZFsgzAppw0lV8wStNbOVQqvD
	 GtZYOJFAn0mLO9nBsauHYTe9SnUEi2uwVR9hNiCf4mp/PBgxew/z1bt8kiA0RXmnWAm5R
	 30+li8D+daQilti0zfUm+uwpKK4xg48pqPhitJJgueOqGO1AUXNCWHbDfl8Fsq/15m0EY
	 9C/AW7j98VsSoqrdB19ShwyJut/qqqED66NvyyUILrdERZ1sm+rVC6rmPvzQWmW51hZCO
	 dypUh+zLsTxI098qE365zSKTu2CKoMs1R9KSxp0Dc3TrxNPou9A7Q0SHybepKG2KMug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778472;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aQuxQCrO2ZxhSLJ1XRd+xrCFhPovjL4RcFP9ubvey2Q=;
	b=T3sLdmuBBL1jYGtMQR81Vc2PmrnA7NLUzpV6R+gLf+96h+7nG7NtPyGSj1HL9oKrCpEo
	 el00yEmDk2YpAVGLJg/9VIZf7TJs51Oa2x8khR7iwlQtde+2cXvVNYfSIlmcplwBi9Q4G
	 ACovaMvP80L7uM2BkNnLKD8gudc0v2XRmWitE8gkoZu73Wbxt04ysBotEavkL0kad8+9o
	 HQ3uaCcKD9xTjmdMzgu7hHvTAeAHNme1b/Vs8+NRy+O0Lop99GPcevYzQoYqQSXhzcY83
	 rbZCmwof3ZgH7SVvZaByMxR2n5R2Gyh85J8VgUu8TAvzcrg/wxGDlmYvy3fY1Mqo+Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc50zjab;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A074A60A2631;
	Sun, 20 Dec 2026 14:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc50zjab
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778472;
	b=Me2lC4SvoTJUmhwgszju/R8P+XPjt5h3iyfyDxvhAkU9dsi+dCRjFN3w0uXV7R11SuWs
	 h6qX37Kd9w4hUe/6XLlmJDYgy5fE6vEVXmUCMTLQoxdp0n0023NHB1FDiNPKjEE1WSyFA
	 SKWmHmGUOv1w0Dgk73t34vMXbqxfWHQgH2J56jd5P0VpuvKoaNYQOfcHbCo29+Rf25F+x
	 rzutbJ/Gp/7HFhXEbSE61bdXBgkQrgEKaO6c2HLJLdwWzAp2EbqH4lTh092fGIGVKYwU4
	 Ql5BBgepBETZ+vZaX00NTh3oObPNT5pU/2Y8lR5h74HPFq0IRwesLOq++W5VaNELfjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778472;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aQuxQCrO2ZxhSLJ1XRd+xrCFhPovjL4RcFP9ubvey2Q=;
	b=LePrKEUr5A3ZJvJ8fj5VNzskIvbaoeswn0OV8QdW4jfzkrh0d4b63/X0rPKQ6Kf61wNq
	 c2oqk7cC6msD5QsTy5x8AmbHTTCM9gwgJTWdk+50UwlN8/JozvLKBhafWcqSxGWNCnWy+
	 C2q+CQ+wR5eFT7mJw2xrEhb12QD/MLDj2kaMK4s86OMRUu2VX1hACjJOdnNrHrkD0qZam
	 GImZ77LtUqz7t8KRPBJv9UFqMBtQ7EqtVFPz5MNWtKtbrxs5tF0ZLgUlJKNlZhXJR2bzS
	 xfCW0YqxaNnimWY1o8rdPvoL61obkw/QldlHrESNx9bz7otEeaMOf6WnMuyOgFanjSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE4CB1F000DA;
	Sun, 20 Dec 2026 14:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778472;
	bh=aQuxQCrO2ZxhSLJ1XRd+xrCFhPovjL4RcFP9ubvey2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gc50zjabDM2Omb9WarBH/N8dmii/6vaVOho5gg7mB4B+hjNYhzrem46ZXbDvTOxrv
	 Tl44Y6NX2PAbLQHdTZkLOaj8UKCaIJVZI/7Mok0yx5horB8QG/2NOYfaw4a7ZmDlW3
	 ntovnOBDugDmG6Xp6pTq+ONXGZzRlqkTm5jIEdP0GKoErqxOpha52wcgnfnPV4ohUz
	 kMEwRmOwigq0670F+0+z8hRcmjFDgyBO30yMKnRWvSnbjMbpigUlxvGNQ/pISEHqrL
	 3ikbEKUTCvWuRSJQCWGn+ZVESFqARV/tmBgbODAg+HcoM2CT8yYnk6X0TfpIdkQ6Gr
	 yH8xEvtlKoIFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5F90155D16;
	Sun, 20 Dec 2026 14:54:31 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:30 +0000
Subject: [PATCH v2 1/2] dt-bindings: mfd: Describe Samsung S2MPB02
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
Message-Id: <20261220-regulator-s2mpb02-v2-1-cc370e902cb4@gmail.com>
References: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
In-Reply-To: <20261220-regulator-s2mpb02-v2-0-cc370e902cb4@gmail.com>
To: lgirdwood@gmail.com, krzk+dt@kernel.org, lee@kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, broonie@kernel.org, 
 andre.draszik@linaro.org
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-samsung-soc@vger.kernel.org, linux-leds@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778469; l=3515;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=GxZDMNw7jx/R+JbxwiJTv4j+4ef4d/WBCJguNIEh2hs=;
 b=Cjql5fs05og8hhqfUFVRMODjszRoWqx8mtWju71rX5HpWCfmi3JpBW0T7i7pTaCXUm2G8ZVaK
 l5XjsQ6Wc0wAvg1mrNXAP/T/r941QMWv00c8fzw5ZaEA3XRPXxK0KdA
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


