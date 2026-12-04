Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372096;
	b=svl4/e4nXvG/ukg6SRboYM9GFopZsI5HcmvtTqBuYQtYSqESBlUQMsmw3mOhi9eKvEn9
	 /9KT/hX2NgHfsgwrAYOSF24rrCcodjTlgpRqYWBvvqL8pHRirfj/ERmQDUwUj7nhGmP3M
	 MaxZDFkOZid48Yoxp2tdB4AS4YhsvItAz+lR5ptmbLM3Si1tFfzCfYm242NR1XsPmixzT
	 a5IBdJv9yHMX924KclWgh8+PWxyMqlqEZ9ZNspd2zfgIBtM+G0GbomaxkINL42KvpMFqG
	 qpPbXEJmDfbiAbR1o1ymbynzKy7YDnFYvUazlAkSE0giQP7GlY2ExX/FLTc1iuIUxEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=syV+pmJ8xgFatnBa9xjG0xJ4xBXQWDA/OhF+9+8r7q108wVTejv8GO4kBI3o5396wQC+
	 Y/qJ1d19jYMWwhKfKsv+DE/UnYH850IY5nkDmBXPirZcOJi8ZJJqW1B9J4wsEzw3kS7aT
	 X5Vzj1Y8u0AkOlNBskdz2qDh+stf0DzNR0wL2/vPb5O8tBU7GFr6Mh2C9IJIE+f7KxDGB
	 rR89YO1fr+m7ZCSIzFcjFWG9C4GQt9e8X80ifZokGHUlIsUKB3hcRecMtns1cFwxXgWZU
	 X62BiY1stKSzokdpqyVCbD3jPOpPAPqW9SV9w28tbNZv5Anb13C4QR7q6ggAfgC6YOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0QKOiIv/";
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1792606A33F
	for <linux-leds@vger.kernel.org>; Fri,  4 Dec 2026 08:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1792606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QKOiIv/
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c102ad8420so475579e87.1
        for <linux-leds@vger.kernel.org>; Fri, 04 Dec 2026 00:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372094; x=1796976894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=0QKOiIv/UX3y69PuA/+1rXAs1rwo4k+HP5kbmipKUUjOLyFHazdZOmaHkb30cZoHZ5
         siqZ0V+QByv3N+wHK4M7JJZmWowYbY7NljBuWWk5DcpWdzMvCX3SNVObto4xXPaeqXn2
         XYFf7h8wZQk0m1G/oA8MxS2pMkb+AA2d6PbKDrHtb2zRL4Zj8MGIKGiUjk0x0RtClSm0
         izF18bslxIHdWZEUlmlm2qTPyfArM38ScBUQrAiNsvycQYxCNUS3gLCkQWpYOCGYMm+8
         slosGyKLm6qjIM4YGehI0iWpKBnv4oQcb40A8WknXMtmKQG/tIMBV4Babztxd1BhNSsr
         PlKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372094; x=1796976894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=RYicXbFIopCGUD2LixxTRA2ZiWs4Prq5RGCyr/4JthdnFk6WWRqcG+ybpXbtd8VU/M
         EqS8LB7QHRtP4KQAGfjLGIMzz5ThfLMzZd+Ihj5oBvF1tujIBv6lfvl7yad+ZPhTp4sz
         oyQJM0XSt0AdowOVQKyA8xZX0UhTCe74C6iRfuu0efay1Ix3KqhjU8kjgN2XK8iSt3kE
         Vnfgvnsn0aXfwBJO9h1UkL1JcXdvFo3gzEzv/YHJa7I8TT5lcXGS/Os7VGiB8+prjpmk
         4l66l3PlhxSnBDCSMryL9zHv9PcX9/Z8RuzabrY8pUSg0fPgVW6gBfmIn4gSHXfLm/pt
         Hd/g==
X-Forwarded-Encrypted: i=1; AL+hErE6iQmTsLFSUBIJNk0yKAvtRDFSrYaqFmS1XTvqvU9YBORCyQ77ULyGag0JrUmiEUnt5lFRVYhNvZpb@vger.kernel.org
X-Gm-Message-State: APuU4Z/nR6nOqxSdbMd8Sk0OZv6tZI9v3Oza0JzNRgPLZ2Ld5/wxpPnQ
	4ZwgdiL8bOYZsPP41gaTrlntSIaczvP3mPEKD8a68/b/CTVaVFvufvdo
X-Gm-Gg: AZFdTZeYF1DxUN7XKVPEHyxNgXbdJO4s9Uyi1aaMGLVc4q4w8QJ3kHgAhSU4qF2bFuJ
	/H+ZBsSNzPs/XY5cta2M7QPT4npghyei+Aj/Wm6+gRx61BIGU+PXD9sy2OnG2arpOdTROm1uwQc
	3hpL25VrOqMaEyGlLuIl+fBAlWXjEkpmt7unI+tg+YxjMAMe98I8bWnTUraMramMZrS0BpNDCYo
	HXsfLgXvBcKKIRcbt3T81sjIE5pPpwvo1x+K6kDNFHaX2z9U4SXvcd+oRisXtI5vQPsNpD7YzP6
	yjskUGDUhoxmRFOyU1tutHgPlrejIEegUXRAR3w6UUVXxxod/uji/7K/QaPwgtwi+atquWi4LWg
	Pvn3/JJMIlaCBHmL+lppXPdRbCYUKrrvLzzc39i4YsXZlbdqkZ7nd1C1XSD10XysY5CUSmG51cu
	dVVy4V/iFACWHuuZ9KQlYFqJfVzo3wf4qVmZn4Pcd5Gp65hMSU9t9Ezm9lieuky1NLPnvMCqnRD
	melDBHrkFh+7MlWEyk1ZrkkIhS7xFvpqquuqTXA2kJhfTnLf7yEr7YFa4dm6j/K795f1iLSAGzv
	ahcxEwz12gmyzHLaq/y4n/h/LuvCPw==
X-Received: by 2002:a05:6512:250d:b0:5bf:b144:fcbb with SMTP id 2adb3069b0e04-5c386176b0dmr312303e87.28.1796372094095;
        Fri, 04 Dec 2026 00:14:54 -0800 (PST)
Received: from NB-6746.. ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a5f1csm434572e87.7.2026.12.04.00.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:14:53 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v9 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Fri,  4 Dec 2026 11:14:45 +0300
Message-ID: <20261204081448.3199171-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
References: <20261204081448.3199171-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

