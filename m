Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676000;
	b=tGMcbrac8xMZGMtJQR/+CkUAF+3PesO+CgDG75gSBAw46laNuaWbmr9CzUJsYnr9eXRS
	 zpOnVFWJLfcl9M/SvUNNL9lQ9DdDPUZ4J2nWRtgvzS5aeOGo/d/rOk8NTEovZi44DVHOG
	 fpnm1AvXl688zNTyJboxZkXodK1bqfWaV9VIMFQvyjyJcdthUDDKmLafTiGl+ZSubYmxK
	 aENUOq0xGeLvcY7g5cpy/q5MK7rrQ6T8ANKlbMiF88ZOvUxSrNcmUAWo2Hk9BuVpefGP4
	 SZcou4/oJ8jScvToxGa/PgO9E4S6A8l67/zHn8KysFDv4LsYkliW9NrV48ge79y9AyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g2aivbR3TuVnN/nVThCGQzBH+K0H3Obu5LNjS6DncvU=;
	b=fee+XOgZGD7AW/pxYmN5zFRSl7YQCROmNviBhQJlhGjajKzMupZwfWF8EjsvSP+RG8w8
	 Y5NdTG9bnkxWwPZxClrmdCynS/UjouWMiBC1TNCMjCFIazCIZ0whKXWQUjbZsQjwmlC6A
	 hpHPdArVGTf0yXHofB9gdJAmSdQWGM6F08lkuobzS97pY82mWz69l/8PmTDPkBzXVa6Qe
	 mUju2fsvj6nFNPPEtvj1EWd3gG8ujY/Qs/8pSiCVS4nRuJm7gfJwE//QaNkIHuKBn7yxc
	 phteV4cgLE0iJtuTBrOMeAuhuiRJ3oyezW6RI6JvzEp2P1Gbsg53IjkWQkPUCAY8ZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZRevqPX;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CDD606A331
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CDD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZRevqPX
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so2112094a12.1
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675999; x=1798280799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2aivbR3TuVnN/nVThCGQzBH+K0H3Obu5LNjS6DncvU=;
        b=ZZRevqPXVewZTxPMFU/fs860Kyw8dbaLgBqMUhpGZjQrcOJgKltinUrS5XBDFtX7Wb
         8viXP93CjKTXK3Hqtv0A5fvE7YIFN2OXn/HR8G4guejhyMxa2iyprE9MZcOuekkdHO80
         tAdOP+m++MzCJDHrpjuzYeP173HNJ7xUoQy/E0j94+jc5DJoyDrGG7nJPCHUDrW48rn3
         /z0P0aMzkZYTe+wsLyXtJT4UWarpNdgkCtjO1wmbR0xHXe0T8VPaE4QVPmO38MYt/38o
         ijEda30Ael8IOt7/Ih80mO01cGnRRang0yDgSsqsH471br5/jd3Ogi+GLvp7k44tdplb
         YWqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675999; x=1798280799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2aivbR3TuVnN/nVThCGQzBH+K0H3Obu5LNjS6DncvU=;
        b=EcTE2+f03iBuipKCfMY1e3MuDE8gMyR3UqC8CDrm8R+5G+uBOLftSVAy6N00uXA1Ek
         91fc7BS0sV9h5Aua0rfymqUbphT/nyLec0sxOV29Vr4pwHwlgfz7xSKTOTVfpDYzU9td
         GuBp7B8KIk8Ot5thRLMgXBdxtT8nfT+IUWaO9wUqhAG67AO2+gWgEhu8OxNmrmJ6RY0k
         4LmIxGjxtydOWutzu6rEbH1ijWc7GpjfyF6j8/i5M5cHRUnpto2qy3d3cv2hmE3yt/Eu
         HZTtbHzYMUMgj4J7n/BDI2RgKr83ltSnN2JcTKray4K7+AjJfN25OkTcJ3EWdAIGsGNp
         ZIsA==
X-Gm-Message-State: AB4q+uFsvi8u1vu/ouSSfKom6iGRelRA8RIGHSOF4DmsmBuuLS2Eqmi5
	bnG5n1IA7w8vmhSM5NPG8oDd+WR8q1ks+U2ssThZRC+mSPaKjW1dU7bg
X-Gm-Gg: AZFdTZcJHllN5FS/GqVSig8jNB2io3yHPLXJSSWlIjc/oF4/ARZA2cIhKR/iai7yXnR
	LtjZ9NvmTGHejSl7d/kD4jlTU9HM8VRJi4dy0Oi6zL4K3A2bz/So2vwepnuTlbr0JBJsp53Jz5a
	xTovq1YN2u+ipyIiQPIEXDNLyUA2yhyymYz3NdeeInTypwUkTn7/0rDX/mzjRS3fD6jb02gwpBy
	hmYFHLYTbQ0l5s6NRIz/XjTQUgu5A/I7wIq2+qydiEC/dCEBnMhhd0YLk2f3s/0g5Q3e7Ojhzar
	TBEd0NUbGU9r0xswVmiLFLPbOaquedhvkMH3GdfgmFTLGbe0yXd5m/vAul5PYL94j/6K3zIm42o
	upVgQAJCKlykErVWGsrVLuEIgo8lBX1qxQlAkHbbsxa7eUmJkNG1LHYb14GgQWe9kTqCJURq9Mj
	2ugh13YWl+NIYG6Lq8luzc21bxmBlYczhaJgvV/RC6o2kPcZ/ZsHLaO7x8MxCZ55KCZrsaE80ib
	AYX4GGkPEDxH3j8GLV5x/IiizR0ts58QGuhlxVHC9xQL+6V7B79FOabburtnjfK/LS9PDYs2nkB
	qOMm0MTIidj6PzrB7En/+ArwplKLMpM+TwTPhJyYWii8igMyEk/ys6W82c7pFB2+3eh2Kd44bOv
	XxpI8MKl1VxVUDJtoB1tX+uvDQSDxkv7w4DdjUARbsNVk5YQY25O3XcAP4tCA4c5ngLLhMKZX9/
	k=
X-Received: by 2002:a17:90a:e184:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b9b65411fdmr906818a91.5.1797675999293;
        Sat, 19 Dec 2026 02:26:39 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:38 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 0/4] leds: is31fl32xx: Fix chip definitions and initialization ordering
Date: Sat, 19 Dec 2026 18:26:28 +0800
Message-ID: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

This series fixes two chip definition issues and two initialization
ordering issues in the IS31FL32xx driver:

- Fix missing brightness_steps in is31fl3236_cdef.
- Fix output_frequency_setting_reg initialization in is31fl3293_cdef.
- Move PWM frequency setting into init_regs() to avoid it being
  overwritten by the hardware reset.
- Register LED devices after hardware initialization.

Changes in v2:
- Add patches fixing PWM frequency and LED registration ordering.
- Link to v1: https://lore.kernel.org/linux-leds/CADOC9A8CYzusAAOkWO0PihNjsDRChDq_8G7D8QuBs6jk2_QU7g@mail.gmail.com/

This series is a reorganization of the earlier series [1], split out to
include only the driver changes for easier review and merging.

[1] https://lore.kernel.org/linux-leds/20260607152002.446617-1-jerrysteve1101@gmail.com/

Jun Yan (4):
  leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
  leds: is31fl32xx: Fix undefined register write on is31fl3293 with
    22khz-pwm
  leds: is31fl32xx: Move pwm frequency setting to init_regs()
  leds: is31fl32xx: Register LED devices after hardware initialization

 drivers/leds/leds-is31fl32xx.c | 54 +++++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 17 deletions(-)

-- 
2.56.1

