Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224880;
	b=F3SGMzd4PKt8i6lJp1e90GyEhyHAtmUYDx85+re1lIBev346/hZjyrpJwXNb/3Hn3epo
	 ngJ6E+j21vN77/YJP3MqvOMZK1tLHo4ESPyFljF+c6nN+wQpK7whs64Fxh9IYo/m/AEd+
	 q7BrfqJVcIGa7AMbYZdp8DiHSMVAgHWjOQHqITH5Ha7ljL+K1y3hbZcbdZuNiXvXdCPtN
	 b+xNcyYSJtNS4L72SgGtTzxvnGCitZtjCUAcLQIv8/d+SmnBFA9vbHnRHxd78YtjM0eBO
	 Oh5rntaLjwZC1uGLv6oNNSfcL/CFwyXC1ASXt4XOo/cJaFQR5Oixz/uekdf8mXUqelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=YnTYeQgH5qq00mBT0sQUcxwb+7mR2gJce55sWNeWA5E=;
	b=MzGf5QAqHj5f9lRAL2uTb5QM29mui4cNXz4u8GPkT80dEVhAsPZY/aoa6TSPBuMYRK19
	 D3D1yJ2t2PnqJhuJI9fbseZPXms2gMpxaNNYyjKJ6FpEZJAtACadb7NpY8yz0Lk2b5tto
	 oOdvuyopzOi5K7aYJXRn3tQLrtN6tzAAqKQOvoi8uK9pIp8w6lDO6IGvzoLT4GecXq5lZ
	 Xk6eITWM6bObZSE0mEQoSFtHAPUBcagzd9DPMFFgnTU4IGdeZDqU6DJcwnq0LKthYwKgF
	 UptX1FNDvM55/3QtJSpJpaNzoFfbYkYoFKtU3yRdENCxnMVCkRyyCSMiLff+YhXuCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=RwKyuRYr;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9BC606A335
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9BC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=RwKyuRYr
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id D29EB240103
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:21:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796224877;
	bh=YnTYeQgH5qq00mBT0sQUcxwb+7mR2gJce55sWNeWA5E=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:Autocrypt:OpenPGP:From;
	b=RwKyuRYrRALA/7+ykFdir3b7PiWxbC4BLpwkmj4vObJuv+ovsE8LQaew1zrZXCr/v
	 WF3r7utQyoMJbgmHXlfD0PTX9jgZKXTGlQ8+rS66XZs8NySM5TRxlRFVkqbJm3ZYKh
	 gL2nOxixzWNdQpScg/ktK8fF44WzWfAEeFtIwjn764bvGShL0aehfU+n/Is6EIfbRy
	 Ch5BM/bcwsojYOXlbZnlyjuanJ+jl+jDcqwChUcgv7VZx/ZPHGKyqXBqqkEwrPml0u
	 VvxKh7zpdwm8x4mTe2TVPgZBACI52C+A+wWKZnmYmzpgKHFmeDLawkcnPNpR9RX2aG
	 EEr9PGXv7YO9w==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jfhL24dJhz9rxF;
	Wed,  2 Dec 2026 16:21:14 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Date: Wed, 02 Dec 2026 15:21:16 +0000
Subject: [PATCH 1/2] dt-bindings: leds: Add synology disk led controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-synology_disk_leds-v1-1-53249fd3a2ad@posteo.de>
References: <20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de>
In-Reply-To: <20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4609;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=mIB3bdWwmYz5FmcdaWbT21BcHtM7uBkCrPv+w+QRcP8=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrEDdn/UTwX/UlXLT/XDQMlwICeKP8jHwT1OrmM
 VRnxCjoWMeJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxA3ZxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9LFdQ/5ASAFyZTWJ/89M+Ns457hyifnNokyFHj
 Lx6wWC641giuCPyfQIF9l0F+PqqLBuRmbkOV6McHprfYp6iGU8gzN3cH7ENyEosU72YtV9QAWUf
 Ul/OTJNKVNao0fxTzuH7xgq6YC7rWnU8CgT3QbmeYQwuetP52eu3EyLKF9wlVMhesoF+o0YMOtT
 qRZWMiq1mO+ZZmK9wPtyYA0BswAeUOLCn/Af+i2A4/ayt7FuUxMc5fgBIRfStdceK1vxGIk5IVY
 RKE3M7Pi2w8J1n+oe2Cg0/8cgkhsE3gnvxJR2V1Ac9BhFg2GzR5QZc5astvX1NDng1P0+sctSSH
 bTNVi2BzyMx/z07bZwO+Vlt1CKfAMzt0Z9hRxsKRPz7HP81Maw1t/omgDaNG/zpIKxMvvUN9Nvy
 ndtAavB8LAhSR/drXT6yoeZaSyBCMSwipswg4FyCLmhXGdSkEBeCr0yWkHJJXd25PS3g3GfT92U
 qFby63a6U5NuBO4gmhfc31fYZ8dtLotRfXPYUW7i83/Z0M9k42rcjjV4QQB4va9UgdQvQu1+eG3
 q8JgKFhNhNxqP0fn8d04Yul+EDy8mDFUjJ1Ab7qM/fg3VJ8Y0ip+jxNGurj5NoJVT+K1YnH4FMK
 gDlAzeRxbpfIbStQBrCA9dXlsYIeoWwDZQDmL0BADOppHSIS1rxo=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

Add devicetree bindings for the synology disk led controller. It uses
the Atmega1608 microcontroller with I2C interface.

The led controller supports up to 24 leds. It is common that multiple leds
in Synology devices share the same slot and thus are grouped as multicolor
led.

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
 .../bindings/leds/synology,disk-leds.yaml          | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/synology,disk-leds.yaml b/Documentation/devicetree/bindings/leds/synology,disk-leds.yaml
new file mode 100644
index 000000000000..e9a8df77c8b4
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/synology,disk-leds.yaml
@@ -0,0 +1,151 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/synology,disk-leds.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Synology disk led controller
+
+maintainers:
+  - Markus Probst <markus.probst@posteo.de>
+
+description: |
+  Led controller used for disk leds in Synology devices. It uses the
+  Atmega1608 microcontroller with I2C interface.
+
+properties:
+  compatible:
+    const: synology,disk-leds
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  "^disk-[0-9]+$":
+    type: object
+    $ref: leds-class-multicolor.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      "#address-cells":
+        const: 1
+
+      "#size-cells":
+        const: 0
+
+    patternProperties:
+      "^led@[0-9]+$":
+        type: object
+        additionalProperties: false
+
+        properties:
+          reg:
+            description: Index of the LED.
+            minimum: 0
+            maximum: 23
+
+          color:
+            description: Color of the LED.
+            $ref: /schemas/types.yaml#/definitions/uint32
+            minimum: 0
+            maximum: 14
+
+        required:
+          - reg
+          - color
+
+    required:
+      - "#address-cells"
+      - "#size-cells"
+
+required:
+  - compatible
+  - reg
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
+        led-controller@60 {
+            compatible = "synology,disk-leds";
+            reg = <0x60>;
+
+            disk-1 {
+                function = LED_FUNCTION_DISK;
+                function-enumerator = <1>;
+                color = <LED_COLOR_ID_MULTI>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@0 {
+                    reg = <0>;
+                    color = <LED_COLOR_ID_GREEN>;
+                };
+
+                led@1 {
+                    reg = <1>;
+                    color = <LED_COLOR_ID_AMBER>;
+                };
+            };
+
+            disk-2 {
+                function = LED_FUNCTION_DISK;
+                function-enumerator = <2>;
+                color = <LED_COLOR_ID_MULTI>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@2 {
+                    reg = <2>;
+                    color = <LED_COLOR_ID_GREEN>;
+                };
+
+                led@3 {
+                    reg = <3>;
+                    color = <LED_COLOR_ID_AMBER>;
+                };
+            };
+
+            disk-3 {
+                function = LED_FUNCTION_DISK;
+                function-enumerator = <3>;
+                color = <LED_COLOR_ID_MULTI>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@4 {
+                    reg = <4>;
+                    color = <LED_COLOR_ID_GREEN>;
+                };
+
+                led@5 {
+                    reg = <5>;
+                    color = <LED_COLOR_ID_AMBER>;
+                };
+            };
+
+            disk-4 {
+                function = LED_FUNCTION_DISK;
+                function-enumerator = <4>;
+                color = <LED_COLOR_ID_MULTI>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                led@6 {
+                    reg = <6>;
+                    color = <LED_COLOR_ID_GREEN>;
+                };
+
+                led@7 {
+                    reg = <7>;
+                    color = <LED_COLOR_ID_AMBER>;
+                };
+            };
+        };
+    };

-- 
2.56.1

