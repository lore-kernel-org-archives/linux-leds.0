Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386924;
	b=AadSm5yDYAIcL3mg0nL6McCphH8/J4oQqkQh26b1PeLBjGUZ94lxQHEJh8JuN1kQfJSO
	 7+nPFkfkx5Bx+EUZ2U1sayNDxb3Zq0B6AFFR0TMvCAYPMhow7BJLCTszC5LLDM8N2hSvJ
	 tUV5pcxr2gpe+lAA9i4o8+jsrJQnn3qRFLs8zHc51zCKc64eU2FEru7Plpx5zA8sNlMyB
	 7wqzbUR7PBQuqq0M7UayXExasQCDy91FnQ8ocb4XZYI4TeBO5OsRPPoRmfjfao0M+Et9r
	 OsavVGpa44EZx9+T3Ywu8iOHpgEDJFsCgfFHX5XQt7+Nv7LxdUaZN2XJ4pt5iAei2kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=p8znAn04PXgj+karngJpNOQF4VccbABxwtXTRxPo94w=;
	b=PnB7emYQpv8dirA0Jjama3BTNuFaiP+BjEwcjOvj3QsWCJhVGCDXVXcEm8UUgV4zaH4q
	 yz3snPpF3fxu9TSNWkEQ+OYR0U9c8SDw+GuT+UP60AOq/fTjiYOQgcMwnpwrQ75NfMkLE
	 DCLd29ROZXGDM/q71vj1mLnODu7Gl1ff8oVINDYIiK+fX6JsNpKnFXofwVdrVrSJX6zA8
	 IDPDKOHZY9iD00ki87B4dZsMHEPAtVuzvz5TAv5KwKavyILAGikQgSQzsOAdWebWL2ofc
	 AFBTp0Y6z0N9hRpQZmqf4dhCK+9yVkVCwdraK48g55fT2gJ+wpiexUx4oO2SgzSMP/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lB7JIZbB;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D771F606A699
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D771F606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=lB7JIZbB
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 7EEE5240103
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:21:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796386919;
	bh=p8znAn04PXgj+karngJpNOQF4VccbABxwtXTRxPo94w=;
	h=From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:To:Cc:Autocrypt:OpenPGP:From;
	b=lB7JIZbBXsOKW5/voSY9EOs/8t0dOszUpE0g1OktNZnrkB6TVtRb1yA1Bl1pAIxKb
	 8P28yKX+52f94mGNiA2qFdzxEU6dUizZQT+rCjvs4OVmF9QXwtgVUpy4tRC/Ya+TTO
	 meu4s806G2hBGNEFXlu5pk5W/JKOy9dFp55XfMkjSL8tU9dSXCBFU0/aue6TjPv0f9
	 Dtb6oHyeAMVYn0IEDcxDaK3gZMVhvRI1yCM3J2E/wDKxhqz3hUIK5fZA0FkZ2qFEOI
	 H+PEIxDfo4bN1RXms8Xb7oQatXse1XpFkNdgeLitVzuulq47p3yN3nXhNusZBd3Mkn
	 Bim9okm9Mk+OQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgrGD3lNsz9rxK;
	Fri,  4 Dec 2026 13:21:56 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Date: Fri, 04 Dec 2026 12:21:58 +0000
Subject: [PATCH v2 3/4] rust: io: Implement Copy for RegisterArrayLoc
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
Message-Id: <20261204-synology_disk_leds-v2-3-12815785ff8b@posteo.de>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=909;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=pGGGHzJ0epFt24AQPdeG+LRse3iHCTfOSljzu+QcY1M=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrErBd9gFS3PAaLSXIkMSiVaBx3NPG++r0utq64
 aUrL/T0YICJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxKwXRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9K6aA//c+jrwSuC77bzNKfrvtoHlNfJ2iJ9G9A
 WGbu3zWWhTVLYniquxcVmUvtJTLDpcY+ZC9sj202v35Y9HBHUKTvYmgZYfgcdDeKummF6bU9qMG
 0Lvo5qNBBN63hc8ruG46KQ3Mjp5lbP0DVDv8Quh00azjiS3in+yAWCp1CGwHflxutssVRUe1sLV
 yl+/GWLHE6J5uMhbdFZl19tWFO77YDpjpj4xrENXZvk8r6L2SqqcSn8abpY4Zg2DtrUuxSfmFPt
 ANGmJlNpJKkoJsRUYOG5Bpa10PB1Jqtx91zP994aaY8Vuh69xldgSV2wA+UraWvZ9rQaTvtWDDI
 cNSkZb373g5eQ7w3l7Yil8HKdsH7OIxV7CmqXB/vy16xuiN/8wvaaiDSw8P3bUcCYluOylio8t6
 Z1NwjhDwSLHMhBI4SeJQnqWEXjM+24JB3ceXD2+9zaE7o33HIiHfPn/jLq4IJ3KE+hhUcr609hI
 7GBdHlpbIvSnlXRQ9v9ScNfVf8IZH9/edB6MFjWlOqjtu4NP9y3T5j/g5zglzI83CewOxsN66yB
 UHkWPHr4ilvHwlr6OxHtQoueaRWuTMSInRoLQ0mPPaPPXBDHIZv2e6mfZ9HRPhWST/KnqoQU8DO
 kmk3A3PU9VKt9YptHS/gzAoCGOD5ZTuPWM0UTiPr6e9UU/8H6lW8=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

This allows storing `RegisterArrayLoc` and using it multiple times.

Derive is not possible, as it would introduce the unnecessary `T: Copy`
bound.

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
 rust/kernel/io/register.rs | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/rust/kernel/io/register.rs b/rust/kernel/io/register.rs
index c4f7be770dcb..6381c52bd397 100644
--- a/rust/kernel/io/register.rs
+++ b/rust/kernel/io/register.rs
@@ -209,6 +209,14 @@ fn offset(self) -> usize {
     }
 }
 
+impl<T: RegisterArray> Copy for RegisterArrayLoc<T> {}
+
+impl<T: RegisterArray> Clone for RegisterArrayLoc<T> {
+    fn clone(&self) -> Self {
+        *self
+    }
+}
+
 /// Trait providing location builders for [`RegisterArray`]s.
 pub trait Array {
     /// Returns the location of the register at position `idx`, with build-time validation.

-- 
2.56.1

