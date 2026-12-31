Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698691;
	b=tBPLcM2PxOTJ49yoGe7vegc50IuULIw3Jix1atLdTGWt/RJTJusf10mzk+AWROEdMCAF
	 A5j3e3ZxMFBtMX2ICagr5i1/2H1MrdmNIxRxX3NXk/7G2CAZb12HstUJbS3xcDUIDlIxV
	 WAVrTwh7M/Nha4G7OCW3Ht/kv56B0pXviun6e9O7N1uDSM0HXIbyoitXJVIHOEFgO53Pa
	 LgnL2WPl4Rc5j/x+0PyyUQoG7uBaejghPN81zpMXNh963p+FC0ryXSnNuRy064VI0Zf/5
	 BYho4NFFLf1odCU9f4CkX+lUSJltIFH5I7hAAy2DCwtDv7UbVWGLi0+FftasHsZgdzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QJGMP/U0cU9ggWGyraXO4bqqBbEmKcaKcc+5a3vdEC4=;
	b=JV8TusVQG99BsUrZUs/a/J6Y1orE8CJEUAB3EaUdoDbv86kwRelHEN0bz2KEq/ayji4v
	 wdroDzwA3mKDLCjOwyqWSTklIMSX+xJxDG32YZWWqngVacGfjoB8JencfBOGya9hqRMps
	 hB7BGGDGXC5G7VIbm14RCJfd2qU4MQHzGsyrpB2MJAGG00eBAQG1hWxh1SpvUC59IFTrl
	 q04NOT2q+Gfd5Nzb2ftiJPL2uAErRpvn6IFKrTDy0AUKYDHrwvSQTWtFdsy+8+m6q4e1q
	 rSbonUgMWlmDFbilMmHGsiHrHC+Qn3rUPwBe/ceRBaacOh1EEv0lUrfHZWia0SsXU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL8yqe3X;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F82606A31F
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 06:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL8yqe3X
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso2746101a12.3
        for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 22:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698690; x=1799303490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QJGMP/U0cU9ggWGyraXO4bqqBbEmKcaKcc+5a3vdEC4=;
        b=YL8yqe3XfYjfsOOsqcsWYiRB3P2tHfo2XkpIPAoe5UvYmHEi/crn5Kz6hm7vRjFOnn
         xR52MaFT6jvM9SlRLz41bKO7Mg6gTv01azaq05DO7Li+VuVKc6+QQZ6vqS5i2dK53RKL
         bZzCRMJGzDyBByDZA6/RutkW8d41zB7o0R1LpqMVeTIGsqLMoLuJ6jWtjq109FqNeukQ
         MYKanGRu+8+sbEJuKKCrwcW8JSpWIDQ3ivT0n5lz5qjKLsraYJtj7JSFWQTA5IwJgc2v
         dAcWkw0dIgrAlnQIMyAlIwHBy3U2PUOILRnTOBMI7VsFDAu/caKEvswEHwePcNOB/2Zi
         bfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698690; x=1799303490;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QJGMP/U0cU9ggWGyraXO4bqqBbEmKcaKcc+5a3vdEC4=;
        b=jPucviTyUWp+TKFQgmCeGYhQup2l1e8kwP3LVCmjXCIHgSYSGjwXMo9zSFMavMCmk1
         Y3v1N9q9Cb4FYZYT5wLcz9/2y/ryzccrZEUFv1GuYJdF6kEy6e5igL8GIxN+MzdrD/yr
         sE/5mQtasQZh8nLIGIplwF7xo6cwsz48IEoovHfVDcmsdrq4jwz6yLB1H3V6A0wo7RHO
         1TaWU3CH5jSmWYRMdA5EBWRa1YCfMIGcGa4Nezn5sOMifljQcADa7wVGLx8iVUW0ekK3
         Nd1rPqlBwHhQ6mYd/Uxx/IF0kyVxBAgkWMDzhSaXm/YohSgrUBO+YJbjK1dBGXVEErav
         uOXw==
X-Forwarded-Encrypted: i=1; AL+hErFm5bHZvBXD2aNADEV/kBVo+XT2bGM3fbhR7zdyhYT4VDGv7b7VITrjbSbwkutmyFwoOJhBVH6vwvxe@vger.kernel.org
X-Gm-Message-State: AB4q+uH/+weL9dLqEjsIdFqgGzL+B9DxOm2Yc6tyHTE1Z/yRXnH/6vbC
	6mHBLhM50Zmii7WCyFbxAivNSALay4tWqiYzg0irsg81ZPEmN4wC0ihmwIorG5mrcHHI55tH
X-Gm-Gg: AZFdTZc/rejIpHzITAU6LltpOXeveWJ2cVmlrI5JYlR+eLizpPv0F04lg/iZ25zvBn+
	jUuy3O2jMH3xyCwkohepWUkewn3IVEcANl9bbvOIvus8pgGn8wyhV0SwC9d2D3ZcOKwN+KbhWP/
	HFeRKtwUn+RHFbRsJjsVd0K7S/pi+L1+yTmMvDSt3KJwQ0m2zfSsLhIIY/5YZbdfSr80ZpUigHJ
	k9jIYNGhjTiBmSJvVspomO+RYUODnumcH7a8eznCKhahP0GJR4lpSZOqzx9sl4ujFwywtjs0ivM
	uLK7JUWnQWWClgIFT4Ofof9HwcKG5QjFuQymmmlCA80eXrOS/vyX5ymx3j+hImzUhHY+AC0ijxi
	05VgjXFL9DwkzACwQxsKSqHqd3PyqpPq5iCPzKkmPPUT8BabBCVxMJ+Q7FzWRyD7HsOEMXbQic/
	f37M7+2js5JFu7I4AG16LBflGYM5jZzX4aZQys59Ic1jgiiWCxUC2mVnrBp6IMiyWI0ksmz4mHP
	OzSMblf5C3/S9d7cwTIwGmDYUIIgj07Y33ef1mrB5xDMyCK0JUfrYjI+IwLIsZi+1VDmal6svcz
	NDiyJ50EO16KUggCaCZDiUC57WWSekt6fSN5pRHJVFtKyz1/dBgdLU9hVNXtkLTbw19EPslwHby
	UkEFqrYCJy9cvlCMHRTn3fMozAj6+aETf1s4G6pxlerWf9x6t9uZnJBHnSnnOp4mPPjPeiDsx1m
	hN
X-Received: by 2002:a17:90a:d353:b0:3bb:e9f4:c9c3 with SMTP id 98e67ed59e1d1-3bbe9f4cbffmr15098981a91.54.1798698690355;
        Wed, 30 Dec 2026 22:31:30 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm39419440a91.2.2026.12.30.22.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:31:30 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	linux-leds@vger.kernel.org
Subject: [PATCH 0/2] leds: rgb: Fix KTD202x colors and Qualcomm LPG blink timing
Date: Thu, 31 Dec 2026 15:30:30 +0900
Message-ID: <20261231063032.847-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

These independent fixes address two visible changes when switching
an LED to hardware blinking.

Patch 1 keeps zero-brightness components off on KTD202x devices.
The regression test switches from white to red and then starts
blinking. Patch 2 keeps Qualcomm LPG timing calculations wide enough
for multi-second blink periods and uses the selected PWM resolution
when reporting the delays.

I tested both drivers with local KUnit tests using memory-backed
registers in QEMU on x86_64 and i386. I also cross-compiled the
drivers for ARM64 and built the Aquaris X5 and DragonBoard 845c
device trees. I have no hardware results.

Coevon helped trace the blink paths and flagged the narrow period.
Codex assisted with the fixes, tests and descriptions.

Carson White (2):
  leds: rgb: ktd202x: Keep dark components off when changing blink mode
  leds: rgb: qcom-lpg: Keep long blink periods in 64 bits

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
