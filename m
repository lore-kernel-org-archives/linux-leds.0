Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676012;
	b=a1HLauPMpFPSEoiTWk1rTzoTgP/CEvZAezrTllx9M0E8uvPuqZOP5hY1ySLvY8tr28ZH
	 oOHchXgcBk2OfyUcsWU3jD7hAAQFa0HMbFW64Sd4wWoXoIk8AxXSd9dO2IBHOlPSktR+H
	 z8Yuk2lBGbPVcBRgxr/yo/RIIY/H/ZxX/0b/Dx6g8p4h4mdJ/yFpNwfMcr/cxu/EXaRHB
	 KrpnnURhnjfNtnlGBgEGJn4WJQTbOxJF8z+uCc508pyawDQyRaPveg2OFTaJEoYaBSzGv
	 n4aW5dw+Fd328EQv9Mdt3cEs46ATKKTf9+5fQ5OtL6e/mX4vGFIQLzrK8drAOyP58lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FlhPlylLyrxYGStmW72D4d+0sayOFd+QE4Q/64e9MnE=;
	b=ImzddYm0GMP3LlrbNnplpXvL9KAQbazwA/gJbYWqRzavff4M1p1QHmuroZUJ5QBIoPD7
	 q/0rdFdmu5qZylvwrfswhZ41eExkCxwHTmQeofgxI9B8PJ1OXXyBfVT9V9oGoSUC7Vrmm
	 jYS6Bao0w4F5yPJIzRB7PaxazZ2gRspfMNDXIBFdFJk6xSThL/84+LmDfzOOiykzrVz3x
	 4gV/kITlmjideAd2dGM5umkbbE9TuLP/TNI6UNox1X317e7PVxZ433j89JQ9abtSYJ2fP
	 D5PGXj8nguRrNA4ztp5cUSeQV3GM+pK75x/UCH0HNny338myenq2oSLygcbYwRhkFrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kodfzIgA;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567B8606A33D
	for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 10:26:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 567B8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kodfzIgA
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1145050a12.2
        for <linux-leds@vger.kernel.org>; Sat, 19 Dec 2026 02:26:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676012; x=1798280812; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlhPlylLyrxYGStmW72D4d+0sayOFd+QE4Q/64e9MnE=;
        b=kodfzIgACWtJjYnBEr8m/1OJGupXKqtWaK+yVtVvKQrgTztwNrvn4i/Rayat44jcJb
         kCkFD1pirPGVMGfUwWds+H42Xh64mjGhsRumitOKYtZqUHiYhkYfuSmGJR7ZFGLoGweA
         xutavkCubnf8EEO/3clXI8GY/78VmP2r9ZyRzehQ9474z63p4RR/jBUD306+neC7OyW5
         f4136IJDxK6VbDSX/9ixiGj2xLEws7Bli269lYoT4eDQ1PFuEPyFruRQeXw01S5b1WjA
         PVQquwUx4JxYUE0mQ/dRZYlKFV4zYfAueu+NkAppFQH7Eej9OtF/qi0cAL9imNxzcL12
         Agow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676012; x=1798280812;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlhPlylLyrxYGStmW72D4d+0sayOFd+QE4Q/64e9MnE=;
        b=ThPo9KpilxYQW+cYvNmQVVFIpQ03BzVH7UrfnnzHuTbE93ZC1q3IyJHjPAcbRwzgoK
         xiznra4y+KcWbkXwVj9zg51jHvNuBrq0lq3rAY/ceez1rTlyF3csHOIv2QrjARnTPSb7
         ejT6YVSGtsYuJpQ1IwSh/kBvPIwQydjw9Zd0pzdWqlZgpMIm7PmPioVaLkH0GP/nfvjT
         9EaySSuxqRwvpUmtLEo/CqN7PrGvWym4URFPJrcRLY/rbSRQuv4ersRAt3PPF4ExGKJu
         Z/nK0Qu2B0rB5FDmSznx2F6N/R0LHPd14vGPtjdgcBt71/ng2uf1ZljA7Nt8YWXedFgB
         AU0A==
X-Gm-Message-State: AB4q+uGuUVzksCcBIMkldiWtDPRhqUQIJwKu2aVZRAKJArJOXw9b32HZ
	66Hq4BQiGcsOK2GYsLKKY1JZeuLT6yixuhsT3EXKI1cXnnua1y1sRzkBJ9qE6g==
X-Gm-Gg: AZFdTZd6umxt70H0bMYS1htYDp4i8fQrA1iSqAyLoEpLOebmhgXbMHbhpfT7VmpaQXH
	hhIm0rm417zJ6AJ/lTQxenvNqXp8J8C0jtFkOQDAmty/lSw4QKks/hNgFjeHTh/3fx9dmr3VSvY
	O+9iL8g2tXS/tqrKzlsRPHElBaELrmbcSV+C8MkEAYksxns83tXEKPb7+YXBJYouB/aajvw23NZ
	TP6oUfQj0eJ78xu8wvbK4WLkFVloD+F9BC93zbGDxxIm9pxVdq1ax1/5gMjWLt5NFOqYmZ1WnNm
	b6ZgVpTEQVqplp5l1hYLig8ulW5otbVw+sLP6MO5jO7863n20OVPpHIRZ5c5RqelK7ohQZx8+yC
	omyNKt8BQDy/g1zVFQc/F2kMhmsCruG9VTIHts4i+WS+t+iMivFLLrztg5QFtNAgndHghPxJorJ
	zcFW4KKDD5oFQ2GA5Zuzu6Vw2vl65hKQePdFMQtE24Qd0tOdVtIe3OomqSnYUfKpC7d//5rax/9
	g/RaxfTPTAxNX3uo7CKIgWuNaXbfYzuPlDk7RIpvh7iRcuGLBlsSyqGSVvIg5ro9Hn8FqLcf9yR
	uT+ts9eDxEQY1N7G2+cGu25thndAwXFKANnZzTMuX/FkIQy584c0ZnVWtdchAnKFFvXr32tWmrW
	ygd25ELIvTMhQC1xzXWyDWUu+33Fp3F53ZTwg5q5+Y9+nyyD/96vKALuAy5aEjL+1aTNcYDaylg
	A=
X-Received: by 2002:a17:90b:2d84:b0:3b9:73ef:d3e2 with SMTP id 98e67ed59e1d1-3b9b3891b32mr952212a91.5.1797676011660;
        Sat, 19 Dec 2026 02:26:51 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:51 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 4/4] leds: is31fl32xx: Register LED devices after hardware initialization
Date: Sat, 19 Dec 2026 18:26:32 +0800
Message-ID: <20261219102632.120327-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

LED class devices were registered in is31fl32xx_parse_dt() before
is31fl32xx_init_regs() reset the hardware. A default trigger activated
during registration may set brightness before the reset, which then
overwrites it.

Split registration into is31fl32xx_register_leds() and call it after
init_regs().

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index d031a86c66f3..601318bfe30c 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -54,6 +54,7 @@ struct is31fl32xx_led_data {
 	struct led_classdev cdev;
 	u8 channel; /* 1-based, max priv->cdef->channels */
 	u32 max_microamp;
+	struct fwnode_handle *fwnode;
 	struct is31fl32xx_priv *priv;
 };
 
@@ -440,7 +441,6 @@ static int is31fl32xx_parse_dt(struct device *dev,
 	priv->pwm_22khz = device_property_read_bool(dev, "issi,22khz-pwm");
 
 	device_for_each_child_node_scoped(dev, child) {
-		struct led_init_data init_data = {};
 		struct is31fl32xx_led_data *led_data =
 			&priv->leds[priv->num_leds];
 		const struct is31fl32xx_led_data *other_led_data;
@@ -462,21 +462,37 @@ static int is31fl32xx_parse_dt(struct device *dev,
 			return -EINVAL;
 		}
 
-		init_data.fwnode = child;
+		led_data->fwnode = child;
+		priv->num_leds++;
+	}
+
+	return 0;
+}
+
+static int is31fl32xx_register_leds(struct device *dev,
+				    struct is31fl32xx_priv *priv)
+{
+	int i;
+
+	for (i = 0; i < priv->num_leds; i++) {
+		struct is31fl32xx_led_data *led_data = &priv->leds[i];
+		struct led_init_data init_data = {};
+		int ret;
+
+		init_data.fwnode = led_data->fwnode;
 
 		ret = devm_led_classdev_register_ext(dev, &led_data->cdev,
 						     &init_data);
 		if (ret) {
 			dev_err(dev, "Failed to register LED for %pfwP: %d\n",
-				child, ret);
+				led_data->fwnode, ret);
 			return ret;
 		}
-
-		priv->num_leds++;
 	}
 
 	return 0;
 }
+
 static const struct is31fl32xx_chipdef is31fl3236_cdef = {
 	.channels				= 36,
 	.shutdown_reg				= 0x00,
@@ -621,6 +637,10 @@ static int is31fl32xx_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = is31fl32xx_register_leds(dev, priv);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
-- 
2.56.1

