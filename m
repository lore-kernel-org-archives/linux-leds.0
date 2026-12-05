Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462380;
	b=jcyHzvDNsQpm+GYuR8tugsTRyI6As/DougbtUsrvNOcwpndgD05/FnKdeNUlO62Ztm4T
	 4+2h17zMgapWreadq6nDLhYPJqbt3+ZL7LLMNkB/afmxP73+we2AEf+/rhP0J2q65q3Us
	 5j9wG/xOMwP1x8rRNen6sNzJ5YRZ9pxePiJju+mgNV9OHG/jXFEHK3Z1+SroIGKuw1hTQ
	 CLz150xX/xRknO4iP2axvcj9s2kfM4oNfyQrXR+j4boh7yN7oiEOABFuFJXbsw0zrodXE
	 FWdgxx7VV8qu+5G4LRYX8Rtgv1dbPEluXHdycL2IJx5uqzquav98zVwFJAdG12vxejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=NbZ6Wir8/hxW8OvZnVh2SbSDk9uuYx9bqPFzVIWsWMWPJj54NCi/k7EU3O7e9XdT2afh
	 NGdrCTVmYag8Gjdqk32PMWsHsiQODpcwoTHsdTScqlA8kYsfSsAkNjzm5GXfL9A22qKVL
	 T8DXHGhv1Wbt2WXS/18vMMxgKLlKPcCai8C1seMiV5F7HwlIqYKe/fh4UFCvEVcqsW0qb
	 5Gw98YKFO1xEoAgKOoRokntUTTfc/OrspSe0KQLvbr2uqQY53V0qh/DfTC8b82bOik5zt
	 JUHxYUf/ukyp6Dql+t4xPAvJ0FeTtzBcEReOZx4oB4f6pfv2vt5FubNreSiwwrkly+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DD8606A680
	for <linux-leds@vger.kernel.org>; Sat,  5 Dec 2026 09:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DD8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso11845771fa.1
        for <linux-leds@vger.kernel.org>; Sat, 05 Dec 2026 01:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462378; x=1797067178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=zQ+lQ04xJJft0UvE843cKsvCYfMHXGTL5lHjH5m+Hva1cQwi57LeFDWhNvUQkHJPi5
         3Yiy9iTcGI68ezhI6ktqRXu4/gB+KShjAoco4wYZElQ5P4hvPEukIG+hBbPlc69dWMwg
         rsvsjOrQmVvubKxJiSTUWYfnLtt2K0G+EG7UjRSzTGogh/EvaTHr0jmZ3hcguZF0jQjN
         gmLU9+vmqYGBWHmbTtbKctv+f5h/+zEAwg7Hla6g0jDySfL5Wfza0lNp+Isu+wgYj+E0
         AcXBh8MO/3PuqzCO6J8ZbfsXtVzkTQqJKuZpWnXIhwn3aT2bYMGqE6Wtgl1EtqCn5cHL
         /mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462378; x=1797067178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=VQHxj71R+nqaNKF0wnXSEurhiQiEThK6ngR6t4jr9KGauGxXPvtYj0Vg9ai6dbapm2
         qMtkA2u74v2t/OqNfo6sTIlG5yvh137zuxfiEUyCLec2i3GzbEjLl1TdhyHhmxaqzgne
         oipoQFwy2+mv32jB7Nr3Bs0m+cvcDfuB7COAq9TTqWc24g7vLNW/VXNoIFEJGtio29LZ
         tIydaN3rL3+Kkl3R087wrgqEYE62I0yyx8cSw65+mQppKlOnPLmaSD3H/SpdbfVVkQ4c
         lHjXiLm3bgdVLYdRtsETOd/Spwag47egNc1kjlaAaoAWPU0xsQlYvd6LaxtLxv1DYryJ
         5ebw==
X-Forwarded-Encrypted: i=1; AL+hErFS9ZyT5r/8MyWi4ILKOZybzRuA1lZr2zFk6zasAX3eAyTXApdIqGl+qbtiJMj+mczFvjGY5G/2Uuzy@vger.kernel.org
X-Gm-Message-State: AB4q+uGqQ2FT6UQCnd8YEug2mAJDil9gLylKTe55O/PaW2fTp6DXLcvE
	Ho/ylPvEUO8TK74aKm40oNgPr2pomeLPwyJIdFMk0zKkloywOYEo2YqG
X-Gm-Gg: AZFdTZc34JcL7dmWbS89uuc0gLFupFepoJCmY43Fb8Dfbe+OUixA4JB3G+sc67uAz0A
	lYx375oJkoJveTNirTOrFORWExhc4H8Y/C3ViDk4shecWSB4EVW2EAWvkwRSUpRrh3GtjzuYm+t
	9Oa+mJVMggDIVCZIZMDhcsOzXohCGjxFiq6UzJUQscrVZMf088Dqih8ZwYnkYkoR4BlMw8NLv8G
	DZWuO1kWJGDefWn5lFGGrwIGpTgdAavYbJKtsIG9NqS+XFZXbNU0FndjsQl93HJ0hgIItrH8idO
	PgiYKq1GwJSbQFjlM3QX80t+SmAyZ4xdLjAkQNTVNeCBeH8/lnaXTVzCpig0VESoAFWuqY2k/S2
	djLnIlJuS7kkASBkjw30jXtWinZwVKrlgq9frJWB7QprxhclbkbSUyF9hSEh7JaI9Ya9gcR7wz+
	6TabZo3u5tjAcbjx9+hDMWfGY+D93LSQOHsBSCMeIfd9eD/YwvMtdZdghHPKbsx5F+vCveja+uw
	kbFWS2EHhMcR4G1Vks6CIYYwP5eYLFGDdpzRHzyXsc+VfRJIa8xFGxxNZH1Q7+kSPE0Vx0MWSDv
	bxha4NNOULeSIbXItcp37k1uChYnA2NE4A09nAeLRKlcAH8=
X-Received: by 2002:a05:6512:a4c8:20b0:5c3:36ac:e0c6 with SMTP id 2adb3069b0e04-5c3861c9e33mr695032e87.54.1796462378041;
        Sat, 05 Dec 2026 01:19:38 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa29c8sm1290667e87.63.2026.12.05.01.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:37 -0800 (PST)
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
Subject: [PATCH net-next v10 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Sat,  5 Dec 2026 12:19:30 +0300
Message-ID: <20261205091933.3244976-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
References: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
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

