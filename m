Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898543;
	b=CvAFOe/qh33l2KpTv4Pig+VK/A0QheTqG8lkNe0H489wGvJlFidL07U8CKCh560gqTFi
	 2W0zMS/sIr18r/Vna4P3HCx5iNfzbK7nzc3HxW/EspSgQ9tMD0Va2MlV+sfsoadn3tWWA
	 YAFjv2yqlnljRpwHNGa9tIKM9A1+D+ENPK+KLWjUHW0XeqdEnp+g8Cd8ehCuWDRcO/+l2
	 VtfzqbVKh+y56CoBbggCQblZQq3elL6JraBEVSSAcaJUzlewiy8uwQkglVIXrh0ZLgB70
	 sAa8FM3Y5ux9/9jEEbzDHCiQlKAdmvqgBW6hoqxtwfo9z8M4TFSPqjz5r0ADCA+2U8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6f7h5aqfBPcd6UQwQC1llKbj96bT7Oy8DFao89pM9A=;
	b=OBYtRKcamrW49eyCVVIfmQGq/0yvvnbqPFwWvUrtSDjgbODkJV35T5Rs1a2ICzMg9zW6
	 r1Fh3zBB+fUGAr5avxvXxHiiNDMGg5cek+Csf+L+K+QbGuqWKxpWuhoQaNSooCUR/ZK/O
	 gtNNjHAtvyPsdBx2xLAZkQuzxfjSqml62bPjjbfXMGVNhAoQuomiJ5HC3AfsV46seMdsa
	 4CQApKTeLftFZ6bVX0DXDJVN+HSS/py9dbqX5Ypa5yzrhGDAY6Yyt8RVk3JMP8ugUV8wU
	 dw/xmdPjeXzoqNM+4U5T7+RpYLtG1QoDbuIzD40i/84xRmceHC5ju9IP80++qA6/15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JU3cpbCC;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C7B606A31F
	for <linux-leds@vger.kernel.org>; Sat,  2 Jan 2027 14:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JU3cpbCC
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so17514678eec.0
        for <linux-leds@vger.kernel.org>; Sat, 02 Jan 2027 06:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898542; x=1799503342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6f7h5aqfBPcd6UQwQC1llKbj96bT7Oy8DFao89pM9A=;
        b=JU3cpbCCCdyWfs5f3ztzF/GsbJNT7kkjJlDNArFn7j3rAHbR7FAgDSqcsqoFbt2vcV
         bMScZq85Bv9owoF4TLohQx2NCbzeqTQHVe9Zy8E+6c97O7DhrWsS1NBNGNdzEJ7tKi4H
         8Pa63k+093vO3lgiOLhjHQgScSbBg3wS1PqkBBr1eVNWxrq4SgI7Tcb2esY0jJapVopH
         hjQkGdiizofJtTg6sF4lShmWjCfzOVijuwjNshQfTcj2GZoq0XUNZibhgTxY0Ks+FWOT
         PbQr5Xt9UQROblE9Ug1dAdqauI25/XOBfqBHCcs6yUyst7QNJJ1XYU9WOMOJkLomo92U
         AgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898542; x=1799503342;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6f7h5aqfBPcd6UQwQC1llKbj96bT7Oy8DFao89pM9A=;
        b=rG0oCo5yorc8IMjWcO723cSM74P/2Juc/Y+g2Nv3aoysANfbs4JcQnY1i8k15ZvJzB
         e3EXid8mV7JTjoks9iA2Z6S4EarhwY+gZ7Uxzl1Qe/OofKljKGARUv7j8McZ+ps8t3ul
         we5H7gxhIzto8x/NCu58t342Mugv94h90uN+kY7xi11gdiAnDjod74S5iODrMqm8WfYO
         Oc0C3ovGtPEvAOa82fDNH14Zcg4w8RTiSYvBDFfmPTR9bMM38kyZ0ws3mTVmhCKhCk3Q
         e031LT2ihtXwOsITJwUxbdsiMchQU6ryxyxfD38+izPIKkmynTU96Efj4rKniGvJ08np
         GrKg==
X-Forwarded-Encrypted: i=1; AL+hErH1zyJ24tXYp1UtgZasLuKspDrB7rItvMb7eBilgHMZ/g0535XnAxEhtsh2m5Ic/kj0atn2XBLSJ9Rt@vger.kernel.org
X-Gm-Message-State: AB4q+uFafkg5vfk039OxssmqAQS+5p9ZKiA8aBmrX3sqnzYCr7Ly83gu
	9pgW11/db+1LE1mmrUsYFnJh2dk00dbDnGhgJG2S4mkzomXS/Qemnf3D
X-Gm-Gg: AZFdTZduWPDnn23K8iy6871PL18dvRaj2QaBXXf6OzRqhqPFHftCCS1Hg5tC/heC9Bk
	Eclh7b80nIBdJV16VCtxmkfDATwYhn58hLSpA6dmn8Z+su2mcdGaMBuGb05RBej6J4udCTNBe4Z
	E9pwN+Tl56uKAUVl78QlWxLvXu+Gpk4O6hFs9dDnJqhuJ3QKBXZ6D5+hnKp0bKBZllz4Rzv3cBJ
	gbZCmm4QUQckqk1EjXeT3bjd6n47tYS6Jy3QHl1mo3TRdIeDmOOKsw3nJH9m4Y48kL9pp5SmEd9
	zCO2xL72CDHo7xQMtmQmBktaeGJ7g+0St+y97YRwt7/UCkFiWIFTgP7ECOp+tBh9BIu+H+3EquE
	vx/nucrPo03R884+EMoO6HkBL4ahuEqomkNZasZZ2p308clFXAzZgEpWWe1fb455Z2dHQmzvGtd
	viuPLpiyu87onjtJCsptzOIH5d32RWUKLov3Hix3VGsN8aiXK7omNS3RnAmhTCgOR8IYpf0cAIc
	kdLd4oHIS5j/AF9jK3D4gMdxwdiEkSan31u9URR4DqJ2aXgAxu5RuVnr5z9XYIw5b3z/6u8EoeR
	DdbugiXOTPj9jR2rexiv3uJ17ghEOWoz9irLIty8eKKNdX1tw2YsXnO4tmsnjXGHnWdKwC3XfbN
	wNr9+OpH2X24UxxDZ059LmsjWDyridCkxdx2ZuZo=
X-Received: by 2002:a05:693c:69c1:b0:38d:9bc2:a9f2 with SMTP id 5a478bee46e88-38d9bc2b219mr5850760eec.4.1798898541595;
        Sat, 02 Jan 2027 06:02:21 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm93678492eec.23.2027.01.02.06.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:02:21 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Chuanhong Guo <gch981213@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Nam Tran <trannamatk@gmail.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] leds: add driver for SPI driven WorldSemi WS2812B RGB LEDs
Date: Sat,  2 Jan 2027 19:32:09 +0530
Message-ID: <20270102140204.027e74fabc082e1e@lapis-mainline>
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

Chuanhong Guo posted a driver for WS2812B LEDs on the MOSI line of an
SPI controller in 2022, and it stopped at version 4. I need it for the
eight LEDs of a PamirAI Lapis One (RK3576), and Chuanhong is fine with
me picking the series up [1]. The WorldSemi vendor prefix patch is his,
and my binding and driver are based on his.

The color-index property of v4 is gone. Chuanhong proposed to take the
order of the colours from the compatible instead, and Krzysztof agreed
as long as that does not lead to compatibles such as ws2812b-rgb.
Chuanhong warns that many clones have no known maker or part name [1]. I
only have parts with the original order. An optional property such as
allwinner,pixel-format could be added later without a change for
existing devicetrees.

v4 sent three SPI bits for each data bit, and then no clock rate meets
the current WS2812B datasheet (V6.1), which wants a zero to be high for
220 to 380 ns and a one to be low for at least 580 ns. Four bits, 1000
and 1100, meet all its high and low times from 3.0 to 3.2 MHz. The older
datasheet is missed by up to 67 ns on a one.

As Lee suggested, the driver has no remove() function (devres memory is
aligned for DMA by now), and the encoding is drawn at its top. Pavel
asked for the NeoPixel name, which is in the binding, Kconfig and that
comment. Sebastian wanted the LEDs off by default, and they are off
after probe. An SK6812 with its white channel needs its own compatible.
Each update still sends the whole chain, as in v4. Chuanhong, tell me if
you want to be listed in MAINTAINERS too.

The LEDs on that board are XL-3210RGBC-WS2812B from Xinglight. Their
datasheet asks for a one of at least 900 ns, but going by the current of
their supply at 18 clock rates they decide between a zero and a one at
about 450 ns. At 3.19 MHz, with 313 and 626 ns, every colour of all
eight LEDs works, so the binding has one clock range for both parts. I
have not tested an original WorldSemi part.

[1] https://lore.kernel.org/all/CAJsYDVJzviGJSJJ3cHT+yQcOKmaHDNA_A9ujAgjwSAW8K0Dd3g@mail.gmail.com/

Chuanhong Guo (1):
  dt-bindings: vendor-prefixes: add an entry for WorldSemi

Utsav Balar (3):
  dt-bindings: vendor-prefixes: Add Xinglight
  dt-bindings: leds: Add worldsemi,ws2812b
  leds: rgb: Add driver for SPI driven WorldSemi WS2812B LEDs

 .../bindings/leds/worldsemi,ws2812b.yaml      | 111 +++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |   4 +
 MAINTAINERS                                   |   7 +
 drivers/leds/rgb/Kconfig                      |  12 +
 drivers/leds/rgb/Makefile                     |   1 +
 drivers/leds/rgb/leds-ws2812b.c               | 220 ++++++++++++++++++
 6 files changed, 355 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/worldsemi,ws2812b.yaml
 create mode 100644 drivers/leds/rgb/leds-ws2812b.c


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

