Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319893;
	b=JFvCDJ5CyWi39jsmKKJAOCctnS8kNARf0rx5xDVYfPvG77u201TyT0i2VdJJr4dxp24T
	 h/lusq2xoPmm7z08GAQb+rgAK2vgZPYL0G5zwixp7c6QFeM9mNt95a7e2Cw/nZtw5uTU5
	 emm12qdR5C1OcHvInEai8EOQf8jYAgHOkzeAivh8N8uP0CDMKCz+dnpFyQ/kFaitYXlG8
	 EdgA6OEBriB5kOp6bU+pjnwjMjRdATKMOzFkq+ON40CX0yA5m+eteCK1mPgO2JyEn75P3
	 7W9ueUJilo78ST05Zh3D4mMvOSiclkxuD6I7TQdbsYQVZFYBN352X06Du0+6nFv6LiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kFkvuNjHfpusRCfO52M1GcPZnjXdm/zjr4AUzflTrlo=;
	b=YxruZiaYk1PKHiveqeNjIQ8QGTS2G8jzxCWFbQqX4yiTq7Y9SvnVlm5mhl66RX+Vy0yA
	 Gfs7T6TrxPe53u3hu8FEIJCUuGSrHgPZxAVXKe5hGxvQgKBqpzSlS5yBr0ZfjcTuo1zVQ
	 BSueMsjru+S7cFFlDawlvvkD/ryhaUtVR/Z/JZDoQQa+T60q57MO9Y5c2EcRDdztZ4LWE
	 W9IkUfcR3bGZkWiNjDmDAkq5bieMewcaZjPg2UfIfR6BKLL0zK5iBEGd+1OK3imaLnpJf
	 zkOQ5zd40Undi/Ji/wm+mpDLFu3y0BiaMB7EaocsygvOeEakUDeZ7UvldGj4YibXPlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCRJwv+J;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56B1606A31F
	for <linux-leds@vger.kernel.org>; Tue, 15 Dec 2026 07:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCRJwv+J
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389abda70cbso675857eec.0
        for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 23:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319892; x=1797924692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kFkvuNjHfpusRCfO52M1GcPZnjXdm/zjr4AUzflTrlo=;
        b=pCRJwv+JEKtEKSy0mgSRWNq/GNTIHy21vhmPO7EYxD/iEW+XtXOkw4Y1rUJdiMJjxi
         E3pqubNBL1N0CfJbPs6UCnfZhON+ZZWI4cscLrCcYETudoR3q922ATo3WgS8mnhAaZQ4
         lqRXOyM2NjAOT3MklKM8eKZWUOrFt0po2mdED+Ism64yZiccIS0Kmffym1hxrttZtLPe
         37PC/kaJwoS7ss0IRh21SXS5WEmaR2IZoa+BsT0IMPoeVkav82NgNZxvo5AdJPqIYWVx
         cjdUsZat5RSQq6Wvq+A3T5oVbHrrIVGCXelJMzXDu4Ut4yhqviwU2iHz8CR0j1SnKgr9
         0gkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319892; x=1797924692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kFkvuNjHfpusRCfO52M1GcPZnjXdm/zjr4AUzflTrlo=;
        b=eDEdsTHddVz5T8zrfngDpsKkD3M6oxWxdTSuMAaYbgyP7CNAClSUdCVrDdyTZMAjEa
         Zxt42GZRQjfPAARTLjics8tUDFGsW7By1mPK1/x9Z6VPmBBZi0PPuWZCBOIoiMLOF9Vi
         IddQ3MTbJ3jIZs6/tIN2/NpMVKGNTPGYcCfEZ7/G+gFkTSI8noPSAjETdz7/3Tg0j2EY
         Fr9KTMqY64DFppo3fKDRhzIQjzoCXmw6sfQACydQTzNDmmFRuJifjMmq/J5b9OQFVifm
         SQkozmwMP8i0lzUi7HhDCjXCcHFN232Qgh8BILd9RIe2ti2o/6PEXT2nLMBzXyYHJJR/
         22Xw==
X-Gm-Message-State: APuU4Z+FejQjndtefO9PUrvaSXONgFpM/MgHr1kr8dVQJK6xlV/G9mNX
	dKygJVotrbcx4eIrplYl/+naSSbAocBXHMlgjikQCJTJGDNaG87VqzKW
X-Gm-Gg: AZFdTZehKD4VzlM+Eg1DZ5ISUjI60OiiKz/z5LcWCuULfyvpJSScmvefr/ockj477se
	BCFYcUnDulHQs+MW8YtB0R1RUOt89lEQfdB1J5kingAJQqEyFphZikjsSLcCQR2ddOi3IvxVmyH
	pwmsLTyind4fvuPVQCsaAlhEEVc9VOU0f8KGK0o2S0a6Cvcw7vk2tiqGwkVXrvlOZNgBnD052DI
	Z8yPn8SGar1yDhEEsvF/I3rYSAHuciLF3BfWIrnaDTLaVfR2LcQHDLpcgQuk+bOgeE4yQ3OJKEg
	UWOPIRE5Thi95O2tcQ/Hm502ozc1n29su8vbMCcRVQrhI4J4yZ+cEEfolhr68sKAnk/3F1tgS9d
	fovrA1RrNOJbITknQ3t0JM65GUg2jmn8zUYtBonUOFyzU7o0A3c0POk0pNe6364DyAbCoqETqKv
	c73B0QCm9yyHZEuo3roHswVKZ5Xqhr43jVWf190LbsB/0d1e2UaEuCu6Mf0fmaIKkZvwIygH1Ds
	MH2aOOOkdUK8/25JnQd2MvHxn6yaG3nJLV2gQMZqz1vbUqgsPBZGB+pPzzqcqyoFWxlQ20U6QgD
	qYLpdqWUwWfsCjAIpg/ugYzRQNz/xKijvco4C//4blOuvpX4uO/9f5kczyhMxuzyekEn3Y7Y5DO
	U5g==
X-Received: by 2002:a05:7300:542:b0:389:9758:295f with SMTP id 5a478bee46e88-38a40b4e207mr1834895eec.29.1797319891809;
        Mon, 14 Dec 2026 23:31:31 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/2] leds: is31fl32xx: Fix chipdef entries for is31fl3236 and is31fl3293
Date: Tue, 15 Dec 2026 15:31:19 +0800
Message-ID: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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

Fix two issues in the is31fl32xx chip definitions:

- is31fl3236_cdef is missing brightness_steps, leaving max_brightness at
  -1 and skipping the PWM register write.
- is31fl3293_cdef leaves output_frequency_setting_reg uninitialized, so
  issi,22khz-pwm writes to undefined register 0x00.

Jun Yan (2):
  leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
  leds: is31fl32xx: Fix undefined register write on is31fl3293 with
    22khz-pwm

 drivers/leds/leds-is31fl32xx.c | 3 +++
 1 file changed, 3 insertions(+)

