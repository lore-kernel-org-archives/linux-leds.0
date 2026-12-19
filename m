Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674192;
	b=cTj/VRf6cSs8UwB4D8E+qFM0U8sD/udYAzterogc7gsGJJTlCC/qnnF/lWBZ+nquwkLG
	 cd72S6g4O55Axbb88YUxQKdPhFa3QCShvpzycKCaYnEVfftAaxcmzg+ZE4Yetch8RAgPM
	 9qxJgYcTTdLTc6XW1nmDfNtGj2WTjodTDAmzAQl/iNDWxDhkEgifNJLaIOlIWFjjzMvbP
	 ysuXliZJYByXE28BOy23Q0lw1nl8oFijX4eCu92hflYft7OZwad37N4uXQS3LS40prqZz
	 qSTG9wENEjn8xXirCpiQRpHw/bot7oclqikQUjnGzYW+SBDariQK/pY6se91Lr4qaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
	b=zta7nFTbdh6tcTueqP8vFpgVOf8C1jUE2XAjBqGgUL8JVgUh0nGvY1M9L9DVIMVHchTA
	 lhhEAL6yC6Z3vUkFu9aeAMHnRIljwYru8bT2rEAaN+fUraBb5k382UIqn3poNW+KYhVWV
	 P0GQ0qwGsWdgja4H2HV4BH+FbB8AU6IWTRHn82mLmUTkNvMHPJOhcRGTeHGlnpcgVKCzs
	 Db9CjoJ2Un19/txrRSB+zzFCpuaAQUda7CcjpvsU/IBYmcSYDe+57po0xwaVN7+oJckI/
	 TMryDUQv9QlIMKkdBLZHoMXjq8f+osDcXRLCaYskJCqcjC8DM+OLteFWK7Ibc6/WFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkBjHcEC;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B189606A332
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 09:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B189606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkBjHcEC
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0213202fdso14669885ad.3
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 01:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674191; x=1798278991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
        b=mkBjHcECqMKfZUvRIWfUujuorX9F0qGnx60jzpZm6oyFwajtKHB9l3j3vwybO0yxSh
         9/5b8ADm5YP+/6fgzSWO0RyQr1Lma1Cl5/zCgmtsXmz6PNi43KV9KXp/uUKoEZoHyKI6
         crYMqW/ffuIplFePTdjoaSgLgL9HsnylXCBHpH8zbELxxlqnY2rAzQSVUrpl6tjb9233
         9sNR8ZkarmgJbXwZOpF+rRXA0frdBaefXtFA84ml17Yeb66RL2UOlYb3QeG1GqUSboHY
         sMAF4s55gIv+s9PRUSf29II3qj9zY/PCUXknJzTVdSqIccW+/Le+JJhCe1aIz03jsO5z
         oNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674191; x=1798278991;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/jfP6EdGiWsWoprq/pDx+bJu61x2NOwAB8Qhu4l5SnQ=;
        b=toT2/RtmyRsxei83lljD+4ngBAvKzttOIjTV4OnRSUXtfGmzSnHkGQS2BSSlsWD9h+
         SW74IpezizmyaM9Ktf2AF1GMbXWmsEsWG2Vhdhrcls5gxzRlkA+iysw7Ms3dT5SJ0Q3u
         nY1tAf8hb1fyP66tl5MkzsyFin/9WZtpqLtEzR6ogthNX2SdvkaBVGdgeA3C2vNNSWGO
         8SG4B3W9C8Qx++7Z+nAcslJDlPjl+JxbUtbVoGfJw6aLFRFJK11ZQNQDMYsQ9IzjnhrC
         XIZ/0uZDVQnxUzmp4Puqyk+Ip1QRC46RFmbH1d0BqglYVseQkGlKcDH8u9oNpgU7jfC1
         UNiQ==
X-Gm-Message-State: AB4q+uEKHuXGudHM/R1ZTBe1FeBn4/JUsXUglVzM6a9MT8qTdqawgLRP
	Ra8j9x90VcVVSIKfgoZ2Boa7AnFfmjRFCsBaZSQfEXs9X00Egd6kTc6W
X-Gm-Gg: AZFdTZeFV0dZD6q5sBYXSiDJd7vVCRDpeUj6/BRGhIDYRKMPaQaCTREJ7MgikiDa4HF
	BM2rY6nm3sPv8sVS7FCG1ejIhRyjVOgM0Sv5g0qVzWiHtOVC4jiIP8t4opBqNk5nrYEBnGAIhH1
	9hprYJztgOMdtnRAhK6kasfPdQodTlrbfkRXFavyg99eURHPkhuby5O2zdE9kRxCu9DXG3MY9c8
	5E2pSCKBthdQMu8rmyjOjse4AaTqlocmRVUSh6itBbBcQdM3gWHyS1sAV88XXL8x1gh0ggsnaHq
	C+JdfGH9U12tp6Zrn8E104VEYJtJBfrnx37uihiYZL6Zjo3/8Y4KbCTM3f09PkYTOxN+WcWXA0z
	uyKj2KLqfAy6rhj7jivHwDDgJ/gmIxT8Do19u+QMW/q37ludjSHgWg0POY+3d41lwB/6w0DVgU5
	Z79hKxt3NLwXU43R4pxz/Ued8JvT0AoaMmRG1EVWD4tFI8RDGMl3ycz1E1alF3K1WPE2tVKGd3k
	K8bcSb98lyXUh0tPeV0cslAHvPBZSK0C1/fbdXkciDXSvg6OOIt9GiCzy3qMqexwDQKcM5CGNnD
	ciosU0PfqbGmgUDIgbj1BMtxJHjgsvMtMWwIdCqQsDjFZFt2kcBw2k/RqxAC+SEL277JorsXM2D
	D4RelzwL7DADLqCC69iRmvATT7501YGrTqDUb3RO2/HsY2P/bkMzRx4lL57Nrydr6uHRc0H5vXh
	Phzqz826w1XE2507n0i0DB
X-Received: by 2002:a17:902:f686:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f590eea744mr8904855ad.31.1797674191330;
        Sat, 19 Dec 2026 01:56:31 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:30 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/2] dt-bindings: leds: issi,is31fl32xx: Convert to DT schema and document missing features
Date: Sat, 19 Dec 2026 17:56:20 +0800
Message-ID: <20261219095622.112833-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series updates the IS31FL32xx/SN32xx LED controller binding:

- Convert the text binding to DT schema, use the common LED schema, add
  per-chip LED channel limits, update the product datasheet links, and
  update the example.
- Add the missing IS31FL3236A compatible and datasheet link, and document
  the optional issi,22khz-pwm property supported only by the
  IS31FL3236A; the driver already supports the chip and the property
  (commit 758e743362cd).

This series is a reorganization of the earlier series [1], split out to
include only the DT binding changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

No driver changes are included.

Jun Yan (2):
  dt-bindings: leds: issi,is31fl32xx: convert the binding to yaml
  dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a

 .../bindings/leds/issi,is31fl32xx.yaml        | 186 ++++++++++++++++++
 .../bindings/leds/leds-is31fl32xx.txt         |  54 -----
 2 files changed, 186 insertions(+), 54 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
 delete mode 100644 Documentation/devicetree/bindings/leds/leds-is31fl32xx.txt

-- 
2.56.1

