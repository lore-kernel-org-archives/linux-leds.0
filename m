Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150906;
	b=z02MymmBVwgDcaZfcng0yU9mvTfnHcvtXM5Q9dshw+un2SSQow5gODjpkslhm6VHQzl5
	 2JgsnLTP9fj8vN6UpXUYpd/flfPSw4cWKifeH6kqv3EXukpLTUgrzoF1JPOSkLwAth7jk
	 i4O03RuPiIL6bmTdZuiKvU+zaoB73X3gD5xndimMKH6MOvY2PRc5gwLBiJ50JdbYvEbfb
	 XrM4e7zhI3rrfMtWrTT503WM7eHljeh4evzrHtYRs5BHG0muSFkdoaDsTpaCq03fbct9Q
	 WJyM5B4GlGsVpvGOHlgT/z/UBtZMYQ+anBISWwU2vguLDKCLBABWdH9H+XmMQlu6OFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150906;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mEWypKuf8vN6Cnfjz8CjI0kl6q7Eo0c6lGW8nt/H7VY=;
	b=touukVmHObiOFYSlzlT/+djiKheOGtre6ur38DE5WanWuDafUjUJ8fe9F+QwvfPi2f48
	 yXwRVMJO1BXdOXNwnw7xwtPZ/Zr0O2MwM66ZZ7Ii8+ljkwMxQ/+MytlrpTZwPzLvXbZao
	 pYYXKxucHsNPQUtJ7I8dNHzK3jUsGvdJmXT/MRPpMh0MoWcc25W3B5yykva+DD6hwsExd
	 toaV6Bai05xwkFZEhzKRvq+UGSPYOGDJrSoSXEkGmUrDOJLV0TgyfXZu9Pgo6kVG1dtkD
	 rHPwtogHNYalYjwhUdBTpGZY2CI3f78C7fUqOqhska1yr9y9ofH0MbKSxSl6rLWDUAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJNyL8ke;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B58660A6F6D;
	Sun, 13 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJNyL8ke
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150906;
	b=nhzeRw/xQmyUzDqvSQJ6SXdQdK0m63N+FRAkV0WoOsmo5fZa9Sc2J8u9+vTzVKdVlxGe
	 OFgXFQcLDEM+nYg36SYU16Lr5D2Hhd+xO0SxIVx52q4Oaih9TVS4/hNIg4+l+cnU0asZr
	 eNVorGEag8Ps4fDsYMHlVlOtz9FNfZibug3xf2sepjdK9l5VQiiMXIwad2vdhbJyGBJlD
	 sDcjC4WU8jXt07rgHd1DaC8wH80cHAxgiFT/EAQut4qF4XB0bSXiZjVYWX3OELAUUesLM
	 Y+BNwGdt6+SoG9uUN93a+8b8MlLxwBvUnC7TLTwGhcSaQXRzB/Y5ghNJLCg0wojCCxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mEWypKuf8vN6Cnfjz8CjI0kl6q7Eo0c6lGW8nt/H7VY=;
	b=E4vxRw6KMrSn/j9oMZKaIlQXNa3HBClmDZ2kqbOv9BMZX/r/cvPbsiVUKAyOCHpe14fz
	 b+IXwozIaBe2I9cQ2UApJ4iWivbcLb+c/NuFhecptLLP9b2PD0XjXERLd/7Byrbt1TzHe
	 VakrpY3SXJqmfZ0WAkTi4hNqa9lBhpZ2VpUy72+5iDpjGwvRM62JkYON07PVl4LhLJPE5
	 Icksdzh52LKaP8LCpO4I0pFKPigqhOADF69dfVhId/ECAgyCO7fz98dIO06N00hN9LLqA
	 vjXoQZD4r8KeokEUqGbL8bhWNfn7+J6xVBvzC+TUhswuj5ipHggqdv1RPY3I4TkyhtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 160691F01D5E;
	Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150906;
	bh=mEWypKuf8vN6Cnfjz8CjI0kl6q7Eo0c6lGW8nt/H7VY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NJNyL8kepcSvqi4B7mVhZiDJ3N4IYkzG9A9OjmHqYU1QTUdtXP8eFMime4z6UGp4c
	 Gahwx0wIzqcc1mSpLzJIUA6AJngBgLgXjVjOjNHRQVf1LZINeQ1YDT1WqX/BL9VutV
	 OrEsNlvY4fZ/e/O0AHvqIpFsZ2Gs7x4q1Tu6rNzpX5iDIGlVBasWyHpfMT8c/tmkej
	 wkUQc64cy8Rbf6rGNCZqyX81p6yb2bvDnJ0qMBzATkfLHibDXDItSxxxvbRacpgrrj
	 THnxc4Pg2oqeRBF+zKIT0RCF/xEvQXgw8NFuRCHcwEun0Z0tnihQ268fertKyo4Umx
	 Z0fkUUWUmnD6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9AAF4533DC;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:01 +0530
Subject: [PATCH 3/6] dt-bindings: media: i2c: Add SK Hynix HI1336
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
Message-Id: <20261213-aries-camera-v1-3-88d84cb310dc@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150899; l=2232;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=MqvPB9pyIyG+XPSKB6yCW6bRfbuOKMQtidgJ9baeAP4=;
 b=edMTLLsmuav072oQzQzoZe0s/kjDBX41r+rUT1Q5ZFDE1YUk4yARQ9/vikOjktM1PAnHzwHWY
 xYAVRdZPB/gDnc5dNjY8bEUdt2zY72yWsF3Xmu3qCUY63kiunUOIukp
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The HI1336 is a 13 megapixel Bayer camera sensor with a four lane MIPI
CSI-2 output.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/i2c/hynix,hi1336.yaml           | 73 ++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml b/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml
new file mode 100644
index 000000000000..6fd0e36a88b2
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/hynix,hi1336.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SK Hynix HI1336 MIPI CSI-2 image sensor
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The HI1336 is a raw Bayer image sensor with an I2C control bus and a
+  four-lane MIPI CSI-2 output.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: hynix,hi1336
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: 24 MHz reference clock.
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low reset.
+
+  vddio-supply:
+    description: Digital I/O supply at 1.8 V.
+
+  vdda-supply:
+    description: Analog supply at 2.8 V.
+
+  vddd-supply:
+    description: Digital core supply at 1.1 V.
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    unevaluatedProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+        properties:
+          data-lanes:
+            items:
+              - const: 1
+              - const: 2
+              - const: 3
+              - const: 4
+          link-frequencies: true
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - vddio-supply
+  - vdda-supply
+  - vddd-supply
+  - port
+
+unevaluatedProperties: false

-- 
2.56.1


