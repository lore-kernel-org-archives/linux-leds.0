Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386924;
	b=rX0bpo0zCe96CVxWr8mTaloZtWhyzpahOng/MGHVZESQ0kFE62y5dw/Ua7QyYJH/eMvO
	 dpF4VEfTRPfbtymkYkyH/L1hHZ9Ro778UBcrXndJvczhWW58pUR7+GOvxqeawXR3fRBYo
	 K6UdsM7umlc5PnS4yvjFdnfijRqoXZpnntnOzZAJ+G+RWIM/dX8CAn5LhqZtmOlTNluqy
	 c8kNKgUBvD9chpDAhVpBQYYd3FO05LBnStYKPzNIGYwQ3j7pbE2tJjE6MnlXQ512Lg3s7
	 0AJ54wpjG//OQVx5u7ozvBGLdflrfFI+nHDwlfbYsQx/jIse3LVJAUbxvilJCEKjrtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=9gFtoiTyiRI7Ahfj5i1vk573yP3HgDuOsNmksTO51jg=;
	b=agVf9HOn61oIcIsxOnipUD1Lz3hLYaCGRyjRcHiZZIB0GorMczmxqGcvESj9zb+xFo/T
	 6fEPycY5yEoZwUfwah/8g1TIj69s48HZl039Ft8SSDRAdVSh/HRx764cDZmhel/ODL1lK
	 ePgjP5gwhGOP1cQVKwRSmv/14iJHKEVplpSs6PeVF+ZlS74tnLPCGgWEd70fiVh0ZpvI3
	 uua2J9Jlz9/dVyBMLCArWVrWUCTv327BRf9yJKVJbeSqPcfjgAJAAF275VyOziyBdFwH4
	 I9gUva+H+o/MDUjQ3W7umC3VOjBgoWDxW9M8E8tl0IgrK6pbY2yHJL9rOwIpH94x0sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=frlwHidj;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C95606A68E
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C95606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=frlwHidj
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 93E8A240109
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:21:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796386915;
	bh=9gFtoiTyiRI7Ahfj5i1vk573yP3HgDuOsNmksTO51jg=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:Autocrypt:OpenPGP:From;
	b=frlwHidjKcbfXB11FJOD41MmofS1TarSr+t8sm825W+w0CQykYyttwX/Ze3yS2Dli
	 gLLMx2BTUJcculdha2j8HToxboVTXp5mdc2mqow8rsBv/Zu1BuwkGO1ELiCdmZTAF7
	 UiQ1wYQwtdrbunq+kFS4Ckflps7wq8+s855OdhPqXAfqtDTTqJSPCmdBy7mxVij9OW
	 PN4RkYE0Yh9ussRc1LcpxrbHmAsGE1LsBMUkT7731Drt6N0JdalDKUP9qMiyq1zXAy
	 lKNTH8LDEwB5j2yUSOGX/XPjSmu66vjHImu052Br8oFQ5tWCB5GAcntDBq2+s6me6m
	 izkMfk4vzt2zw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgrG82TTqz9rxD;
	Fri,  4 Dec 2026 13:21:52 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Date: Fri, 04 Dec 2026 12:21:54 +0000
Subject: [PATCH v2 1/4] dt-bindings: leds: Add synology disk led controller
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
Message-Id: <20261204-synology_disk_leds-v2-1-12815785ff8b@posteo.de>
References: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
In-Reply-To: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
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
 driver-core@lists.linux.dev, Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=4612;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=VZN2qVI6ut3LvVIvuKC/Jxy00DtGjIDifcAuBvV9ZCA=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrErBcMtyfzz68CFyA6EuBpeSrTLJBt0J8m3f8I
 tGQTf+fHg+JAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxKwXBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9JElhAArrRMdJ/TtLYtps4CFfDoHa1p5AEw20M
 ukeNaWt8Dy8aqNUYWTsxiHBtGmRCbCQ7Wx+rcVEo0gkCrPa96TTMqFBOqEpDBplPYOTKvv4kX5C
 jmX1dVW4YZNTRRmw0yvHspLxZL+8VQ9dlZhJhOwIqR5OIadeNxYEsqlOKBWyAnWvpVMbUZxZEsL
 Xy/Y/pNRUwvnb63jMbrpeqT+ABa+NfyXnr1xXSLwxE2gTqSX4srbv1lBlZAT52q8DkMSzDNOkZz
 G4k/mtmznCa8/Ulfu6pPhbNAKndnA33eQGchU7SiDrmSFd+lruYT6QTY0CiUB7jFLWT6eX4dF+J
 6V12VOfP1zEmI7xWPtgw/YUOrRlLO0Az2nAQMriqVJrBaAPjMEwIcJb0ruKC4T4tIEtQuJWoHA9
 2eyRIxbQHwNMEOz5OevPr3x7eCmnIDwDawHhO0TgQLJLHGguJYl9qx9Z2BbcvayWiny1wxRDEDf
 2PYf11u4uJlT+9rCn6dgAHrn1yL8Hmbc+XdXYsTiXSDH7C/ekaHAHcFJj1Zjg9M6gmZ/tRy6LWT
 PrWOBubZrBsboUBOydNKGBp9RcKNo30STtzv5RBUqJx+8C2HroLOkgBZuLtfUnwKrQMelQuVy5T
 hRa4u01v1QryLW62AfNsXrUhoKI62yaoSFsIlg+PcxirMIAWRWy8=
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
index 000000000000..2c2e1e35c265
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
+      "^led@[0-9a-f]+$":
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

