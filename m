Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698722;
	b=BhNaRk6L8ah2HDM+gPdaYRYIgNVbuLfZYwcWkDeiodQYMQHX0kFrX9e64uvR/HNo/7oa
	 xBROKjm56Did5xRJFv/T2R7J0MiMz8HWqV2h7JSUmvBy2lLdDpXdjt0iPM8jMSmrubmAN
	 oeFEFgMYy4wMc/eBaRC6pnZvQEUke3fVgEHLlR7QAQLo9nXR1dbnkTcAL7ieTOpeFPqZz
	 lMuyHzQPXrd1u3VaPpNKtf4RBBpQ8VK2F67jTX8VLhNhFwTQNyLvAR8rC0nX8Xuf6G9+/
	 ajCVA3cJnHLuiUd2yBAfCPcG7//hMsHE5d3F0nC4cCSBbVwTBAZ77tsi8VoZFit5vDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oj0dZQtxGC/3v7QFMYm2tX62ld4SGZYCAMZS8+iJTLk=;
	b=hsj0QD5qyS2EHnFW7L2vSW0yJYGiYW+JmZIwjyVirK5oAScl7wqCQcZjIzozCuIzC7Qy
	 QjqIusQsw7KbryGyaqAYtFgz7cReO2RJ6XwyFFE0mK9GWqvCnC6qL4SXBb2X1pDy8eKDA
	 g2+1Uq5CWC3ln8YzLVFFQU/a3WNCQTpe7HN43sYmuzDhGgrKMWxOeaJO1xKGpicg0mXSr
	 so3nHzRRRYVvUzrbFNFpszJ/SHgYl19Im9huB30cB/jZjdvh//0tre+MScark9bn6ViC5
	 l3xLYO0YOCyWl78A/owPfLirLk6v8PX/Vagh5Yt2O33UhcMf3JNlDfcPMyqGLdj7iiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFcy8Sox;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E3606A31F
	for <linux-leds@vger.kernel.org>; Thu, 31 Dec 2026 06:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E00E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFcy8Sox
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so4399307a12.1
        for <linux-leds@vger.kernel.org>; Wed, 30 Dec 2026 22:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698721; x=1799303521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oj0dZQtxGC/3v7QFMYm2tX62ld4SGZYCAMZS8+iJTLk=;
        b=JFcy8SoxjOk+95osokFJkPUPZeAkrrA6pQXtOElahnD2oUzKHdkYgED7mVk5np/bBA
         vZz9UdmPsJcyNNjFwj3kc6Jzj2gQJEFX73jWYJqopUMyrGBhelIBX5UOl9fXPYQvXFlp
         Fdflax+OUgKsWusAeK3VQB8mebUsZNQZayzPj+iF234r5RzrGMQd57D0zxyrCoNlCAjB
         8K7980mzI6cPDRiVNZyD3M/783zhyZlmuFIW0cQyv5j1A2xSlsJLfFs5CoHkDlvJQ7Sx
         1DSh2qDyXQvHEJMp0dcj2yKqbP07zDoORBb7WTSZ9T+ZYopcqm1U0LFGCtWHnwQUEgu9
         uXZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698721; x=1799303521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oj0dZQtxGC/3v7QFMYm2tX62ld4SGZYCAMZS8+iJTLk=;
        b=Lbn/TJAEOgG9G4sZU/2pZ8jw72zzINZEUCqSQYXU9qmnvTo0KFZIAFfU1K3NVGlZsp
         CwXPsCDdaOmsEh/oZBNFsBSPQAT7aKZ1qF8vwdH7ggp/YNWyMBEXjvHl/B5zwIvaZ1Y4
         18aQqxrNILK/xBNcvgbYh7VxtL0paL/RJFMRrwQqh8tReeL0VQcQhsTLeFHC2+BGr40T
         BzQ3CxEpQzk6pch7uSSbrAW0aB4oksOGnckfGxT/GDRdPtm9zFT7JRdUKkXS5lS1agNa
         rtsAV83PqsWcqhHwUwdEfZwlMlMdiS7OVcLTXv2xUk04uJQmxJfzFZJpxFoEl7gRFctu
         Xk9w==
X-Forwarded-Encrypted: i=1; AL+hErG5WmhygrioDSkJpEgwR3rbhJ8wUXrvYK2XOWNL13aE03FYvDtICu/APH32VrCU/8BpjMTyFTcQ0n16@vger.kernel.org
X-Gm-Message-State: AB4q+uFjOyD1NAQrCxcaX8G7rzyLh9x2aZS6bidZB5j7L+obd1kabMbS
	KbJhFpzz/mBIoRapVlfGQ4u4rZkIyVTpV3Toda1X8+Dfv08uW7tSCGjW
X-Gm-Gg: AZFdTZfvZaCfn0K0Toc4ThUDZJE02qKZAt2vtqtw4FU/TxKSFp4izAaSjmngX+5en/M
	FaGsXsSHSsqNL9jHy52c1iwBJ/cSH5pdO2Vtlo176H1mQfQt+GVyaWYMTWg7PJ0lqNkom937pBh
	6VTK28wn+7GdLrVbl+wXL5WSI/gs+6rbozG65mXDk2ZD2zzMysvy2YCeymGqlt9m1UuxR8ON28l
	jKJ6rQifxQSA/7AnCZuZwN+Lmq0POs+/D3HmumAApovKFpjRoTs1vHVI17dCOB4gE1qDqalx0Z9
	Rc4j7u20uFjvW7V3EFadLeCW1TyEkKRwnTEdYl8nY1GX+UAlyd+Z8Jgn7wTD+LkegV0WvUvyPov
	E3vk6F19asGA7XbYXmzTZ98UjlQit9nrtwRRv56C+45gl1nxAKaBnHRjsj30oWPYbyi9Gca4cT/
	JvPIqZ10zt28Qxcaz+tc0WGRukCdXmVQjHEABKkYIH5HupYG9bQUsfsXgelHisqpdeP9enk7Rl5
	v4QEibCAJH/WhlLYgwTYJk2aV9ZihFlP0B0ogCVoDxAOd+VfAHI42dcgx/7WU63Fb85GNA7D0dj
	lpur4+BDhABICrsrhGjqiElYUCIWiazeARGrl5kw0EJITR44UALfXdBq7nuqaFwUhvnPkDmzdiN
	pkiS6yBcL6rvP99D2pjleL7q38tSh+SjL7woUiHGXSb/3t1ly8BeC3U4QFCf3wU5mCXkL9zCh2Z
	0=
X-Received: by 2002:a17:90b:3fc3:b0:3bb:96fe:f0c6 with SMTP id 98e67ed59e1d1-3bbbb479eb0mr18794487a91.36.1798698721029;
        Wed, 30 Dec 2026 22:32:01 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm39419440a91.2.2026.12.30.22.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:32:00 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	linux-leds@vger.kernel.org
Subject: [PATCH 1/2] leds: rgb: ktd202x: Keep dark components off when changing blink mode
Date: Thu, 31 Dec 2026 15:30:31 +0900
Message-ID: <20261231063032.847-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231063032.847-1-carsonwhite060@gmail.com>
References: <20261231063032.847-1-carsonwhite060@gmail.com>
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

The brightness path disables zero-brightness components but keeps
their old current settings. The blink path then enables every
component, so a red LED can start blinking white if green and blue
were previously on. Switching back to steady mode has the same
problem.

Keep all components in the update mask, but set the ON or PWM bits
only for components with nonzero brightness. Initialize brightness
in the temporary single-channel descriptor as well.

Fixes: 0ebdb7210943 ("leds: Add ktd202x driver")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Replayed the three-channel configuration used by the BQ Aquaris X5.
The red blink control byte changed from 0x2a to 0x02. Also tested
steady mode and single-channel blinking.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/leds/rgb/leds-ktd202x.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/leds/rgb/leds-ktd202x.c b/drivers/leds/rgb/leds-ktd202x.c
index f1822281c..31ac9f881 100644
--- a/drivers/leds/rgb/leds-ktd202x.c
+++ b/drivers/leds/rgb/leds-ktd202x.c
@@ -282,6 +282,9 @@ static int ktd202x_blink_set(struct ktd202x_led *led, unsigned long *delay_on,
 		int channel = subleds[i].channel;
 
 		ctrl_mask |= KTD202X_CHANNEL_CTRL_MASK(channel);
+		if (!subleds[i].brightness)
+			continue;
+
 		ctrl_on |= KTD202X_CHANNEL_CTRL_ON(channel);
 		ctrl_pwm1 |= KTD202X_CHANNEL_CTRL_PWM1(channel);
 	}
@@ -349,6 +352,7 @@ static int ktd202x_blink_single_set(struct led_classdev *cdev,
 		return ktd202x_brightness_single_set(cdev, LED_OFF);
 
 	info.channel = led->index;
+	info.brightness = cdev->brightness;
 
 	return ktd202x_blink_set(led, delay_on, delay_off, &info, 1);
 }
