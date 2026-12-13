Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150908;
	b=3jUGzGpu5CCDanxsSjL5C+CjVyJBw0pajHzG76SnyutIaHtYAqHDfQ0solnQ6Q02CfY+
	 RCdFHcQ0ZC7Nn85pwqpraCaSgRQpV/L+V6q7eFIelZqpLLRS9reAFrhmf59E47mZ5spPV
	 vIasYGiQR66weqzOPcFTlG9G95KrE4RKHE5VN/IpacKo6bFuF1EvUon3L/y0HmesS6DD1
	 SCc8hZ7FMffSGkwFWZtVKYD9Jh8pXV5Xce7TFLbmKbxWTbWozB9k+7vGsq1EQjtiUSKn+
	 oXCOHusETkyEbGJsvME+yZpLl/aYgeDC8EQusv/rdptWuHgxSjM9Y7pArrlj6rfMFNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150908;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JguNTbo5XWkPa005NVJyo65zR0iK9fA1yPnvvOcmKNY=;
	b=s41+xXWWPmJXSVBgnryy6B6b4jGaq4vn2c9tAWRhvRiAZsT2HhbIrioXOzelECoiQ7GU
	 dYICyX9Z0qUNueyzWn7hyDrVY3WoduiAChrRBEOKmn0O9ABh03nI+e2kEFuivIsjb9b4t
	 3ehD6h26YjTddKyM6K8enUhEIYYV0g5dMiOoyaLUliYFLMuaJMv/HtSB6D0Q33UXEuFmU
	 JbUsHkwhV6YSvKtZNyJzVXedh0vPVlzq2JGaLYzbhY1+4Q3U3uz/rrTfASJnF9mp7TvxZ
	 hcs7RMZoi8NMDOWQpq3n/Ybv5M3lrA44U1uZjbNr6oYFt843opUcLjkjpvYbRfCaqUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmPAEMKp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67923606B32C;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmPAEMKp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150908;
	b=IS+ie1gWh9T3B5XvGKt+Ui942P5DnzKpTwArFQ0E3bzgiA9qbTgyQnzKdS7nRXDh0HUg
	 vA7x+cpYKyNRu6JXdCu8gGFg0w1a4283aXwqm7nDOGQi81wlt+prvWA5H7obzgxDdhl9j
	 Cp1xBIsN7a0jore/ZBMzcUhHe4FMeI1QmIl3DbrdNFbZETSXmgB92M7H6S03CXkYyN36D
	 /ncR4ShJ5NtHxQJ28MNmUNGmZQh/gSAME3UXAJpVDuNnzmIsV3P5eIxMohnI3HVGaLKEP
	 V51lFKgsQGZsyjv3u/wdQ+C+LEnP1ajW1VHEeVgHtda8224BDHRl54WXYUpJ1BvjCyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150908;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JguNTbo5XWkPa005NVJyo65zR0iK9fA1yPnvvOcmKNY=;
	b=gsu0bsmK96/fqiWgLIxhBiRj5JJnttuQB73rIjqlXAjO3rs0AAo1KJ5M8qV9K5EQ3T8h
	 PqgBgB8Fd+M9KilUnZY8xE3g70ZPZ1oJdvXW7IkakO/rbFDIvY352oGjgR2IWq0aFIAHk
	 d2xNYZ0E6NiY4DsB7w2Z1vThU07eRgPZjKPrGHJAoPH9gktfBA698oseXq4mDWJg0eaMB
	 BvGCr0OJW6vIO2LR2QZ05SnDig+AnfEMQ53jLqGB3WCW7DwSzJUYaDoxh3l3+pq84ifsA
	 97iRAbBm4vn0QYbKH5uggiTmopd+pT7D8b4wmhMut3D05V9mCWmI2PdIbruPnJjeO9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A94051F01809;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150907;
	bh=JguNTbo5XWkPa005NVJyo65zR0iK9fA1yPnvvOcmKNY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dmPAEMKpD/Mx2Hmb9Nihy5goylY159CSLZT5m/6TNE6DOWBk1A8GehQa6fIMk1iOX
	 8Ah44QLmnsGFNApOGGteAmRctMDAMjgou6+n7td58pYOyGs2vVoyJ3oiRK1Ffo8JzV
	 gbEzFI1q9274jIeS9o9PTzsNZCJy+uRuNNQFRajKiJngg4Vyr3WchUTWMAOcpfAdJz
	 u7YtDq+0ElJMezpc5GwSfivRbuFzpC8XTVkMwnNpsENuRyQKemTTd+q1vAxvNBB5WD
	 0Ans4tjBNfFPjAIwnXmuylEoe/tVcqHaHLMz71wbCe0ygP6MKo/v5KQX31cdUCQKmR
	 P7GmKGbGyuxWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 37C20533B8;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:59 +0530
Subject: [PATCH 1/6] dt-bindings: leds: Add Awinic AW36515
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
Message-Id: <20261213-aries-camera-v1-1-88d84cb310dc@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150899; l=2037;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=AGBi5cqh4x4mjxClrlYgCv7H6IR1WYVtWa0iKbHudqI=;
 b=JODqTiIJgDHpq3HLuG2vWvATVKN2+OeVNGM3bc9+Q7QwUOs7/7TRT/bIM/QwEPJ12o8aHgKyj
 SePILkH15THBu77tztMoaAqTbR5LDWk60BeYYS1tAyZaSWwqLh/AWkH
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The AW36515 is a dual flash and torch LED controller, controlled over
I2C, with an enable GPIO.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/leds/awinic,aw36515.yaml   | 72 ++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/awinic,aw36515.yaml b/Documentation/devicetree/bindings/leds/awinic,aw36515.yaml
new file mode 100644
index 000000000000..b795e82e1a9f
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/awinic,aw36515.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/awinic,aw36515.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Awinic AW36515 dual flash LED controller
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  An I2C-controlled dual LED driver with selectable torch current, flash
+  current, and a hardware flash timeout.
+
+properties:
+  compatible:
+    const: awinic,aw36515
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    maxItems: 1
+    description: Active-high HWEN input.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+patternProperties:
+  "^led@[01]$":
+    type: object
+    $ref: common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      reg:
+        enum: [0, 1]
+
+      led-max-microamp:
+        minimum: 980
+        maximum: 249900
+
+      flash-max-microamp:
+        minimum: 3910
+        maximum: 2000000
+
+      flash-max-timeout-us:
+        minimum: 200000
+        maximum: 1600000
+
+    required:
+      - reg
+      - led-max-microamp
+      - flash-max-microamp
+      - flash-max-timeout-us
+
+required:
+  - compatible
+  - reg
+  - enable-gpios
+  - "#address-cells"
+  - "#size-cells"
+
+anyOf:
+  - required: [led@0]
+  - required: [led@1]
+
+additionalProperties: false

-- 
2.56.1


