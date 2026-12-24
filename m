Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126010;
	b=vctQRIGhbEnr2qlxed2fHfs1F0NTrsDGIBBCEEa+DDWxWjZbVImE3iYIjeqc6Z/xAuzE
	 gNwevwA5NuSG0r5bGEHGWei5A51cfsCxcSyVfVocj2PenD/U2u+8qDJcvIuF2ctvS6OnI
	 GbVvF3PF/QFJ634Kvvqj14y2lm0mor82Yb1yUkz3UyDZBnv7j4+72Iq8Patux55NtHN+9
	 PzaWTAR6vLh33Df7vFZxbjyszAg8h4TXlwv5hRbZdeV1ejgHylvzV+Yd7fuHOI4OxHImk
	 ck85fi2hSLn4dU0ET9rfT5P1+/GKEMFVbDqwrBNgV4c0LmBZpuksp/BDFQwvjDIcvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m5MZpjboB/n+tJ6QugRb7JcewvCUuMwbd5cWWqC/KkA=;
	b=TrSOmyC/94SFG0QxsiJ3QLcdrugXmbse/Rj/JZcrM4zPg+OOWjuLPW8y2XyfJuHn82FL
	 8+MYm0Vg+Pp9yQF7oUXeWu9fE/RH1GdDo4I0Ir54mLrO6MLnAoDN8R4HXpb55ewCAcpgR
	 yywn9ONob+rdp3bARXYZRT+t0YeMZ1QphPUq70nUIpdAblTVhXqNQv/tIV88BGo7CMmHJ
	 TvQIZjHslTiO8+VWlmCFScMcwjzQJVlcuYrdsHbME1VWqgwUC9K8lDZj2yLoEyEJ+Sol0
	 ZhIJkqQH4m9y6tFzOMCZbmlhxaujOWmcUThRcA6UTm1QxS41wbd0VJHdH0tnx+e5f6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ab6/H5hv";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FEE606A31A
	for <linux-leds@vger.kernel.org>; Thu, 24 Dec 2026 15:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ab6/H5hv
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f262056765so1481728b3a.0
        for <linux-leds@vger.kernel.org>; Thu, 24 Dec 2026 07:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126009; x=1798730809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5MZpjboB/n+tJ6QugRb7JcewvCUuMwbd5cWWqC/KkA=;
        b=ab6/H5hv3slJ8OFRKgOLBaFb15BfKw5rvq7Y60vkQ7G6lNMhpwOv2c4s1JDN0yynyu
         hX1IYhTz0czeYfCyJBd/IgDMcHqbDsblmkPEb7hk/sIQVYWK69MgMfPOZ2/WSP15zDaS
         OapRpiAq1kH2GtqQQRuBEZ8AAH7TDrW3pXugUPwsopVMhhy32mnk8s7QVnKtD0LQdx4Z
         iNeziHxnZj6xWkLC6Zqkdb0JUI2XiYaj4ilSj/bjvwsweQMGzpeaSLktZxuJqq6dS01t
         r92cM4qYuQiLC1IcNbiz20DzxBpCVq2iR94AfyZWijDTGCxWGbeR5SDJ+1WEsCntEJbL
         QG3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126009; x=1798730809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5MZpjboB/n+tJ6QugRb7JcewvCUuMwbd5cWWqC/KkA=;
        b=I0d/OtVeFLGuyTbnbe7zGsnXbMhsVMPR1sAL26gIw1sJ/IoQk9TV5OBVa7pz0rTdtW
         fy9+KX2JYW7z41ODPk8BRjGavrNH6uOM1EHHUompa4X+HuGFVvl89vmEcNky0S7c5z0D
         C5yRtFLNB6TJUpF7c3KDWpxHNv0n869/JNu7U3ACW2Ah4fc4n25etCYpsDVvlNmQMRv8
         l0lAPJ+AtJAFi8YgV9hc+oPHE6KTCFh6gT1fqnac0x0ia0jNYwujtr01RdreqAkineXy
         /e7QwHqR1f+Cg1HCRFTq0HG0PsHuKLlSdEQtuZQu3ctCgMfqKDVZGztVaraQpx8rv8gK
         kH5g==
X-Gm-Message-State: AB4q+uFs17peyt7Q0pHfRbuMMx4BfwwPaXuy2Bm+59enQhzMM98ITsEA
	/xXlaJcS7mWxuoyJjD4CZrR7U3jtcvzhcLpbwaf90juA17YndyEODZMqTMU0Fw==
X-Gm-Gg: AZFdTZeK6NPjbuQwn25IVA4Xxm8DfbCGL8PCB3HHrPr+6NHxQVLy7+wudyT4M5J1hs3
	h8MMvRICafcbesMG+4LgRq79CUiGW2h6XfGeip0Amgwo0fjDTZGD3Escf8t33la4gCAbZ9nu225
	zJXIE/GGOY7oOCyhdW1KmeEqCD1uE9OqA/30qErVWAZaRYQoh4HbUnLZb+8pVb21QEamvje+K04
	gbT3ogF4V8Lhz0LFDi058Ucxw7xrc9kQKC4RQ8yW8VQpTylw52cuBYcBAHFXvrk0BsMqswh3gxx
	YnDJM48RIgvGdVRb9su+cxGnWdCgEc47/rJc+/DAtEjCb/WxLu4rwO9prn4xmBSDL52oloWgP//
	Vec1RXnF1IVH7yu/A9OHitPMogNyKSzh5ty969CM7lJ3exsza4NfLWJp+1+NsrbMWxsY9ASniLE
	CLjqmG26lYNZlYfRYonyCUfrG9PCE57VkwvQXoVU/fzSk8mEslFoSiXtfmJEHzjiJrKz9y3E+Ff
	gMqijNMp00kwqebMl/iw4AUlJcImHKop5VzyZU6mqHiw6UOKetRSF8RAoTBW+K0uoeBI4iIHuU8
	ZVLFmxvtucMQ+BSKSEeaXdRvV30yaZ2AYM/Sg7MaopQw+tX3zXPcTmEFLjZs2g5i1hk=
X-Received: by 2002:a05:6a00:18aa:b0:8e2:dd61:31c4 with SMTP id d2e1a72fcca58-8f274dc8b37mr7064712b3a.29.1798126009338;
        Thu, 24 Dec 2026 07:26:49 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm13313970b3a.7.2026.12.24.07.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:26:49 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] leds: lp55xx: Deassert enable GPIO when chip detection fails
Date: Thu, 24 Dec 2026 22:26:43 +0700
Message-Id: <20261224152643.1647430-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

lp55xx_init_device() asserts the enable GPIO and then calls
lp55xx_detect_device() and lp55xx_post_init_device(). When
lp55xx_post_init_device() fails, the error path calls
lp55xx_deinit_device() to deassert the GPIO. When
lp55xx_detect_device() fails, the code jumps over that call and probe
fails with the enable GPIO still asserted.

Use the same err_post_init label for the detection failure.

Fixes: e3a700d8aae1 ("leds-lp55xx: use lp55xx common init function - detect")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/leds/leds-lp55xx-common.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/leds/leds-lp55xx-common.c b/drivers/leds/leds-lp55xx-common.c
index 31a97b2d5206..502018c5f8b1 100644
--- a/drivers/leds/leds-lp55xx-common.c
+++ b/drivers/leds/leds-lp55xx-common.c
@@ -1029,7 +1029,7 @@ static int lp55xx_init_device(struct lp55xx_chip *chip)
 	ret = lp55xx_detect_device(chip);
 	if (ret) {
 		dev_err(dev, "device detection err: %d\n", ret);
-		goto err;
+		goto err_post_init;
 	}
 
 	/* chip specific initialization */
@@ -1043,7 +1043,6 @@ static int lp55xx_init_device(struct lp55xx_chip *chip)
 
 err_post_init:
 	lp55xx_deinit_device(chip);
-err:
 	return ret;
 }
 
-- 
2.25.1

