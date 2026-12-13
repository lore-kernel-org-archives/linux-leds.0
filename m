Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150908;
	b=VGLs8fJfvPhI7PNgb2/HLGBu8jhNxnhV1hqVwsPcKPwen9IuJ4HWl+w0OnumvWy7bU4U
	 z/OenD347CZCT81up6W/P9zFHBzG/BNeECgP81Jng4RtsjzLqZ3oJuO6bq1pNJFPjxT/H
	 t9NX1mOOXa47aABHu+iUmvOli0QsFj+f+jHDB4wttx+cv479gQZYbxfTshoZILPzLkzVJ
	 wE/g8e0xsuZbj8OwmaJyUZIPEHtf/P7/a0qA7Pg9Yh/m7G1NhNmqFD0m+XQ5AoQGwTQZH
	 kwp19V6giA1JgJ8BqyqBT9aEXZciqvFjTyv6h2hhiydiC+tRznTrKcCTiaGvzPPj/lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150908;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IiSv7HK1j07+VBQI42yMelY9QW5HDAyP3zc/VsrTNZ8=;
	b=uG998M2XtSazx/Mzo6XwAc04089PPf4i9+Pohg/a1akzoBWX4ZVBOoWNDKReElP8Ll73
	 +ftbRV+A17Teosjo/H2S2p+c+tXhpyv1nW/KWP4gOYjSJCas0CuHz1C2mnOW8q9ObD684
	 jBNUoOToZHp9hfak5yIcxIMWYR5Eq67bzKUuRb5nTrWaJqkuB60e9yCEVEiHKJUJLSU9W
	 53Dfh8DNeT1ywJwo05kUSUw0YLI37YV8sqexT2W95Trc9azbHDq4A+RjTnc2ty7wtdaeG
	 /8Bq/WVrKG63k1qcj0Cxe4E4v0fS2uXLLZNXwQRjCR7ep+T8MqJJBh18Hj4TtgtHxsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XWk/Hufj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5B0606FB24;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWk/Hufj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150908;
	b=qKYDhCjJl/uubi+9n2u/ZSSddBfbqLr5nXzC01ebch7eUSJWA/tPlgQb7a5x7AUvlyXg
	 PaDjPXEy7vpSuzYQJPmZ27gpyUDO3PUg8ykUCxVoMzA7p2gYZvMq1W5/LNanzVJ3VZV80
	 Dh2qrLtiX6fQsdUqk6qLhf/+fbbOogd5c4YuEeRgWnsnI2qbuWsHl+Wx+hmlHnLnVTriv
	 VTck0AWcxLU5P+YbUU7ODggKs27KF19retfp91FmTq1yVgWUn7jiydhseTTLdF2jeDm0K
	 iuJU5SIzo5qj7UeKPEPXHc00TneVwnWhtkVNberwAhN8zVGVs42mXkE2i6nijvAMcUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150908;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IiSv7HK1j07+VBQI42yMelY9QW5HDAyP3zc/VsrTNZ8=;
	b=F28feQ1ThDE6DgTnBZy+41Lms/rTZZWwgEEq1Srxs0ii/OJQQiSOxIT6infIkq/P6bT2
	 NkaohiA6wz2YWTSuUeqX5oWNgOCBXlszocyqKVzmXrODk2U/N0sH+Y+rCo/bczguMsraD
	 LZypNSl1DD5P+bZg+WFgtiBMZ1bXZdH4jyPNBOI5K1eSr5VBk9AWVrYtJHUOxLb+FZBK7
	 HWIiK1rar6nkkmVpPbJMH2NRWGWikCQxGxRNCZo+sRY9d5+XkzuyRqDx4bYZHP1D+Kr9Z
	 5ImQQwyP+9us3fZYwO7WWGZoYfDGGdXn5/QUwSweWjrLU3hAtB+tlSaOMyWqoGdcjqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 860A81F01566;
	Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150908;
	bh=IiSv7HK1j07+VBQI42yMelY9QW5HDAyP3zc/VsrTNZ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XWk/Hufj/iFxtGdZKmLGG0Znlv5UD1txbrnwPXzIuo+p0dc3u0gBiXhRiNQzeXDEE
	 SvPUlO3b+0H0wNb4coGAKSyOYV45su7+uBO5Qh1fnJgqIlklQMAE1nTeA6EV4G3FC1
	 iuW8BFjY5vtMDBCaa0TU6hcjvlr5QUG3VCNvsFEL3u2e14MG7nslhsSG5M2x/2+dPS
	 mhu7HHR7rGrjOalzz0qsVvmnUjMPEJ9/8HLjtxXGGePV5w/0cKgb6zSrd/52PcGd+B
	 zu4fCHTlY9ygewzYT3dGWEfTzY8q5fx9vbP7Z+7ckAqWChf7Q0Kiuh2peEifcEgMQe
	 xviljWXZV2nFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 06D3D533E3;
	Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:03 +0530
Subject: [PATCH 5/6] dt-bindings: media: Add the MediaTek MT6983 SENINF and
 CAMSV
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
Message-Id: <20261213-aries-camera-v1-5-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150899; l=4502;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=UVXGDxnE4IAtGSOcNQNj2eK9IKiHequCqBNZPTuEQdk=;
 b=AvCnQfI8EmGX1KxkUmshTMsUuPEYr3x+rLrU0K0BVmcTnAFgJ3/ro+2sJnL7iabCx+B9e4UL2
 Cl7zMeUzHrfAL1d9nU8zblxjAyKkQxFo5QBZHfRStvYHpevvvvwdEdZ
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The camera subsystem of the MT6983 (Dimensity 9000) has a sensor
interface (SENINF) with the CSI-2 receivers, and CAMSV DMA engines that
write what a receiver gets to memory without processing it.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/mediatek,mt6983-camsv.yaml      | 68 +++++++++++++++++
 .../bindings/media/mediatek,mt6983-seninf.yaml     | 85 ++++++++++++++++++++++
 2 files changed, 153 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-camsv.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-camsv.yaml
new file mode 100644
index 000000000000..4b196c9ebfd8
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-camsv.yaml
@@ -0,0 +1,68 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt6983-camsv.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 CAMSV camera DMA engine
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+properties:
+  compatible:
+    const: mediatek,mt6983-camsv
+
+  reg:
+    items:
+      - description: CAMSV configuration registers
+      - description: CAMSV active register bank
+
+  reg-names:
+    items:
+      - const: camsv
+      - const: inner
+
+  interrupts:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  clocks:
+    minItems: 11
+    maxItems: 11
+
+  clock-names:
+    items:
+      - const: cam2mm0
+      - const: cam2mm1
+      - const: cam2sys
+      - const: cam
+      - const: tg
+      - const: larb
+      - const: engine
+      - const: top
+      - const: cq-a
+      - const: cq-c
+      - const: adl
+
+  power-domains:
+    maxItems: 1
+
+  port:
+    $ref: /schemas/graph.yaml#/properties/port
+    description: Parallel pixel input from the sensor interface
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - iommus
+  - clocks
+  - clock-names
+  - power-domains
+  - port
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-seninf.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-seninf.yaml
new file mode 100644
index 000000000000..5749028d0f4a
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-seninf.yaml
@@ -0,0 +1,85 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt6983-seninf.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 camera sensor interface
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+properties:
+  compatible:
+    const: mediatek,mt6983-seninf
+
+  reg:
+    items:
+      - description: SENINF digital registers
+      - description: CSI receiver analog registers
+
+  reg-names:
+    items:
+      - const: seninf
+      - const: rx
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 8
+    maxItems: 8
+
+  clock-names:
+    items:
+      - const: seninf
+      - const: csi0
+      - const: csi1
+      - const: csi2
+      - const: csi3
+      - const: csi4
+      - const: csi5
+      - const: camtm
+
+  power-domains:
+    maxItems: 1
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    patternProperties:
+      '^port@[0-5]$':
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        description: CSI-2 receiver input with the port number matching the physical port
+        unevaluatedProperties: false
+        properties:
+          endpoint:
+            $ref: /schemas/media/video-interfaces.yaml#
+            unevaluatedProperties: false
+            properties:
+              data-lanes:
+                items:
+                  - const: 1
+                  - const: 2
+                  - const: 3
+                  - const: 4
+            required:
+              - data-lanes
+    properties:
+      port@6:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Parallel pixel output to the camera capture engine
+    required:
+      - port@6
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - ports
+
+additionalProperties: false

-- 
2.56.1


