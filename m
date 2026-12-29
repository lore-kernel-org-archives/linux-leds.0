Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571182;
	b=jFxyNq2nKr/yKoRI1Mjn1D3pJAIkiY6cysL+4gQsXfI0qmr2KHTCu7nfMmxcFnIpO6uu
	 ydDixDM7KpuJZvi/zxrQUSYb0NCtDf3Ry9y1pSvJ7v1z+q6COJ6IKNJZn/C0peuJxyW5d
	 ZVpUlJ5zq5DqIb+EEo3Rozrn/Fwum0/g21DIyERt5ujwMUKXCgCRnOQOU/l46n3CIPW3F
	 4qd1UOE+iwLWTcWYeZicsg3hdBQo8PU5Dfg0ezvSWJjIdbf1rUozg2NRcJYhpFpULwS38
	 N1PvNJmFkBF7CZYBGygapuJf51/kd+QcoInnPoXZ6dbkPVFRe5sNwHO+UJwMCrnZR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h8eiMWDkOaRyay39jem0ehkD7FwRBXKPJL5uPYNdlRg=;
	b=DvWU25+u/D8aefe0Sm2/nF7bLSWTIvzc9/dLhE4oWnHa9jozr06XL7vX8QPsBZUBrzag
	 k3BGshbCPhQ4LZRt6h6E4/tgyopye5CSmFsNQWUgXqkb2Mwe461uvKWiMlmMQvny+xzAi
	 FTX5FmnrJj9EWc0FNFrr5pNSm6zKV4fHvctwvQs5bxdWQP+u+ijddaeSKG4VnvBkTh/zR
	 5oP+DDu9p/ZKbpKXA5tFIRmt1aJy4FyzpFqDbli/JNUMY3T5O7gnqYIwgz1v8ytF3YDUK
	 bum8njUEY8HG++stYoIG2apLNQxqmEJ22E3KjvYufJB6b8qNCL375KQgW0kJ1B5Of/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmDAZ7zE;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F71606A68A
	for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 19:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F71606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmDAZ7zE
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so44400765e9.0
        for <linux-leds@vger.kernel.org>; Tue, 29 Dec 2026 11:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571180; x=1799175980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8eiMWDkOaRyay39jem0ehkD7FwRBXKPJL5uPYNdlRg=;
        b=AmDAZ7zEYLYb8/cX+HmCugllKaeZv9zknptsbciz4+wO1Itc+Sv2Vc+M6wwXJD8VVq
         4vlW1EoLQn2+6buSNj/FQ8NxOg92qUhKmASQlpyDrCKpNHURJ4XhYmLS/6J9bUtMIRUz
         MqsRvfk6j2hvgC1iq879cd+Nj8ZJEIcKw2fPcgAGM4RsEDnM+tGz6A9y+oCiPJTAq0WM
         XR+Zrq5O2OtXsDZ2NvnIuxNLs0t52+Jrd/2GGhN6zylBpiS4ik0pJ/EYnXzzl2W8uKgm
         zt3TOBNuxa2OlAyjm1vW8b18PeKejNid6RnPo/p6GKMsHic9rUofSv4RlTRemS7HnsQ1
         yjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571180; x=1799175980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8eiMWDkOaRyay39jem0ehkD7FwRBXKPJL5uPYNdlRg=;
        b=KzuvNgw4luKMKf4CgURinPODvL7Q945HvZkchaP76Cf5HX2jMxhob/+gI3evKZBc8k
         oDogpqeBSDdt/4aDFeStvm2S3SCaB+SsaEz1XmffgzhPl9czPPqx+1klL64Fdkm7MWWs
         /BZtPWgwLxJPle8fENUX6T26s9BsFSjDsD1cfKyj9RLAAI/QmLuul69pIu5oKLN2y/f+
         AuBS63SjKboxvCwWSfnR++KY7Ef6Ki3baG92GFtdvvUYav+odPCzpMv5mYrbN30sUVwl
         S+iSAi2N7SbNFm2Ebgc3AbvhaNmAHXf1IlZzaUCHOjBXAtpFdAiEYU3zEHVl7Eu1Syn+
         99sA==
X-Forwarded-Encrypted: i=1; AL+hErHSWbJG5VjAT9JSW6b/GkAenxXmMdQdeTGWl2Kw054N0SXutBEhFif4K6sxpxFigfEVs4zoLLpzjjK3@vger.kernel.org
X-Gm-Message-State: AB4q+uGbhebo6EfqRNgvVt52xUNWBDL03NEUuT3h6eOKSLJ7XIP7mZ1U
	hoAX8lSkC1z2FfjM3ulzpx4paP8vXvIfGudiIdNl9zyYhdrrw6pKHkO7
X-Gm-Gg: AZFdTZcxiKfPV4IepJ1AyCuAc+V4JpMiSbLmuPU/kPtAhPJTPmjLZziq4bAQc1uBZbJ
	b5u7m1sJZ2kGLxvsBFtWAAvqMvpRfcjDkieqmXR4izbbzrkSBV1xOonyJMbuyPerCrBmrQllCkt
	rOjvATOvvuUy6jjpSJ1dTEHNgEBB592rjIuxoETCWX7tjwjuotQUDsYLSabXaEBYUu1HEBMBl50
	30MO0QfGg+B/WRC0quy0+I0MKbZVf9PcKMC8n9hURzc1M9WHtgom6F41JySXQa7bbrQcpfldkcl
	YAgETBZzLWRJj6rVFKzf0pU2ta4jBfPyJbcsmL0d7Rgruj3d0UvxbmS8vT5qp73oMPaMYbimsxe
	N/xDHMimXuI4kc3VFeBcI0g1aM4zC+vOwke8GMYAemaQr4/h6ZYFA+8YSK5P3LrtQHhmbuIfARI
	4rSo8xZhSnUXM7Iy8k1JQ+HUgYKZ8CwGfOnyoLvR8RjgejS5slOd5cU6hyNFzlauuc1DmsXGfxt
	gDVkc0jrBI9eqbuh15eY2pFv+gsoPqScPR+z/GYFynu6jKHzhs8+1Ni8YSTq86SQo1dy/5FcZv7
	FDfG3eEo/X72vot3tFEikouMysWsz9fgQnXBSRJuuUi2OeybOZONqI4FJzcHccjSwmGXnyGOAmX
	eEG4s9Ak6UA==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr415120345e9.31.1798571180027;
        Tue, 29 Dec 2026 11:06:20 -0800 (PST)
Received: from rillian-arch ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm811904285e9.5.2026.12.29.11.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:06:18 -0800 (PST)
From: Rillian Grant <rillian.grant@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	koreev.r@gmail.com,
	rva333@protonmail.com,
	sakari.ailus@linux.intel.com,
	andriy.shevchenko@linux.intel.com,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rillian Grant <rillian.grant@gmail.com>
Subject: [PATCH v4 0/2] leds: flash: LM3643 dual LED flash driver
Date: Tue, 29 Dec 2026 19:05:47 +0000
Message-ID: <20261229190601.231571-1-rillian.grant@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-leds@vger.kernel.org
List-Id: <linux-leds.vger.kernel.org>
List-Post: <mailto:linux-leds@vger.kernel.org>
List-Help: <mailto:linux-leds+help@vger.kernel.org>
List-Subscribe: <mailto:linux-leds+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-leds+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-leds+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds a flash LED driver for the Texas Instruments
LM3643. I wrote it to support the Windows Hello NIR illuminator on my
ThinkPad X9-15 Gen 1, which has a single LED connected to both current
sources. The driver has also been tested by Ruslan Koreev on a ThinkPad
X1 Carbon Gen 14.

On both ThinkPad models the chip is described by ACPI but has no _DSD.
v3 supplied the missing child nodes from a DMI table in the driver. As
suggested in review, those board descriptions will move to ipu-bridge
and be posted separately. Until then the driver will not bind on these
laptops.

1/2 DT binding
2/2 driver

Changes in v4:
- Rebased onto leds/for-leds-next
- Drop 3/4 and 4/4: the board descriptions will be handled by
  ipu-bridge (Sakari Ailus, Andy Shevchenko)
- driver: add lm3643 to the subject prefix
- driver: defer probe when an ACPI device has no LED child nodes to
  support ipu-bridge registration
- driver: fail probe if a required current or timeout limit is missing
- driver: read the fault flags before enabling torch or flash, since
  the datasheet says the chip stays in standby after a fault until
  they are read
- Collect Reviewed-by from Krzysztof Kozlowski and Tested-by from Roman
  Vivchar. Roman tested v3 on an OCP81373, a register-compatible clone,
  with the driver modified to support its device ID

Changes in v3:
- dt-bindings: document the enable-gpios (HWEN), flash-gpios (STROBE)
  and vin-supply (IN) connections (Krzysztof Kozlowski)
- dt-bindings: drop redundant minimum: 0, use led-controller as the node
  name in the example and tidy formatting (Krzysztof Kozlowski)
- driver: enable the optional vin-supply and drive the optional HWEN
  GPIO high at probe
- driver: reject an out-of-range max-brightness rather than clamping after
  registration (previously LED core applied max-brightness exposing sysfs
  before the clamp)
- driver: allow a torch output to be switched off while the device is
  flashing (previously returned -EBUSY)
- driver: take the chip lock when claiming current outputs
- driver: fix indentation in lm3643_torch_get_brightness()
- 3/4, 4/4: use DMI_EXACT_MATCH for the DMI entries
- 3/4: log use of the DMI description with dev_dbg() instead of
  dev_info()

Changes in v2:
- Rebased onto leds/for-leds-next
- dt-bindings: make flash-max-microamp, led-max-microamp and
  flash-max-timeout-us required
- driver: return device to standby state when the last output is
  switched off (squashed fix provided by Ruslan Koreev)
- New 3/4: DMI mechanism and entry for the X1 Carbon developed by
  Ruslan. Plus a minor update to provide a reg property for consistency
  with the DT bindings.
- New 4/4: DMI entry for the X9-15 Gen 1 and update struct names to be
  model-specific.

v3: https://lore.kernel.org/all/20261011191026.149338-1-rillian.grant@gmail.com/
v2: https://lore.kernel.org/all/20260928094302.86966-1-rillian.grant@gmail.com/
v1: https://lore.kernel.org/all/20260821083620.68324-1-rillian.grant@gmail.com/

Rillian Grant (2):
  dt-bindings: leds: Document TI LM3643 dual LED flash driver
  leds: flash: lm3643: Add support for the TI LM3643 dual LED flash
    driver

 .../devicetree/bindings/leds/ti,lm3643.yaml   | 143 +++
 MAINTAINERS                                   |   7 +
 drivers/leds/flash/Kconfig                    |  12 +
 drivers/leds/flash/Makefile                   |   1 +
 drivers/leds/flash/leds-lm3643.c              | 824 ++++++++++++++++++
 5 files changed, 987 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/ti,lm3643.yaml
 create mode 100644 drivers/leds/flash/leds-lm3643.c


base-commit: 811324a0480318c72c662f66b2f895998ded4be7
-- 
2.98.0

