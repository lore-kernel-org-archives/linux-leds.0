Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224878;
	b=1aHB50/RpDydmoP3mMXGYrJSIl59yYnzippbcU8bMT+5maevkYHeaq77Qwtwp5kOQFsK
	 1wJugsDnj+jvS9ZyFV/4PzJtNTVANRd8OFA2NDi94QvK0TQMBjC00aN0R6jAmkmddVtpG
	 v0VDASQRDeN3FF2GnMBWohphlvxaWQsTLDJp0l1O3W4xBsN1KZvkrUAkqUMwGsAx+T4QR
	 9AT9y2rQTWKnkTB1wHSoeCk5rhy+mq67B/1kowQfaeU+mm0JPS8arn4a35CRL28FEM2XF
	 21YHrpaVsGBMJT4/TjlKp8hy603TYTZt4zWr12+kjHPFvzQCjoO8lsxF8T+my/KburQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=2fHZQ+rvh2J0m+27TPuYOtCVb+u1moWb9JQt2PlaK6U=;
	b=UFMltuXBOYgO8Vpd2Fex9M9JfSz9oYuaUgpMvr4IG7d+JpD/YJy4Ym9Yxa5e1f91ccTT
	 2dEpSeJZmVFv+HIDQQNCBN8+W8PedVO09f81NYpmIoe95WOK9FBAECEZLGVo113QVMMMx
	 0dnwEIp9tuHGAvMJA17thMOh3C/h+QrEqk2bpBVpfK6OVvjWHuco4xu6KtID1vTlM986H
	 XdrZgKyUnRojOrquhlKROEeS+k4UxbdyQdoMsCq9OlHG/dLFxmTpuLVcY85VP41VlesHB
	 Z1J+wTPX42/be4PAn3JdpEfPWnc6MLlMf2DbGR70zEgyR13tm+GLAC7a+eY7MMcOdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b="XDED8/ew";
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517D6606A31A
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 15:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=XDED8/ew
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 9974F24010C
	for <linux-leds@vger.kernel.org>; Wed,  2 Dec 2026 16:21:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796224875;
	bh=2fHZQ+rvh2J0m+27TPuYOtCVb+u1moWb9JQt2PlaK6U=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Autocrypt:OpenPGP:From;
	b=XDED8/ewvptO46o/aWUzhjM2Ux/2MM+rtkakuGTcpcXCj7zmlY2QPD8RwqYk9Onzk
	 qASxzuGGmmXY45Ux7lZJStF9jFVBfu0Zagk0AXwSb4p1MR44/d5Qr79O+HzinsR8P4
	 oFYPtEMYPHkij/KysuGRt1w06g8opJUb2WDEjprNxpdPJVyRRwNeCSG3ahx4Azk8z2
	 W9Kifoh1upG5yI54XdISna7JX5g/0gIRzJ+JO76kUmuYGID2+0s/BsMCVV5AUEw26f
	 g+teSJGeYjHrDZmexJCJZOZxQ6Y6Ezad+8O7AA1MeljG8UY2wfokdgmYMOUKaCIA1K
	 7toTVkDOgc9Fg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jfhKz5wq5z9rxS;
	Wed,  2 Dec 2026 16:21:11 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Subject: [PATCH 0/2] leds: add driver for disk leds in synology devices
Date: Wed, 02 Dec 2026 15:21:14 +0000
Message-Id: <20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/0WNwW6DMBBEfwX5XCN2iQFzyn9UUWRsQ91i3Hoxb
 RTl32tKpdxmpJn37oxsdJZYX9xZtJsjF5Zc4KVg+k0tk+XO5M6wwgYAkdNtCXOYblfj6OM6W0M
 cOjTqhEMnK2T5+Bnt6H7+oK+Xo1Ma3q1ed9L/ItqvlG3rMXvK+iKrBACceEy0HgYlhRxbjWM7y
 n7Dbmd4S6SelwawAmiEqLqylnXdcOA+ZaxXRgcX06yWbxXPk1duLnXwO2NQZHnO3q19sbVldmr
 BLo/HL12pMuAYAQAA
X-Change-ID: 20261122-synology_disk_leds-182da42b8902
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1760;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=xLoMbs8YvM1+p29vnxE0sNFfSJ+X3Bq1kCLbdbV9fdI=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrEDdn2wZz3Aaw2xolQtrPHMblPhRnlwASGykvz
 2vCpmz4MoiJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxA3ZxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9L7UQ//bM7045US7RkbaZYJfI+CdSdJ8udMfgp
 tbrBAkPN6oLt6ITdi3IYrL2KbpmZyKhud/JuZAc8M4JYjlMRmNvlnKHCVPAeWVd8SKfY0uXl2vO
 Tg5bdsNMZOoEPzRl32uEtwjV+hfLz0zEj6JMLwIiMmPwU0xVVcFgDUVT3Btdr11f6S/Je1xRS3J
 knXOC8foJmmq37yczHRARPTI6ULiF8/NTcd5vYGN0LQZPm5DKBAb7YThxDIV4rAQtKbnIBxCfZS
 ESqoDLVrvB9umOa/H8IwwleFYkXvvXqve5QTeXowQVzfRjE116FTaIwyPovrmA7X/9hciZcAQWy
 ec95+pl2UHRbrxAJNRKqkE3Zc9zuu+FaOzHrzSyzSJ7iKNpVrTpBe2tioPK70kMiaJuHwKA9S5Y
 XEXzKcJcBl+46OsmVqJBkTUL63+n/bWQFPjslF0sgZlcR8q0JKy0SmoquWvKJyMFabUy8iiggTo
 ySznqSbfLz/9xM+No5lrd71o9arDYFZ4MMTOoCsw+M42MqqRvt9aW88z5dQKqFd6dP4qckX1BIm
 GACUpcFe4WXkRJ/UE5raLQ4oUj+zcpGbX3oqjgCJ5ZUmfWlaaCCIIQkmaMQDwlLsZj4q9seQJTG
 1RTxdFxtBE8SwQdHjL9n01fFVWwHTlFIW3Qu9GfX66l2ez512zvc=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

Yet another user for the rust led abstractions.

This adds a driver to control the disk leds on synology devices.

Dependencies:
- LED Rust Abstraction [1]
- Rust I2C SMBus IO backend implementation [2]

[1] https://lore.kernel.org/rust-for-linux/20261113-rust_leds-v28-0-b8cf2f74fa57@posteo.de/
[2]
https://lore.kernel.org/rust-for-linux/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/
(patch 1+2)

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
Markus Probst (2):
      dt-bindings: leds: Add synology disk led controller
      leds: add driver for disk leds in synology devices

 .../bindings/leds/synology,disk-leds.yaml          | 151 +++++++
 MAINTAINERS                                        |   7 +
 drivers/leds/Kconfig                               |   9 +
 drivers/leds/Makefile                              |   1 +
 drivers/leds/leds_synology_disk.rs                 | 441 +++++++++++++++++++++
 5 files changed, 609 insertions(+)
---
base-commit: c8cbaa094f4f7cc4e4d5a1e3ea7be5dfb362dcbb
change-id: 20261122-synology_disk_leds-182da42b8902
prerequisite-change-id: 20251114-rust_leds-a959f7c2f7f9:v28
prerequisite-patch-id: 432510e001a037b2220f63c4e20d6b7650f6efc4
prerequisite-patch-id: e75e391b393ce7a10fd541e1c8b223c0be0c2817
prerequisite-patch-id: 8149d3294f6b99a672cb468c4992dfd8101e6650
prerequisite-patch-id: 9976190872fe26c2a980c66a4ebc050fd2bcaf71
prerequisite-message-id: 20261201165508.39336-1-muchamadcoirulanwar@gmail.com
prerequisite-patch-id: 8741958d13c628fd7b19b96c3b3dcbbd30ddfb48
prerequisite-patch-id: 13b003555af95fc3e45de60a39e9a0ff8aabd1bd
prerequisite-patch-id: f28d13f870e227b99920bc10f9990d8f713f8c00
prerequisite-patch-id: 5ede68001055ff3faddde5d3173f84ebce2f3e92

