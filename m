Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273163;
	b=3HkG3p6c0viUe5tVEkv4ImLSUc0K2vkWg9a8cYvlQpD5/ZGPXLkyfKgr3SVHwCboU/Bu
	 2ZuHfA4tOad/tkELYRbLaDNmZL/cLbn2yQjbm9Zz7GRf6pp6F7BeAtNlRkjWHeZqF3/0d
	 WjnK4pXsvd13C9Hx9QTIaEaXiE0dK//O3RXxpJmsiRkJZ1uBpTWl/P8J96qPA+MmySDi8
	 5FRISqBXdY31R1/ei7yP8FuE9NIq/IyL3EmXhogLob9N//aBPLQvSAbX4gYhnTE+Zm2Wu
	 aJQ0Z+CYE7Z7J92d7DfNgW2LsP47mvlJcfWBKGZnt/Wr/rHG2iQ2Y/uPmWgdB3cwnBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TtQWPr/7IgUuO55GiqyBiYrSNIhWsU17msoe1zfN34g=;
	b=zlMP/kAVrXRetXNy2yTzRgR+iOJ957O+wCvLidYONhou679mt8IFIhE/sBKGLUm4MBiC
	 vU3bvB4t6RJGX2Eqm2fFhBONfI8UJPNDVd3+SaMM7ebfIo0J/k80fSREIWPEgs2XHQvIl
	 MlWCpuuYoHk2kQgutW7djS5SBujq3D/hmyFoobiPYuQeTzIGBLOFqgqvs2v38uupi6Ffv
	 3qW+WtaW0hI1+NM+4Y8Rn7g5B1+TW983pazyul8XbTBvpjWru7iNUrhXJPm7T5d1kja6n
	 buzk5f6G3WneXEdkjlBv34huFPZvlyETvM1Pls9qeMnNZRBoXbhAk6+lxpqVRtij9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqE00RxM;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127E0606A326
	for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 08:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127E0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqE00RxM
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so5126511eec.0
        for <linux-leds@vger.kernel.org>; Sat, 26 Dec 2026 00:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273162; x=1798877962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtQWPr/7IgUuO55GiqyBiYrSNIhWsU17msoe1zfN34g=;
        b=tqE00RxMGv5v8Zd6rpg+qB3qgN51LOYh2oONGWBU+xxlW6+v3EbsmD7NkEEwkBrquZ
         NoduOjLmfmcVb/91EVC2WUk14NgAfZOdjsW5PN9oPkKzfoJTYZ+qMBeogPau97qOqjw3
         08EORXoTGTc0Vczby83mVR55LVVG7MVaT8TJ4k/bfFomBUCTIY34KROv6PSvy0l+ZotI
         z69fUU7PVP13gGaEuLqTnW4TB8oOMtCXDXKZqz+MikdTkB8zhsdwvs954+Wh0EPLUMr7
         kKv7TL22sO3T519zQPZVTEte90hyfe162HDY4rs1/t5I8HX70ugm84sOB9/48FC5hXOu
         PmEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273162; x=1798877962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtQWPr/7IgUuO55GiqyBiYrSNIhWsU17msoe1zfN34g=;
        b=pxfF8e1F6QVnmpKr/lUyqnkNHqS6tc7ZO3EyFsWzmRri7yQGCkZy8pAHdRP1w2m7fD
         ce3IYdWlGL1w9BcyMcUVv+xhTDCMXxdqMWUQZigSOmSJ/vP1bzd18csrVws6nSHYxdbE
         gLHcgmLFQ9ra2DRkGnSDkOVBzhfywEhL5pQCtzDts7I2OkB0G4Gm4RhUVaBsPmHD8bg+
         fzUrsSJFudjqTqOdK3siP+HcFLG99BNqXc4JvgULqnS4FF5Ztj+/YyUMxV3tJuUvOZQ7
         INYOftxSe8UdMu32qKr58EueNQshoqil2HmGTZpCLRrQ37AC0Pa6zm5sm6oY7lEoVr76
         buTA==
X-Forwarded-Encrypted: i=1; AL+hErHpGBY0fdDBwZEvKW5Cou/2wnL1eu4BGe4P/Izkg/H/aFBdoD+XyrLglNfjGdQCiPMOIMFalhChT4gx@vger.kernel.org
X-Gm-Message-State: AB4q+uEkaXjat63+qWXzT4y+L2iSEJZMc/qUDdnALLXEwfFQVKte9Vvm
	phYLrp/3ZWlYsO4TomzK75WBns8ajTb8zmmehtUt07BXQnwM7gpfKWSgjRRWwDxazmI=
X-Gm-Gg: AZFdTZfwJJ1b5j+trvPoxfqEKcziot0vLDLOACi23EbhmC5n3n33hPlpTe7oTwLMREU
	dXtBB308dUgRlqp9oGslSvyReFllzm8ocNqHQ7DVAs1jVi5fSYINAIk/0heJA2qcl86k3SaSpwF
	cFUkH2Nwv2i7InyoFU7jgdMZ3PiDHko81HEN2kCYHuG+2x7Bl+YkFZTNFFIweV1zNsTszIH5G4+
	yjM+fZSunG5/x1FDoURM5Hv87csvTwaO8DvIMjDYMbPWLjWg0B9a1kK8MdOAq+XnYpkrqm5JJWd
	kGfdRcpfVklBeTrlWqhuoS6ia0tYAOjP3rex7YkG4hTOnmW68r3wmkqG4mNem3kJdmNnABMok9m
	MKZpByGvjnldp+bHUMFIJE0iKbcTI78L4snpzdD6b4UZxP8ZiJNzqDKGBY/WUPADOF0ZuNv8KJH
	FvQatmTk6IqUa8Y0lkwoFwOvFz6tID9O9ueDkopSVBWqAhuIrdM0zLn/YiN1mMHdV/Jhc+LBRvm
	UY2BbQIH1PKzMZKCKJZZe6orIdqepY9ejhkbx8fuA//98N5b7HY29FvscHcYxlr1dPURFnJugKb
	pBbJT3oYcRAyKt3c8ZKhpnknC5VbzI65AmhVPorzhngzwYznZIHQS86G376JBMBEPMk8f7Sjyb3
	XWx0puF+1RpLtnw==
X-Received: by 2002:a05:7300:f691:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38b278cf5bemr21698990eec.9.1798273162048;
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
Received: from sjc-ads-21934.cisco.com ([128.107.241.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm32691007eec.25.2026.12.26.00.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:21 -0800 (PST)
From: Pramod Maurya <pramod.nexgen@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	linux-leds@vger.kernel.org
Subject: [PATCH] leds: TODO: Remove completed RGB identifier proposal
Date: Sat, 26 Dec 2026 00:18:51 -0800
Message-ID: <20261226081851.1896067-1-pramod.nexgen@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Commit 54212f5a1ba3 ("leds: add RGB color option, as that is different
from multicolor.") added the RGB color identifier and its name mapping.

Remove the completed proposal and its urgency note, while retaining the
broader RGB color-control and full-color trigger goals.

Signed-off-by: Pramod Maurya <pramod.nexgen@gmail.com>
---
 drivers/leds/TODO | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/leds/TODO b/drivers/leds/TODO
index bfa60fa1d812..30feee376a4e 100644
--- a/drivers/leds/TODO
+++ b/drivers/leds/TODO
@@ -41,12 +41,6 @@ about LED color.  In particular, there's no way to make LED "white".
 Userspace is interested in knowing "this LED can produce arbitrary
 color", which not all multicolor LEDs can.
 
-	Proposal: let's add "rgb" to led_colors in drivers/leds/led-core.c,
-	add corresponding device tree defines, and use that, instead of
-	multicolor for RGB LEDs.
-
-	We really need to do that now; "white" stuff can wait.
-
 RGB LEDs are quite common, and it would be good to be able to turn LED
 white and to turn it into any arbitrary color. It is essential that
 userspace is able to set arbitrary colors, and it might be good to
-- 
2.43.7

