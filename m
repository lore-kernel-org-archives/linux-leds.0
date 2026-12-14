Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230916;
	b=M+wmwuoUBzJ+cTRsIm6zdpPz74ZeFcXuZPInplL6/nnkLu02AX916b6to3FoeOmdjRWq
	 gjte3gqyi6BYLtaPkXrPTL93GquuKFhFhf23vd0/vK/2bpQWyXJxZJ2eVSUtjT02SJF8B
	 8uN/TVjksr5Bqu0xIAIZLwyKpZ1nLCPg4hWq7CSctLUtdRxX0M1NshwvjkcJnWyzkgFAg
	 cC6tAM8KXTUHQYCiMizij0YvHmKdW63hh3BeARIIWJxnIN5/9fFq+duV6e2hr0xwNzP+s
	 EKozQJdMoMXlpqD6WNXwvtBVPgWUPqFz/KlnSX0I5PJWDoWrF+N2jDgoz//r7brY44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxvHZPezavY47lgvEdpX7wqvh0mfOHUD9LtZlSVdKSU=;
	b=qAoxEffxN/5pi39Gwx9L6k/k1/EI1t4hNbI5givLZvkRekO4P6FEi98uB6KBEGwWtt8V
	 P4fcVuB8kDmCjhBg0o3K+z1X7uJKru6sgvqBps3XfRm6QS8N6r3+K+fP6fv+ePVStjs8F
	 1JYyd4Si4BEPiE8A6lLEQ6P1yKBDhFXXzcTl6ZRN4XIQONlQQqrfCmcrejPyUgbCqBf5E
	 PR8+RJ8zXH3yXAj5LX4DNVXhn+fU5EOwcODHFRlI7easBQD0Pk3+tulHVI3z3Q/bodV5O
	 zpuCnSQValbrVE4RO3dlSSnQjq35UUhlzXeF/vgbuhrrOckwQ5K/phcb02kiAScefjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ZZTStKfq;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3460B606A680
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3460B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ZZTStKfq
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id F01823F298
	for <linux-leds@vger.kernel.org>; Mon, 14 Dec 2026 06:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797230913;
	bh=IxvHZPezavY47lgvEdpX7wqvh0mfOHUD9LtZlSVdKSU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=ZZTStKfqhnhQ+q6JpZMaTEeyhr2a2Bbm7r6nSuMwN0t/V1DtHCcfyzLgxSoKUa4QO
	 965evjKPBKd2s6T4W+ic3otWcblflLQHkczefu6EvOuqYUgfpvBsO5m0djsZ3H8f4x
	 2R5p/S0Trp2fODAxr4G0DCe1GhHt+ed3Rsjo9SxZPo+MXwJFAcfxKfk05rN4JSJnLv
	 3czYxM9BC3uIRK/m82TCL2bwMPNUqDFsTcERvFtShNQZLRY6r6UeDLzBJ2bMqNsGr6
	 qZbOlbWNRL7u7AOqYVGkwwDh+yMtp4dM1sLdyWtEtQ+FwFS0KKkWlg+pmyc11QrvGb
	 a220rDOqXUhqn94L97Z67TF9fXdbV6C84DmvVpIw5QHzMRVcF2LlM1A6HEK61ub5hR
	 y42L7Sz0GITIR4PsxiwktJ9eDL8R9iw8iydalKb1Ob53UkgPNiPFxNtYZVOQQq5T94
	 z4HqwwuKquVVg5z/wsFoySeeihqZpv2zrWXJNgkwvM+cEwKHR04DVeP7ZAZ/Mdq5BE
	 hMaywXxLbSDys1KsXA/9+XB0awExcJeh0aNiVRoIv1aiaBEXEzMrLlZlVaqKFR15FI
	 LCNznmzCQZpXZxU+kjbaKxaMEtIV4nLrWemxrSqPHqpH07hE9Ek7YyIi/Nig0ZLv6D
	 ep1dMySOWh6TfkKoKx0xZP8o=
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1971923a91.2
        for <linux-leds@vger.kernel.org>; Sun, 13 Dec 2026 22:48:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230912; x=1797835712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxvHZPezavY47lgvEdpX7wqvh0mfOHUD9LtZlSVdKSU=;
        b=xtfXaHXAsE/XPWsJXigGEzT7P3Jqqy7Nzot5hmW45HnoVhItcMPN+R3Bbct2dfURaE
         HkrdNvvsFqeDxZx/B11W231APUNTyqtDClAX5HyKNxcJAPQCzcCsYzIIa+p+fARGMihp
         HI/BVYuKoSkxAinUKXT5DkiDsOm72izlsi2yKB9kzmJDLJAPl8stT+h7Asi8aPgTwAUF
         mCDDYmEOhfa2SupoO+NGTMFqzmYNSD5xLzyHxd//VYkJ2aR/1/UrRULh97UzbCCXkg7B
         nJN1SNi9JuNeSyhzV3llgxVFFIlVEejQZOMjw4/jM6cfOyxmWWN68AA0lMMIdIhiIxDw
         EJQw==
X-Forwarded-Encrypted: i=1; AL+hErGXDHbU7HT8CmqNrW2dumBOTV6O9Uez3hh4TFb9rojSJIL60WrjO6yf2rMuUO9WUWP2DRkIFlVlcU3O@vger.kernel.org
X-Gm-Message-State: AB4q+uHG4Vt+FQz1ZP8LNrWQNzYEf2z2dUaYVjXlSE0v5BOQL3w8xJkv
	IvZXAQ3Tlg/tGLbQaquDLRBg6j0EFLYRqx0YnpHP5Uell5/HYCJcEhcOQ3Oht4WDWWLarStJ8qo
	EzERCo3gEaYkWCr0mN7ZgFsnldaotu2HqxJY05mi9SLqvp4SnTr7CDV8XqOAYQ2OWHr2OkvvxAe
	TNfNc=
X-Gm-Gg: AZFdTZcPdbPsV8qEvlPfR/B1cTGEQi/VxE0RFg1bf1v1xFVF7znP2okCvuOSp7wiXEL
	Ynwhf2GVXhTpic1dh1Vuqt7NpULxoDKN1tQsHz/NXRqFrZu2GEZZWxdvl+flXq/S2NmGLYAERRb
	xcSQcSZeySbxvSrjQQa+7I9xyjLdBaeBJOiOlRZpY7N9ojO+u9CNTbZ6Z4ELvfF5vSmdVJs6ED5
	T+B4sP1gee+V07DJgJDZqAdXwp5O7OEia5g13/mK5V1AFTLT41NxIoF9/vA9R6G57z2Gb8fd5EU
	2+sBcnAZGXMHe04Incc5hjkR4SdHiWaNh9re5fd/76o/2xQcH4iosvSao3mmXJI9bu+JgJaayYf
	rpFea4zeRpwrCS5TtDQO+URMbmas6j8ek0fLAZa/u4h2gZzoXFD5TjcZYmCcX1s9R9xMJaTrDQa
	IqVuvZ1v0poxcqQCBvwRovDVAZnKQXpnla1pEu7oe9sgmWvGkpqO4=
X-Received: by 2002:a17:90b:3905:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b8e0402576mr3958616a91.1.1797230912405;
        Sun, 13 Dec 2026 22:48:32 -0800 (PST)
X-Received: by 2002:a17:90b:3905:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b8e0402576mr3958597a91.1.1797230911991;
        Sun, 13 Dec 2026 22:48:31 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm16002936a91.9.2026.12.13.22.48.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:31 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v3 2/3] ASoC: rt712-sdca: set the GPIO output level before the direction
Date: Mon, 14 Dec 2026 14:46:48 +0800
Message-ID: <20261214064649.3158533-3-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214064649.3158533-1-chris.chiu@canonical.com>
References: <20261214064649.3158533-1-chris.chiu@canonical.com>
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

rt712_sdca_gpio_request() enables the pin and switches it to an output
before the caller has chosen the output level, and
rt712_sdca_gpio_direction_out() does the same before writing the level.
After a reset the level register is 0, so a pin driving an active-low
load is briefly driven low (load on) while it is being set up.

Write the output level first and switch the direction afterwards in
rt712_sdca_gpio_direction_out(), and leave the direction untouched in
rt712_sdca_gpio_request(). gpiolib consumers set the direction with
direction_output() after requesting the line, so nothing else changes
for them.

Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v3:
 - New patch, split out of the LED patch; also stop writing the
   direction in rt712_sdca_gpio_request()

 sound/soc/codecs/rt712-sdca.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index 07da63eeeb6c..9e56adc538a7 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -151,10 +151,6 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
-	if (ret < 0)
-		goto unlock;
-	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 
 unlock:
 	mutex_unlock(&rt712->gc_lock);
@@ -216,11 +212,11 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 	case 3:
 	case 4:
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
+			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 		if (ret < 0)
 			goto unlock;
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
-			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
+			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 		break;
 	default:
 		ret = -EINVAL;
-- 
2.43.0

