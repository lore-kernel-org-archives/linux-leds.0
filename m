Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386922;
	b=Me4str2aHwz0eq0jhNdMCdJQHWEjJrsfZBWWPsMsOMww6oqMtXZcE97FyGvLhUkhiSa0
	 ySXCArN23Ku6v5rcn6lDxPAdmfXk1/E4gpXKSMN32EPo9M0CyjjsSpq5gw+6wIEhHsBck
	 vef/iStzn+hsA0o33oaG9RIeE7QhAPS0Bp/1yrKL+wdXKjDZwXmY8IivAhbJDyABWpMoT
	 Rj8SipXz0nvhEvFCFvlxTU6jQG6NcInQd6Ii70zUtNMeR2/MkaFwlipQr79S4/XhFvAmo
	 d8NWApAI4uewiGtxheghN5XT0A0whRrfI3aRTB/lhQyE0U9xoqMM3UEd5VhLxaHgiCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=4ojDPJUlSP1KCAjnjJT/TwIxgLcURdE72c1iVFTvhVs=;
	b=EfnN5y5mCcN7VriMrdJBRQpVqpzry4limaZJxVz8eGVcJkHyWCu7d50qs8CJEMoWvpfv
	 Ou7/ypwRnXnjjhs+QsHOiO14fTpeIhGAYWGMX9P6VD2cL3Pf4fZxWBqCKvn/tIdLBk6Zu
	 XSU7M9ApAI0YCj+iOn+7qFn4GyfX+ejSRlGjDY1LHxkqsys9arHt9tDwojTl5xIi33Mul
	 uX0OTlNcc7ywEyIuRAWpr8uREoCvt23N4GBRG/XKVluS9gwOyGU9GldBCAIkornCHbSeP
	 8C1Dkn+OA/WLKK52ASt9tVHhNxRJFnHwnI9VDGC2AOW5Bzc0k4dtKnJ4f+Xz1hd4PPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=FtuUEfIu;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B924E606A332
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 12:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B924E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=FtuUEfIu
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 6DBD7240101
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 13:21:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796386913;
	bh=4ojDPJUlSP1KCAjnjJT/TwIxgLcURdE72c1iVFTvhVs=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Autocrypt:OpenPGP:From;
	b=FtuUEfIuDf0vX0JfejnzXGmcZwIB6vJa2WprTMgyrn0qgxYstqNFCPioud4FkTsZy
	 LsgdZS8f3A3o55iC6pGK99A62cG6Fd9eyyP5C3lnH+juM9ksmEySyNRJvGPEF3Ei6r
	 foiPszPPVlGHXvOmb1cXPWCFs0YIbaR8/wlCfKtk/9pmPSal8LUPVLnyMwui2q4+Hd
	 ikfPa0LGCL4YwU3QXVPneM+swW8twVZ8tPUQKXtsunRqRr7VwEMUompn+AOZoRzK11
	 JIRFf/rL3TD1X+ETYFYgLGBh07HGZ690MUyvgQSEa/mqW58jN9clkS6mz8ZPVa8Yn6
	 1kJQPNJCqadBQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgrG55S8vz9rxK;
	Fri,  4 Dec 2026 13:21:49 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Subject: [PATCH v2 0/4] leds: Add driver for disk leds in synology devices
Date: Fri, 04 Dec 2026 12:21:52 +0000
Message-Id: <20261204-synology_disk_leds-v2-0-12815785ff8b@posteo.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22QQW6DMBBFrxJ5XSN7wIBZ5R5VFBlsiFuMEw/Qo
 oi710CkbLqbL828N/pPgiZYg6Q6PUkws0Xrhxjg40Samxo6Q62OmQCDnHMAisvge98tV23x+9o
 bjZSXoFUGdSkZkHh4D6a1vzv083JknOov04wb6bURzGOKtvFYe8uim4HgnGc0TDgeBiWFbIsG2
 qKV1QxyYziDqN4nOQfGeS4EK5NUpmlOOXVTxDqlG2/D1KvhR4Vz55Ttk8a7jVErNDTOzo7VaS6
 S6GwE2X6+WRx9WPZeZr6/+JL8W8HMKaMihUy2OlWg9PnucTQ+0YZc1nX9A31Ke9BoAQAA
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
 driver-core@lists.linux.dev, Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=2577;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=1kABItDE1g8HiGuyh/ww5Qxq3vu6Fq3Pg8Om80Kcdqw=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrErBc551Rz79cQOSwv/R7UJzoQbAIoB0DVcRJB
 HxFi2onCSeJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxKwXBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9Lfgg/+MM478sHjf/PSBAEGf30CL5Q3jsl1OAz
 wFWuBQ4gka0F7GtcOxKvLNqbtL0lsvfaIlU1liNQ4w8iYidEXZ4J4zA+gmyQSBC9Ku2zL1x2aGm
 m8iuiRR1AfHhYb8XWZtDVZ7qDCSpDmuGQQHWqIMiksZT1e1GTUjeaSKYnW2L18yCfRE3crf114V
 XowFAwvDC9RlFpFCj6Ucbk08m7QSzie4tGaL6FZvNraJK09rtCYeDI4OeOvl6KOwEUp+CdVYUGQ
 nyG5W1foOV6y24WSrKGGWRhIriPkietewPXyV36F8hWlfHVj/yDqe/QS6e7QM2PWE4sUnSMU5hM
 /woFU42mv4sRr4V/dElZnhk+B+BU1qiUNRQIqkICgwug/8LHAD+ywTHY6uF1aVVZ8blykIYr/sH
 04iVAhhgMgVpOxyiztFjWMfY35TUeIRp2Ztiwt7PMGFyHiAcrlPv2WxaqlKmbJp0j1+wElKVzkf
 OazXsrXb+5pfE4Xdnlq/r2y+WUCoAO8KXUMKb6Z/HFRiZ6XSrHfpgYg9se3feIQQN+3A9xzuEFc
 U6f2LZN+bh7sTzyOPp044LTtNAWerj/dbMurZpS6tvYmiH1k41cs00HRiiRD6Sd7ciwg3Bv4Iue
 nTHkKEOtLtH6w5F1/AFVyyi+tyGzb2EJxX07/S/zyJVQG5QhTR5s=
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
Changes in v2:
- fixed issues reported by Sashiko:
  - add missing I2C=y dependency in Kconfig
  - remove register clean in unbind
  - clear led modes on probe
  - sort Makefile
  - capitalize subject line
  - dt binding rejecting hexadecimal numbers in unit name
- use () as type for IdInfo
- add missing LEDS_CLASS=y && LEDS_CLASS_MULTICOLOR=y dependency in
  Kconfig
- refactored to use register! (2 additional patches required)
- move initialization code into own init function
- move unbind() code into Drop
- adapt to rust_leds v29
- Link to v1: https://patch.msgid.link/20261202-synology_disk_leds-v1-0-53249fd3a2ad@posteo.de

---
Markus Probst (4):
      dt-bindings: leds: Add synology disk led controller
      rust: io: Add `RegisterArrayLoc::index`
      rust: io: Implement Copy for RegisterArrayLoc
      leds: Add driver for disk leds in synology devices

 .../bindings/leds/synology,disk-leds.yaml          | 151 +++++++
 MAINTAINERS                                        |   7 +
 drivers/leds/Kconfig                               |   9 +
 drivers/leds/Makefile                              |   1 +
 drivers/leds/leds_synology_disk.rs                 | 453 +++++++++++++++++++++
 rust/kernel/io/register.rs                         |  13 +
 6 files changed, 634 insertions(+)
---
base-commit: c8cbaa094f4f7cc4e4d5a1e3ea7be5dfb362dcbb
change-id: 20261122-synology_disk_leds-182da42b8902
prerequisite-change-id: 20251114-rust_leds-a959f7c2f7f9:v29
prerequisite-patch-id: 89aa72aea271e8b3d6dbaffe46d93c1bff4014a9
prerequisite-patch-id: 9d6a38e90660f59652540ad258808c8bfa6c0d8c
prerequisite-patch-id: 8c8dcfb3cca3fd63b704edc30737268d525d0b54
prerequisite-patch-id: 9976190872fe26c2a980c66a4ebc050fd2bcaf71
prerequisite-message-id: 20261201165508.39336-1-muchamadcoirulanwar@gmail.com
prerequisite-patch-id: 8741958d13c628fd7b19b96c3b3dcbbd30ddfb48
prerequisite-patch-id: 13b003555af95fc3e45de60a39e9a0ff8aabd1bd
prerequisite-patch-id: f28d13f870e227b99920bc10f9990d8f713f8c00
prerequisite-patch-id: 5ede68001055ff3faddde5d3173f84ebce2f3e92

